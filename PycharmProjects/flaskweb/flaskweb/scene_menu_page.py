import datetime
import json

from flask import Blueprint, render_template, session, url_for, request, make_response, redirect
from _log.log import logger
from mysql_Pool import MySQLConnection
from concurrent.futures import ThreadPoolExecutor

from scene_construct import getbig_Param, getscene_Param

db_conn = MySQLConnection('master')
executor = ThreadPoolExecutor()
scene_menu_page=Blueprint('scene_menu_page',__name__)    #蓝图使用方法，参数里给定文件名，还可以给定url前缀

@scene_menu_page.route('/scene_auto/home', methods=['POST', 'GET'])
def scene_home():
    user = session.get('user')
    if not user:
        return redirect('/')
    sql = "select nick_name from mongqi.sys_user where user_name='%s'" % (user)
    data = db_conn.get_all(sql)
    username = data[0][0]
    return render_template('scene_auto.html', username=username)

@scene_menu_page.route('/add/scene_menu', methods=['POST', 'GET'])
def add_scene():
    target_tb_sql = "SELECT tb_name FROM mongqi.db_info where db_name='fmrealtimedb';"
    data_all = db_conn.get_all(target_tb_sql)
    data_list = []
    for i in data_all:
        db_name = i[0]
        data_list.append(db_name)
    return render_template('scene_add.html', target_tb=data_list)

@scene_menu_page.route('/insert/scene_info', methods=['POST', 'GET'])
def insert_sceneinfo():
    projects_name = request.form.get("projects_name")
    target_tb = request.form.get("target_tb")
    select = request.form.get("select")
    user = session.get('user')
    do_truncate = int(request.form.get("do_truncate"))
    time_now = datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S')
    create_time = time_now
    update_time = time_now
    create_by = user
    update_by = user
    remark = request.form.get("remark")
    sql = "INSERT INTO mongqi.scene_menu (project_name, target_tb, subtask, create_by, create_time, update_by, update_time, remark,do_truncate) VALUES('%s', '%s', '%s', '%s', '%s', '%s', '%s', '%s',%d);" % (
        projects_name, target_tb, select, create_by, create_time, update_by, update_time, remark, do_truncate)
    result, error = db_conn.insert(sql)
    if result == 1:
        code = 200
        message = "添加成功"
        data = {"code": code, "message": message}
        return data
    else:
        code = 300000
        message = "添加失败: %s" % (error)
        data = {"code": code, "message": message}
        return data

@scene_menu_page.route('/edit/scene_menu', methods=['POST', 'GET'])
def edit_scene_menu():
    id = int(request.args.get("id"))
    sql = "SELECT id, project_name, target_tb, subtask, status, create_by, create_time, update_by, update_time, remark, msg,do_truncate FROM mongqi.scene_menu WHERE id=%d" % (
        id)
    data = db_conn.get_all(sql)
    do_truncate_list = ['是', '否']
    data_dic = {}
    for i in data:
        data_dic["id"] = id
        data_dic["project_name"] = i[1]
        data_dic["target_tb"] = i[2]
        data_dic["subtask"] = i[3]
        if i[11] == 1:
            data_dic["do_truncate"] = '是'
        else:
            data_dic["do_truncate"] = '否'
    target_tb_sql = "SELECT tb_name FROM mongqi.db_info where db_name='fmrealtimedb';"
    data_all = db_conn.get_all(target_tb_sql)
    data_list = []
    for i in data_all:
        tb_name = i[0]
        data_list.append(tb_name)
    return render_template('edit_scene.html', data_dic=data_dic, data_list=data_list, do_truncate_list=do_truncate_list)

@scene_menu_page.route('/view/scene_detail', methods=['POST', 'GET'])
def scene_detail():
    id = int(request.args.get("id"))
    sql = "SELECT project_name,status, create_by, update_time,target_tb,subtask,msg FROM mongqi.scene_menu where id=%d" % (
        id)
    data = db_conn.get_all(sql)
    data_dic = {}
    for i in data:
        data_dic["id"] = id
        data_dic["project_name"] = i[0]
        if i[1] == 0:
            data_dic["status"] = "失败"
        elif i[1] == 1:
            data_dic["status"] = "成功 "
        elif i[1] == 2:
            data_dic["status"] = "执行中"
        else:
            data_dic["status"] = "未执行"
        data_dic["create_by"] = i[2]
        data_dic["update_time"] = i[3]
        data_dic["target_tb"] = i[4]
        data_dic["subtask"] = i[5]
        if i[6] is None:
            data_dic["msg"] = ''
        else:
            data_dic["msg"] = i[6]
    return render_template('scene_detail.html', data_dic=data_dic)

@scene_menu_page.route('/get/subtask_selected', methods=['POST', 'GET'])
def get_subtask_selected():
    task_id = int(request.args.get("task_id"))
    subtask_name_sql = "SELECT project_name from mongqi.data_menu where db_type='mysql'  order by create_time desc;"
    subtask_name_list = []
    subtask_name = db_conn.get_all(subtask_name_sql)
    for subtask in subtask_name:
        subtask_name_list.append({'name': subtask[0], 'value': subtask[0]})
    subtask_select = "select subtask from mongqi.scene_menu where id=%d" % (task_id)
    subtask_selected_list = []
    subtask_list = db_conn.get_all(subtask_select)
    for subtask in subtask_list:
        subtask = subtask[0].split(',')
        for a in subtask:
            subtask_selected_list.append(a)
    data = {'subtask_name_list': subtask_name_list, 'subtask_selected_list': subtask_selected_list}
    return data

@scene_menu_page.route('/get/subtask_name', methods=['POST', 'GET'])
def get_subtask_name():
    subtask_name_sql = "SELECT project_name from mongqi.data_menu where db_type='mysql' order by create_time desc;"
    subtask_name_list = []
    subtask_name = db_conn.get_all(subtask_name_sql)
    for subtask in subtask_name:
        subtask_name_list.append({'name': subtask[0], 'value': subtask[0]})
    data = {'subtask_name_list': subtask_name_list}
    return data

@scene_menu_page.route('/update/scene_data', methods=['POST', 'GET'])
def update_scene_data():
    id = int(request.form.get("task_id"))
    project_name = request.form.get("projects_name")
    subtask = request.form.get("select")
    target_tb = request.form.get("target_tb")
    remark = request.form.get("remark").replace("'", "\"")
    if request.form.get("do_truncate") == '是':
        do_truncate = 1
    else:
        do_truncate = 0
    sql = "update mongqi.scene_menu set project_name='%s', subtask='%s', target_tb='%s', remark='%s',do_truncate=%d where id =%d;" % (
        project_name, subtask, target_tb, remark, do_truncate, id)
    result = db_conn.update(sql)
    if result is not None:
        code = 200
        message = "修改成功"
        data = {"code": code, "message": message}
        return data
    else:
        code = 300000
        message = "修改失败"
        data = {"code": code, "message": message}
        return data

@scene_menu_page.route('/exec/del_scene', methods=['POST', 'GET'])
def exec_del_scene():
    id = int(request.form.get("id"))
    sql = "delete from mongqi.scene_menu where id=%d" % (id)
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

@scene_menu_page.route('/auto/scene_menu', methods=['POST', 'GET'])
def scene_menu():
    page = int(request.args.get("page"))
    page_size = int(request.args.get("limit"))
    limit_start = (page - 1) * page_size
    sql = "SELECT id, status, create_by, create_time, update_by, update_time, remark,project_name,target_tb,subtask FROM mongqi.scene_menu order by id desc limit %s,%s " % (
        limit_start, page_size)
    data = db_conn.get_all(sql)
    sql_all = "SELECT id, status, create_by, create_time, update_by, update_time, remark,project_name,target_tb,subtask FROM mongqi.scene_menu order by id desc"
    data_all = db_conn.get_all(sql_all)
    count = len(data_all)
    data_list = []
    for i in data:
        data_dic = {}
        data_dic["id"] = i[0]
        data_dic["create_by"] = i[2]
        data_dic["update_by"] = i[4]
        data_dic["create_time"] = i[3].strftime('%Y-%m-%d %H:%M:%S')
        data_dic["update_time"] = i[5].strftime('%Y-%m-%d %H:%M:%S')
        if i[1] == 1:
            data_dic["status"] = "成功"
        elif i[1] == 0:
            data_dic["status"] = "失败"
        elif i[1] == 2:
            data_dic["status"] = "执行中"
        else:
            data_dic["status"] = "未执行"
        data_dic["remark"] = i[6]
        data_dic["project_name"] = i[7]
        data_dic["target_tb"] = i[8]
        data_dic["subtask"] = i[9]
        data_list.append(data_dic)
    return {"code": 0, "msg": "Success", "count": count, "data": data_list}

@scene_menu_page.route('/search/scene_menu', methods=['POST', 'GET'])
def search_scene_menu():
    global sql_all, sql
    page = int(request.args.get("page"))
    page_size = int(request.args.get("limit"))
    limit_start = (page - 1) * page_size
    projects_name = request.args.get("projects_name")
    if projects_name != "":
        param_projects_name = "`project_name` like" + '"' + '%' + '%s' % (projects_name) + '%' + '"'
    else:
        param_projects_name = ""

    sql_list = [param_projects_name]
    sql_real = []
    for sql_data in sql_list:
        if sql_data != "":
            sql_real.append(sql_data)

    if len(sql_real) == 0:
        sql = "SELECT id, project_name, target_tb, subtask, status, create_by, create_time, update_by, update_time, remark, msg FROM mongqi.scene_menu order by id desc limit %s,%s " % (
            limit_start, page_size)
        sql_all = "SELECT id, project_name, target_tb, subtask, status, create_by, create_time, update_by, update_time, remark, msg FROM mongqi.scene_menu"
    elif len(sql_real) == 1:
        sql = "SELECT id, project_name, target_tb, subtask, status, create_by, create_time, update_by, update_time, remark, msg FROM mongqi.scene_menu  where %s order by id desc limit %s,%s " % (
            sql_real[0], limit_start, page_size)
        sql_all = "SELECT id, project_name, target_tb, subtask, status, create_by, create_time, update_by, update_time, remark, msg FROM mongqi.scene_menu  where %s" % (
            sql_real[0])
    data = db_conn.get_all(sql)
    data_all = db_conn.get_all(sql_all)
    count = len(data_all)
    data_list = []
    for i in data:
        data_dic = {}
        data_dic["id"] = i[0]
        data_dic["project_name"] = i[1]
        data_dic["target_tb"] = i[2]
        if i[4] == 0:
            data_dic["status"] = "失败"
        elif i[4] == 1:
            data_dic["status"] = "成功 "
        elif i[4] == 2:
            data_dic["status"] = "执行中"
        else:
            data_dic["status"] = "未执行"
        data_dic["subtask"] = i[3]
        data_dic["create_by"] = i[5]
        data_dic["create_time"] = i[6].strftime('%Y-%m-%d %H:%M:%S')
        data_dic["update_by"] = i[7]
        data_dic["update_time"] = i[8].strftime('%Y-%m-%d %H:%M:%S')
        data_dic["remark"] = i[9]
        data_dic["msg"] = i[10]
        data_list.append(data_dic)

    return {"code": 0, "msg": "Success", "count": count, "data": data_list}


@scene_menu_page.route('/exec/scene_menu', methods=['POST', 'GET'])
def exec_scene_menu():
    global id, re_msg
    try:

        task_id = int(request.form.get("id"))
        sql = "select subtask from mongqi.scene_menu where id={0} ".format(task_id)
        data = db_conn.get_all(sql)  # 获取待执行的子任务名称
        if ',' in data[0][0]:
            subtask = tuple(data[0][0].split(','))
            subtask_sql = 'select id from mongqi.data_menu where project_name in {0} order by FIELD(project_name,"'.format(
                subtask)
            subtask_sql += '","'.join(data[0][0].split(','))
            subtask_sql = subtask_sql + '")'
        else:
            subtask = data[0][0]
            subtask_sql = "select id from mongqi.data_menu where project_name = '{0}'".format(subtask)
        subtask_id_list = []  # 存储待执行的子任务对应id
        subtak_id = db_conn.get_all(subtask_sql)  # 获取待执行的子任务对应id
        for subtak_info in subtak_id:
            subtask_id_list.append(subtak_info[0])
        target_tb_sql = "select target_tb,do_truncate from mongqi.scene_menu where id={0} ".format(task_id)
        target_tb = db_conn.get_one(target_tb_sql)[0]
        do_truncate = int(db_conn.get_one(target_tb_sql)[1])
        msg = ''
        num_list = []
        for id in subtask_id_list:
            sql_json = "select db_type,data_json from mongqi.data_menu  where id=%d " % id
            data = db_conn.get_all(sql_json)
            db_type = data[0][0]
            data_json = json.loads(data[0][1])
            if db_type == 'mysql':
                num = data_json["num"]
                num_list.append(num)
        if int(min(num_list)) > 10000:
            args = [subtask_id_list, task_id, target_tb, do_truncate]
            executor.submit(lambda p: getbig_Param(*p), args)
            code = 200
            message = "开始执行任务，若构造大数据量，请等待片刻后点击'查询'查看最新执行状态"
            data = {"code": code, "message": message}
            return data
        else:
            if do_truncate == 1:
                # 清空目标表数据
                truncate_table = "truncate table fmrealtimedb.{0}".format(target_tb)
                db_conn.truncate(truncate_table)
            for id in subtask_id_list:
                sql_status = "update mongqi.scene_menu set status=2,msg='' where id={0} ".format(task_id)
                db_conn.update(sql_status)
                sql_json = "select db_type,data_json from mongqi.data_menu  where id=%d " % id
                data = db_conn.get_all(sql_json)
                db_type = data[0][0]
                data_json = json.loads(data[0][1])
                if db_type == 'mysql':
                    num = data_json["num"]
                    db_name = data_json["db_name"]
                    tb_name = data_json["tb_name"]
                    data_column = data_json["dataList"]  # 字段名、属性、构造方法组成的json
                    flag, err_msg = getscene_Param(id, num, db_name, tb_name, data_column, target_tb, task_id,
                                                   do_truncate)
                    if flag == 1:
                        code = 200
                        message = "开始执行任务，若构造大数据量，请等待片刻后点击'查询'查看最新执行状态"
                        re_msg = "执行成功！！共向mysql表{0}.{1}构造{2}条数据; \n".format(db_name, tb_name, num)
                        data = {"code": code, "message": message}
                    else:
                        code = 300000
                        message = str(err_msg)
                        re_msg = err_msg
                        data = {"code": code, "message": message}
                        return data
                else:
                    code = 300000
                    message = "数据类型异常，请检查后重新执行"
                    data = {"code": code, "message": message}
                msg += re_msg
        end_time = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        sql = "update mongqi.scene_menu set status=1,msg='%s',update_time='%s' where id=%d " % (
            msg, end_time, task_id)
        db_conn.update(sql)
        return data
    except Exception as e:
        logger.error(e)
        sql = "update mongqi.scene_menu set status=0,msg='%s' where id=%d " % (
            str(e).replace("'", '"'), task_id)
        db_conn.update(sql)
        data = {"code": 300000, "message": e}
        return data