from flask import Blueprint, render_template, session, redirect, request

from _log.log import logger
from utils.mysql_Pool import MySQLConnection
from concurrent.futures import ThreadPoolExecutor
from mock.mock_refresh import postrequests
from utils.safeTools import safe_decode

refresh = postrequests()

db_conn = MySQLConnection('master')
executor = ThreadPoolExecutor()
task_page=Blueprint('task_page',__name__)    #蓝图使用方法，参数里给定文件名，还可以给定url前缀

@task_page.route('/home/taskData', methods=['POST', 'GET'])
def taskIndex():
    user = session.get('user')
    if not user:
        return redirect('/')
    sql = "select nick_name from mongqi.sys_user where user_name='%s'" % (user)
    data = db_conn.get_all(sql)
    username = safe_decode(data[0][0])
    projects_name_sql = "select projects_name from mongqi.projects_info order by id"
    projects_name_list = []
    projects_name = db_conn.get_all(projects_name_sql)
    for projects in projects_name:
        projects_name_list.append(projects[0])
    tester_name_sql = "select nick_name from mongqi.sys_user su where dept_id =1 order by user_id"
    tester_name_list = []
    tester_name = db_conn.get_all(tester_name_sql)
    for tester in tester_name:
        tester_name_list.append(safe_decode(tester[0]))
    if request.method == 'GET':
        logger.info(tester_name_list)
        return render_template('task_data.html', username=username, projects_name_list=projects_name_list,
                               tester_name_list=tester_name_list)

@task_page.route('/add/taskData', methods=['POST', 'GET'])
def add_taskData():
    projects_name_sql = "select projects_name from mongqi.projects_info order by id"
    projects_name_list = []
    projects_name = db_conn.get_all(projects_name_sql)
    for projects in projects_name:
        projects_name_list.append(projects[0])
    tester_name_sql = "select nick_name from mongqi.sys_user su where dept_id =1 order by user_id"
    tester_name_list = []
    tester_name = db_conn.get_all(tester_name_sql)
    for tester in tester_name:
        tester_name_list.append(safe_decode(tester[0]))
    return render_template('add_taskData.html', projects_name_list=projects_name_list,
                           tester_name_list=tester_name_list)

@task_page.route('/home/task_info', methods=['POST', 'GET'])
def task_info():
    user = session.get('user')
    page = int(request.args.get("page"))
    page_size = int(request.args.get("limit"))
    limit_start = (page - 1) * page_size
    sql = "select nick_name from mongqi.sys_user where user_name='%s'" % (user)
    data = db_conn.get_all(sql)
    username = safe_decode(data[0][0])
    sql = "SELECT task_id, projects_name, status, request_type, feature_no, version, request_no,tester_name, test_no, progress, plan_test_date, actual_test_date, plan_online_date, actual_online_date, create_by, create_time, update_by, update_time, remark FROM mongqi.task_data where tester_name like" + '"' + '%' + '%s' % (
        username) + '%' + '"' + " order by task_id desc limit %s,%s " % (
              limit_start, page_size)
    data = db_conn.get_all(sql)
    sql_all = "SELECT task_id, projects_name, status, request_type, feature_no, version, request_no, tester_name,test_no, progress, plan_test_date, actual_test_date, plan_online_date, actual_online_date, create_by, create_time, update_by, update_time, remark FROM mongqi.task_data order by task_id  limit %s,%s " % (
              limit_start, page_size)
    data_all = db_conn.get_all(sql_all)
    count = len(data_all)
    data_list = []
    for i in data:
        data_dic = {}
        data_dic["task_id"] = i[0]
        data_dic["projects_name"] = safe_decode(i[1])
        data_dic["feature_no"] = safe_decode(i[4])
        data_dic["version"] = safe_decode(i[5])
        data_dic["request_no"] = safe_decode(i[6])
        data_dic["tester_name"] = safe_decode(i[7])
        data_dic["test_no"] = safe_decode(i[8])
        data_dic["progress"] = safe_decode(i[9])
        if i[10] is not None and i[10] != '':
            data_dic["plan_test_date"] = i[10].strftime('%Y-%m-%d')
        if i[11] is not None and i[11] != '':
            data_dic["actual_test_date"] = i[11].strftime('%Y-%m-%d')
        if i[12] is not None and i[12] != '':
            data_dic["plan_online_date"] = i[12].strftime('%Y-%m-%d')
        if i[13] is not None and i[13] != '':
            data_dic["actual_online_date"] = i[13].strftime('%Y-%m-%d')
        data_dic["remark"] = safe_decode(i[18])
        if i[2] == '0':
            data_dic["status"] = "未开始"
        elif i[2] == '1':
            data_dic["status"] = "进行中"
        elif i[2] == '2':
            data_dic["status"] = "已完成"
        elif i[2] == '3':
            data_dic["status"] = "已上线"
        else:
            data_dic["status"] = "暂停"

        if i[3] == '0':
            data_dic["request_type"] = "大"
        elif i[3] == '1':
            data_dic["request_type"] = "中"
        elif i[3] == '2':
            data_dic["request_type"] = "小"
        data_list.append(data_dic)
    return {"code": 0, "msg": "Success", "count": count, "data": data_list}


@task_page.route('/insert/task_data', methods=['POST', 'GET'])
def insert_task_data():
    global sql
    projects_name = request.form.get("projects_name")
    feature_no = request.form.get("feature_no")
    request_no = request.form.get("request_no")
    test_no = request.form.get("test_no")
    select = request.form.get("select")
    version = request.form.get("version")
    progress = request.form.get("progress")
    request_type = request.form.get("request_type")
    if request_type == "大":
        request_type = '0'
    elif request_type == "中":
        request_type = '1'
    elif request_type == "小":
        request_type = '2'
    status = request.form.get("status")
    if status == "未开始":
        status = '0'
    elif status == "进行中":
        status = '1'
    elif status == "已完成":
        status = '2'
    elif status == "已上线":
        status = '3'
    else:
        status = "4"
    plan_test_date = request.form.get("plan_test_date")
    plan_online_date = request.form.get("plan_online_date")
    actual_test_date = request.form.get("actual_test_date")
    actual_online_date = request.form.get("actual_online_date")
    if plan_test_date != '' and plan_test_date is not None:
        plan_test_date = plan_test_date
    else:
        plan_test_date = ''

    if actual_test_date != '' and actual_test_date is not None:
        actual_test_date = actual_test_date
    else:
        actual_test_date = ''

    if plan_online_date != '' and plan_online_date is not None:
        plan_online_date = plan_online_date
    else:
        plan_online_date = ''

    if actual_online_date != '' and actual_online_date is not None:
        actual_online_date = actual_online_date
    else:
        actual_online_date = ''
    remark = request.form.get("remark").replace("'", "\"")
    if plan_online_date != "" and actual_online_date != "":
        sql = "INSERT INTO mongqi.task_data(projects_name, status, request_type, feature_no, version, request_no, tester_name, test_no, progress, plan_test_date, actual_test_date, plan_online_date, actual_online_date, create_by, create_time, update_by, update_time, remark) VALUES( '%s', '%s', '%s', '%s',  '%s', '%s', '%s', '%s','%s', '%s',  '%s', '%s', '%s', '', NULL, '', NULL, '%s');" % (
            projects_name, status, request_type, feature_no, version, request_no, select, test_no, progress,
            plan_test_date,
            actual_test_date, plan_online_date, actual_online_date, remark)
    elif plan_online_date == "" and actual_online_date != "":
        sql = "INSERT INTO mongqi.task_data(projects_name, status, request_type, feature_no, version, request_no, tester_name, test_no, progress, plan_test_date, actual_test_date, actual_online_date, create_by, create_time, update_by, update_time, remark) VALUES( '%s', '%s', '%s', '%s',  '%s', '%s', '%s', '%s','%s', '%s',  '%s', '%s', '', NULL, '', NULL, '%s');" % (
            projects_name, status, request_type, feature_no, version, request_no, select, test_no, progress,
            plan_test_date,
            actual_test_date, actual_online_date, remark)
    elif actual_online_date == "" and plan_online_date != "":
        sql = "INSERT INTO mongqi.task_data(projects_name, status, request_type, feature_no, version, request_no, tester_name, test_no, progress, plan_test_date, actual_test_date, plan_online_date, create_by, create_time, update_by, update_time, remark) VALUES( '%s', '%s', '%s', '%s',  '%s', '%s', '%s', '%s','%s', '%s',  '%s', '%s', '', NULL, '', NULL, '%s');" % (
            projects_name, status, request_type, feature_no, version, request_no, select, test_no, progress,
            plan_test_date,
            actual_test_date, plan_online_date, remark)
    elif actual_online_date == "" and plan_online_date == "":
        sql = "INSERT INTO mongqi.task_data(projects_name, status, request_type, feature_no, version, request_no, tester_name, test_no, progress, plan_test_date, actual_test_date, create_by, create_time, update_by, update_time, remark) VALUES( '%s', '%s', '%s', '%s',  '%s', '%s', '%s', '%s','%s', '%s',  '%s', '', NULL, '', NULL, '%s');" % (
            projects_name, status, request_type, feature_no, version, request_no, select, test_no, progress,
            plan_test_date,
            actual_test_date, remark)
    result, error = db_conn.insert(sql)
    if result == 1:
        code = 200
        message = "添加成功"
        data = {"code": code, "message": message}
        return data
    else:
        code = 30000
        message = "添加失败: %s" % (error)
        data = {"code": code, "message": message}
        return data


@task_page.route('/del/task_data', methods=['POST', 'GET'])
def del_task_data():
    task_id = int(request.form.get("task_id"))
    sql = "delete from mongqi.task_data where task_id=%d" % (task_id)
    result, error = db_conn.delete(sql)
    if result == 1:
        code = 200
        message = "删除数据成功"
        data = {"code": code, "message": message}
        return data
    else:
        code = 300000
        message = "删除数据失败: %s" % (error)
        data = {"code": code, "message": message}
        return data


@task_page.route('/edit/task_data', methods=['POST', 'GET'])
def edit_task_data():
    global tester_name_select
    task_id = int(request.args.get("task_id"))
    sql = "select task_id,projects_name, status, request_type, feature_no, version, request_no, tester_name, test_no, progress, plan_test_date, actual_test_date, plan_online_date, actual_online_date,remark from mongqi.task_data where task_id=%d" % (
        task_id)
    data = db_conn.get_all(sql)
    request_type_list = ['大', '中', '小']
    status_list = ['未开始', '进行中', '已完成', '已上线', '暂停']
    projects_name_sql = "select projects_name from mongqi.projects_info order by id"
    projects_name_list = []
    projects_name = db_conn.get_all(projects_name_sql)
    for projects in projects_name:
        projects_name_list.append(safe_decode(projects[0]))
    tester_name_sql = "select nick_name from mongqi.sys_user su where dept_id =1 order by user_id"
    tester_name_list = []
    tester_name = db_conn.get_all(tester_name_sql)
    for tester in tester_name:
        tester_name_list.append({'name': tester[0], 'value': safe_decode(tester[0])})
    data_dic = {}
    name_seleted = []
    logger.info(data)
    for i in data:
        data_dic["task_id"] = i[0]
        data_dic["projects_name"] = safe_decode(i[1])
        if i[2] == '0':
            data_dic["status"] = "未开始"
        elif i[2] == '1':
            data_dic["status"] = "进行中"
        elif i[2] == '2':
            data_dic["status"] = "已完成"
        elif i[2] == '3':
            data_dic["status"] = "已上线"
        else:
            data_dic["status"] = "暂停"

        if i[3] == '0':
            data_dic["request_type"] = "大"
        elif i[3] == '1':
            data_dic["request_type"] = "中"
        elif i[3] == '2':
            data_dic["request_type"] = "小"
        data_dic["feature_no"] = safe_decode(i[4])
        data_dic["version"] = safe_decode(i[5])
        tester_name_select =safe_decode(i[7]).split(',')
        for tester in tester_name_select:
            name_seleted.append(safe_decode(tester))
        data_dic["test_no"] = safe_decode(i[8])
        data_dic["progress"] = safe_decode(i[9])
        if i[10] != '' and i[10] is not None:
            data_dic["plan_test_date"] = i[10].strftime('%Y-%m-%d')
        else:
            data_dic["plan_test_date"] = ''

        if i[11] != '' and i[11] is not None:
            data_dic["actual_test_date"] = i[11].strftime('%Y-%m-%d')
        else:
            data_dic["actual_test_date"] = ''

        if i[12] != '' and i[12] is not None:
            data_dic["plan_online_date"] = i[12].strftime('%Y-%m-%d')
        else:
            data_dic["plan_online_date"] = ''

        if i[13] != '' and i[13] is not None:
            data_dic["actual_online_date"] = i[13].strftime('%Y-%m-%d')
        else:
            data_dic["actual_online_date"] = ''
        data_dic["remark"] = safe_decode(i[14])
        data_dic["request_no"] = safe_decode(i[6])
    data_tester = {'tester_name_list': tester_name_list}
    return render_template('edit_task_data.html', data_dic=data_dic, request_type_list=request_type_list,
                           status_list=status_list, projects_name_list=projects_name_list)


@task_page.route('/get/tester_selected', methods=['POST', 'GET'])
def get_tester_selected():
    task_id = int(request.args.get("task_id"))
    tester_name_sql = "select nick_name from mongqi.sys_user su where dept_id =1 order by user_id"
    tester_name_list = []
    tester_name = db_conn.get_all(tester_name_sql)
    for tester in tester_name:
        tester_name_list.append({'name': safe_decode(tester[0]), 'value': safe_decode(tester[0])})
    sql_select = "select tester_name from mongqi.task_data where task_id=%d" % (task_id)
    tester_selected_list = []
    tester_name = db_conn.get_all(sql_select)
    for tester in tester_name:
        tester = safe_decode(tester[0]).split(',')
        for a in tester:
            tester_selected_list.append(safe_decode(a))
    data = {'tester_name_list': tester_name_list, 'tester_selected_list': tester_selected_list}
    return data

@task_page.route('/update/task_data', methods=['POST', 'GET'])
def update_task_data():
    task_id = int(request.form.get("task_id"))
    projects_name = request.form.get("projects_name")
    feature_no = request.form.get("feature_no")
    request_no = request.form.get("request_no")
    test_no = request.form.get("test_no")
    select = request.form.get("select")
    version = request.form.get("version")
    progress = request.form.get("progress")
    request_type = request.form.get("request_type")
    if request_type == "大":
        request_type = '0'
    elif request_type == "中":
        request_type = '1'
    elif request_type == "小":
        request_type = '2'
    status = request.form.get("status")
    if status == "未开始":
        status = '0'
    elif status == "进行中":
        status = '1'
    elif status == "已完成":
        status = '2'
    elif status == "已上线":
        status = '3'
    else:
        status = "4"
    plan_test_date = request.form.get("plan_test_date")
    plan_online_date = request.form.get("plan_online_date")
    actual_test_date = request.form.get("actual_test_date")
    actual_online_date = request.form.get("actual_online_date")
    if plan_test_date != '' and plan_test_date is not None:
        plan_test_date = plan_test_date
    else:
        plan_test_date = ''

    if actual_test_date != '' and actual_test_date is not None:
        actual_test_date = actual_test_date
    else:
        actual_test_date = ''

    if plan_online_date != '' and plan_online_date is not None:
        plan_online_date = plan_online_date
    else:
        plan_online_date = ''

    if actual_online_date != '' and actual_online_date is not None:
        actual_online_date = actual_online_date
    else:
        actual_online_date = ''
    remark = request.form.get("remark").replace("'", "\"")
    if plan_online_date != "" and actual_online_date != "":
        sql = "update mongqi.task_data set projects_name='%s', status='%s', request_type='%s', feature_no='%s', version='%s', request_no='%s', tester_name='%s', test_no='%s', progress='%s', plan_test_date='%s', actual_test_date='%s', plan_online_date='%s', actual_online_date='%s',remark='%s' where task_id =%d;" % (
            projects_name, status, request_type, feature_no, version, request_no, select, test_no, progress,
            plan_test_date,
            actual_test_date, plan_online_date, actual_online_date, remark, task_id)
    elif plan_online_date != "" and actual_online_date == "":
        sql = "update mongqi.task_data set projects_name='%s', status='%s', request_type='%s', feature_no='%s', version='%s', request_no='%s', tester_name='%s', test_no='%s', progress='%s', plan_test_date='%s', actual_test_date='%s', plan_online_date='%s', remark='%s' where task_id =%d;" % (
            projects_name, status, request_type, feature_no, version, request_no, select, test_no, progress,
            plan_test_date,
            actual_test_date, plan_online_date, remark, task_id)
    elif plan_online_date == "" and actual_online_date != "":
        sql = "update mongqi.task_data set projects_name='%s', status='%s', request_type='%s', feature_no='%s', version='%s', request_no='%s', tester_name='%s', test_no='%s', progress='%s', plan_test_date='%s', actual_test_date='%s', actual_online_date='%s',remark='%s' where task_id =%d;" % (
            projects_name, status, request_type, feature_no, version, request_no, select, test_no, progress,
            plan_test_date,
            actual_test_date, actual_online_date, remark, task_id)
    elif plan_online_date == "" and actual_online_date == "":
        sql = "update mongqi.task_data set projects_name='%s', status='%s', request_type='%s', feature_no='%s', version='%s', request_no='%s', tester_name='%s', test_no='%s', progress='%s', plan_test_date='%s', actual_test_date='%s', remark='%s' where task_id =%d;" % (
            projects_name, status, request_type, feature_no, version, request_no, select, test_no, progress,
            plan_test_date,
            actual_test_date, remark, task_id)
    result = db_conn.update(sql)
    if result is not None:
        code = 200
        message = "修改成功"
        data = {"code": code, "message": message}
        return data
    else:
        code = 30000
        message = "修改失败"
        data = {"code": code, "message": message}
        return data

@task_page.route('/search/task_data', methods=['POST', 'GET'])
def search_task_data():
    global sql_all, sql
    page = int(request.args.get("page"))
    page_size = int(request.args.get("limit"))
    limit_start = (page - 1) * page_size
    projects_name = request.args.get("projects_name")
    tester_name = request.args.get("tester_name")
    request_no = request.args.get("request_no")
    status = request.args.get("status")
    s_date = request.args.get("s_date")
    if s_date != "":
        plan_online_date = s_date.split(' ~ ')[0]
        actual_online_date = s_date.split(' ~ ')[1]
    else:
        plan_online_date = ""
        actual_online_date = ""
    if status == "未开始":
        status = '0'
    elif status == "进行中":
        status = '1'
    elif status == "已完成":
        status = '2'
    elif status == "已上线":
        status = '3'
    elif status == "":
        status = ''
    else:
        status = "4"
    if projects_name != "":
        param_projects_name = "`projects_name` like" + '"' + '%' + '%s' % (projects_name) + '%' + '"'
    else:
        param_projects_name = ""

    if tester_name != "":
        param_tester_name = 'tester_name like' + '"' + '%' + '%s' % (tester_name) + '%' + '"'
    else:
        param_tester_name = ""

    if request_no != "":
        param_request_no = 'request_no like' + '"' + '%' + '%s' % (request_no) + '%' + '"'
    else:
        param_request_no = ""

    if status != "":
        param_status = 'status like' + '"' + '%' + '%s' % (status) + '%' + '"'
    else:
        param_status = ""

    if plan_online_date != "":
        param_plan_online_date = 'plan_online_date >=' + '"' + '%s' % (
            plan_online_date) + '"' + ' and ' + 'actual_online_date <=' + '"' + '%s' % (actual_online_date) + '"'
    else:
        param_plan_online_date = ""

    sql_list = [param_projects_name, param_tester_name, param_request_no, param_status, param_plan_online_date]
    sql_real = []
    for sql_data in sql_list:
        if sql_data != "":
            sql_real.append(sql_data)

    if len(sql_real) == 0:
        sql = "SELECT  task_id, projects_name, status, request_type, feature_no, version, request_no, tester_name,test_no, progress, plan_test_date, actual_test_date, plan_online_date, actual_online_date, remark FROM mongqi.task_data order by task_id desc limit %s,%s " % (
            limit_start, page_size)
        sql_all = "SELECT  task_id, projects_name, status, request_type, feature_no, version, request_no, tester_name,test_no, progress, plan_test_date, actual_test_date, plan_online_date, actual_online_date, remark FROM mongqi.task_data "
    elif len(sql_real) == 1:
        sql = "SELECT  task_id, projects_name, status, request_type, feature_no, version, request_no, tester_name,test_no, progress, plan_test_date, actual_test_date, plan_online_date, actual_online_date,  remark FROM mongqi.task_data  where %s order by task_id desc limit %s,%s " % (
            sql_real[0], limit_start, page_size)
        sql_all = "SELECT  task_id, projects_name, status, request_type, feature_no, version, request_no, tester_name,test_no, progress, plan_test_date, actual_test_date, plan_online_date, actual_online_date, remark FROM mongqi.task_data  where %s" % (
            sql_real[0])
    elif len(sql_real) == 2:
        sql = "SELECT  task_id, projects_name, status, request_type, feature_no, version, request_no, tester_name,test_no, progress, plan_test_date, actual_test_date, plan_online_date, actual_online_date,  remark FROM mongqi.task_data  where %s and %s order by task_id desc limit %s,%s " % (
            sql_real[0], sql_real[1], limit_start, page_size)
        sql_all = "SELECT  task_id, projects_name, status, request_type, feature_no, version, request_no, tester_name,test_no, progress, plan_test_date, actual_test_date, plan_online_date, actual_online_date, remark FROM mongqi.task_data   where %s and %s " % (
            sql_real[0], sql_real[1])
    elif len(sql_real) == 3:
        sql = "SELECT  task_id, projects_name, status, request_type, feature_no, version, request_no, tester_name,test_no, progress, plan_test_date, actual_test_date, plan_online_date, actual_online_date,  remark FROM mongqi.task_data  where %s and %s and %s order by task_id desc limit %s,%s " % (
            sql_real[0], sql_real[1], sql_real[2], limit_start, page_size)
        sql_all = "SELECT  task_id, projects_name, status, request_type, feature_no, version, request_no, tester_name,test_no, progress, plan_test_date, actual_test_date, plan_online_date, actual_online_date, remark FROM mongqi.task_data   where %s and %s and %s " % (
            sql_real[0], sql_real[1], sql_real[2])
    elif len(sql_real) == 4:
        sql = "SELECT  task_id, projects_name, status, request_type, feature_no, version, request_no, tester_name,test_no, progress, plan_test_date, actual_test_date, plan_online_date, actual_online_date,  remark FROM mongqi.task_data  where %s and %s and %s and %s order by task_id desc limit %s,%s " % (
            sql_real[0], sql_real[1], sql_real[2], sql_real[3], limit_start, page_size)
        sql_all = "SELECT  task_id, projects_name, status, request_type, feature_no, version, request_no, tester_name,test_no, progress, plan_test_date, actual_test_date, plan_online_date, actual_online_date, remark FROM mongqi.task_data   where %s and %s and %s and %s " % (
            sql_real[0], sql_real[1], sql_real[2], sql_real[3])
    elif len(sql_real) == 5:
        sql = "SELECT  task_id, projects_name, status, request_type, feature_no, version, request_no, tester_name,test_no, progress, plan_test_date, actual_test_date, plan_online_date, actual_online_date,  remark FROM mongqi.task_data  where %s and %s and %s and %s  and %s order by task_id desc limit %s,%s " % (
            sql_real[0], sql_real[1], sql_real[2], sql_real[3], sql_real[4], limit_start, page_size)
        sql_all = "SELECT  task_id, projects_name, status, request_type, feature_no, version, request_no, tester_name,test_no, progress, plan_test_date, actual_test_date, plan_online_date, actual_online_date, remark FROM mongqi.task_data   where %s and %s and %s and %s  and %s " % (
            sql_real[0], sql_real[1], sql_real[2], sql_real[3], sql_real[4])
    data = db_conn.get_all(sql)
    data_all = db_conn.get_all(sql_all)
    count = len(data_all)
    data_list = []
    for i in data:
        data_dic = {}
        data_dic["task_id"] = i[0]
        data_dic["projects_name"] = safe_decode(i[1])
        if i[2] == '0':
            data_dic["status"] = "未开始"
        elif i[2] == '1':
            data_dic["status"] = "进行中"
        elif i[2] == '2':
            data_dic["status"] = "已完成"
        elif i[2] == '3':
            data_dic["status"] = "已上线"
        else:
            data_dic["status"] = "暂停"

        if i[3] == '0':
            data_dic["request_type"] = "大"
        elif i[3] == '1':
            data_dic["request_type"] = "中"
        elif i[3] == '2':
            data_dic["request_type"] = "小"
        data_dic["feature_no"] = safe_decode(i[4])
        data_dic["version"] = safe_decode(i[5])
        data_dic["request_no"] = safe_decode(i[6])
        data_dic["tester_name"] = safe_decode(i[7])
        data_dic["test_no"] = safe_decode(i[8])
        data_dic["progress"] =safe_decode(i[9])
        if i[10] != '' and i[10] is not None:
            data_dic["plan_test_date"] = i[10].strftime('%Y-%m-%d')
        else:
            data_dic["plan_test_date"] = ''

        if i[11] != '' and i[11] is not None:
            data_dic["actual_test_date"] = i[11].strftime('%Y-%m-%d')
        else:
            data_dic["actual_test_date"] = ''

        if i[12] != '' and i[12] is not None:
            data_dic["plan_online_date"] = i[12].strftime('%Y-%m-%d')
        else:
            data_dic["plan_online_date"] = ''

        if i[13] != '' and i[13] is not None:
            data_dic["actual_online_date"] = i[13].strftime('%Y-%m-%d')
        else:
            data_dic["actual_online_date"] = ''
        data_dic["remark"] = safe_decode(i[14])

        data_list.append(data_dic)
    logger.info({"code": 0, "msg": "Success", "count": count, "data": data_list})

    return {"code": 0, "msg": "Success", "count": count, "data": data_list}

@task_page.route('/interface/project_info', methods=['POST', 'GET'])
def project_info():
    page = int(request.args.get("page"))
    page_size = int(request.args.get("limit"))
    limit_start = (page - 1) * page_size
    sql = "select itf.id,p.projects_name,p.model_name,itf.create_by,itf.update_by,itf.create_time,itf.update_time," \
          "itf.status,itf.remark from mongqi.interfaces itf ,mongqi.projects_info p where itf.projects_id = p.projects_id and " \
          "itf.model_id = p.model_id order by id desc limit %s,%s " % (limit_start, page_size)
    data = db_conn.get_all(sql)
    sql_all = "select itf.id,p.projects_name,p.model_name,itf.create_by,itf.update_by,itf.create_time," \
              "itf.update_time,itf.status,itf.remark from mongqi.interfaces itf ,mongqi.projects_info p where itf.projects_id = " \
              "p.projects_id and itf.model_id = p.model_id "
    data_all = db_conn.get_all(sql_all)
    count = len(data_all)
    data_list = []
    for i in data:
        data_dic = {}
        data_dic["id"] = i[0]
        data_dic["projects_name"] = i[1]
        data_dic["model_name"] = i[2]
        data_dic["create_by"] = i[3]
        data_dic["update_by"] = i[4]
        data_dic["create_time"] = i[5].strftime('%Y-%m-%d %H:%M:%S')
        data_dic["update_time"] = i[6].strftime('%Y-%m-%d %H:%M:%S')
        if i[7] == '1':
            data_dic["status"] = "成功"
        elif i[7] == '0':
            data_dic["status"] = "失败"
        else:
            data_dic["status"] = "未执行"
        data_dic["remark"] = i[8]
        data_list.append(data_dic)
    return {"code": 0, "msg": "Success", "count": count, "data": data_list}