import datetime

import pymysql
from flask import Blueprint, render_template, session, redirect, request
from utils.mysql_Pool import MySQLConnection
from concurrent.futures import ThreadPoolExecutor
from mock.mock_refresh import postrequests
refresh = postrequests()

db_conn = MySQLConnection('master')
executor = ThreadPoolExecutor()
mock_page=Blueprint('mock_page',__name__)    #蓝图使用方法，参数里给定文件名，还可以给定url前缀

@mock_page.route('/exec/del', methods=['POST', 'GET'])
def exec_del():
    id = int(request.form.get("id"))
    sql = "delete from mongqi.dy_data_node where id=%d" % (id)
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

@mock_page.route('/add/mockinfo', methods=['POST', 'GET'])
def addmockinfo():
    return render_template('add_mockinfo.html')

@mock_page.route('/del/mockinfo', methods=['POST', 'GET'])
def delmockinfo():
    return render_template('del_mockinfo.html')

@mock_page.route('/edit/mockinfo', methods=['POST', 'GET'])
def edit_mockinfo():
    id = int(request.args.get("id"))
    sql = "select `group`,InterfaceId,do_encrypt,operation,remark from mongqi.dy_data_node where id=%d" % (id)
    data = db_conn.get_all(sql)
    data_list = ['是', '否']
    data_dic = {}
    for i in data:
        data_dic["id"] = id
        data_dic["group"] = i[0]
        data_dic["InterfaceId"] = i[1]
        if i[2] == '0':
            data_dic["do_encrypt"] = "否"
        elif i[2] == '1':
            data_dic["do_encrypt"] = "是"
        else:
            data_dic["do_encrypt"] = ""

        data_dic["operation"] = i[3]
        data_dic["remark"] = i[4]

    return render_template('edit_mock.html', data_dic=data_dic, data_list=data_list)


@mock_page.route('/update/mockinfo', methods=['POST', 'GET'])
def update_mockinfo():
    id = int(request.form.get("id"))
    group = request.form.get("group")
    InterfaceId = request.form.get("InterfaceId")
    do_encrypt = request.form.get("do_encrypt")
    if do_encrypt == "是":
        do_encrypt = '1'
    elif do_encrypt == "否":
        do_encrypt = '0'
    else:
        do_encrypt = ""
    remark = request.form.get("remark")
    modify_date = datetime.datetime.now()
    sql = "update mongqi.dy_data_node set `group`='%s',InterfaceId='%s',do_encrypt='%s',remark='%s',modify_date='%s' where id=%d; " % \
          (group, InterfaceId, do_encrypt, remark, modify_date, id)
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

@mock_page.route('/add/mock', methods=['POST', 'GET'])
def mockinfo():
    user = session.get('user')
    if not user:
        return redirect('/')
    sql = "select nick_name from mongqi.sys_user where user_name='%s'" % (user)
    data = db_conn.get_all(sql)
    username = data[0][0]
    if request.method == 'GET':
        return render_template('contact.html', username=username)

@mock_page.route('/mock/detail', methods=['POST', 'GET'])
def mock_detail():
    page = int(request.args.get("page"))
    page_size = int(request.args.get("limit"))
    limit_start = (page - 1) * page_size

    sql = "select id,`group`,InterfaceId,do_encrypt,remark,operation,create_date,modify_date,status from mongqi.dy_data_node order by id desc limit %s,%s " % (
        limit_start, page_size)
    sql_all = "select id,`group`,InterfaceId,do_encrypt,remark,operation,create_date,modify_date,status from mongqi.dy_data_node"
    data = db_conn.get_all(sql)
    data_all = db_conn.get_all(sql_all)
    count = len(data_all)
    data_list = []
    for i in data:
        data_dic = {}
        data_dic["id"] = i[0]
        data_dic["group"] = i[1]
        data_dic["InterfaceId"] = i[2]
        if i[3] == '0':
            data_dic["do_encrypt"] = "否"
        elif i[3] == '1':
            data_dic["do_encrypt"] = "是"
        else:
            data_dic["do_encrypt"] = ""
        data_dic["remark"] = i[4]
        if i[5] == 0:
            data_dic["operation"] = "删除"
        elif i[5] == 1:
            data_dic["operation"] = "新增"
        data_dic["create_date"] = i[6].strftime('%Y-%m-%d %H:%M:%S')
        data_dic["modify_date"] = i[7].strftime('%Y-%m-%d %H:%M:%S')
        if i[8] == '1':
            data_dic["status"] = "成功"
        elif i[8] == '0':
            data_dic["status"] = "失败"
        else:
            data_dic["status"] = "未执行"

        data_list.append(data_dic)
    return {"code": 0, "msg": "", "count": count, "data": data_list}


@mock_page.route('/exec/mock', methods=['POST', 'GET'])
def exec_mock():
    # 游标对象：用于执行查询和获取结果
    # 连接数据库
    conn = pymysql.connect(
        host='10.1.48.218',
        port=3306,
        user='root',
        password='Cqm4ycPb',
        db='datagateway',
        charset='utf8'
    )
    conn1 = pymysql.connect(
        host='10.1.48.203',
        port=3306,
        user='root',
        password='Jtv4NE1l',
        db='datarunner',
        charset='utf8'
    )
    cur = conn.cursor()
    # 游标对象：用于执行查询和获取结果
    cur1 = conn1.cursor()
    ds_code = request.form.get("group")
    node_en_name = request.form.get("InterfaceId")
    # 从网关表获取字段值
    sql_datagateway = "SELECT ds_code,cache_table_name,node_code,node_en_name,node_ch_name,cache_day,is_login,is_callback,state,subscribe_time,datanode_type,time_out,is_remote,is_turn_syn,version,data_source_id,node_version,data_version,current_status,daily_visits,res_store_tablename FROM `datagateway`.`dy_data_node` WHERE `ds_code` = '%s' AND `node_en_name`= '%s' ORDER BY `create_date` DESC " % (
        ds_code, node_en_name)
    cur.execute(sql_datagateway)
    datagateway_info = cur.fetchall()

    # 判断datarunner库的表是否已存在接口信息
    sql_data = "select ds_code,node_en_name from `datarunner`.`dy_data_node` where `ds_code` = '%s' AND `node_en_name`= '%s'" % (
        ds_code, node_en_name)
    cur1.execute(sql_data)
    data = cur1.fetchall()
    id = int(request.form.get("id"))
    if request.form.get("do_encrypt") == "是":
        do_encrypt = '1'
    elif request.form.get("do_encrypt") == "否":
        do_encrypt = '0'
    else:
        do_encrypt = ''
    error_sql = "update mongqi.dy_data_node set status='0' where  id=%d" % (id)
    succ_sql = "update mongqi.dy_data_node set status='1' where id=%d" % (id)
    if do_encrypt == '0':
        if len(datagateway_info) < 1:
            response_code = 300000
            er_msg = '网关表无此接口信息，请检查后再执行！！！'
            cur1.execute(error_sql)
            conn1.commit()
            conn1.close()
            return {"code": response_code, "message": er_msg}
        else:
            if len(data) > 0:
                response_code = 300000
                er_msg = '`datarunner`.`dy_data_node` 表中已存在该接口信息，请先删除！！！'
                cur1.execute(error_sql)
                conn1.commit()
                conn1.close()
                return {"code": response_code, "message": er_msg}
            else:
                sql_datarunner = "INSERT INTO `datarunner`.`dy_data_node`(`ds_code`, `cache_table_name`, `node_code`, `node_en_name`, `node_ch_name`, `is_cache`, `cache_day`, `is_login`, `is_callback`, `find_cache_script`, `state`, `kafka_topic`, `subscribe_time`, `server_address`, `datanode_type`, `remarks`, `time_out`, `db_group`, `is_remote`, `is_turn_syn`, `version`, `application`, `address`, `data_source_id`, `is_connect_rules`, `old_method`, `res_sample`, `max_concurrent`, `node_version`, `data_version`, `current_status`, `daily_visits`, `cache_type`, `encrypt_script`, `res_store_tablename`, `connect_proxy`, `max_flow`, `query_more_ds`, `outside_push`, `query_cache`, `do_encrypt`, `account`, `secret_key`, `username`, `password`, `sample`, `subsequent_call`, `pre_call`, `is_product_daily_visits_effective`, `node_type`) VALUES ('%s', '%s', '%s', '%s', '%s', 1, %s, %s, %s, null, '%s', null, %s, null, '%s', '',%s, '', %s, %s, '%s', null, null, %s, b'1', NULL, NULL, 0, '%s', %s, '%s', %s, 'HBASE', NULL, '%s', 0, 500, 0, NULL, NULL, %s, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);" % (
                    datagateway_info[0][0], datagateway_info[0][1], datagateway_info[0][2], datagateway_info[0][3],
                    datagateway_info[0][4], datagateway_info[0][5], datagateway_info[0][6], datagateway_info[0][7],
                    datagateway_info[0][8], datagateway_info[0][9], datagateway_info[0][10],
                    datagateway_info[0][11],
                    datagateway_info[0][12], datagateway_info[0][13], datagateway_info[0][14],
                    datagateway_info[0][15],
                    datagateway_info[0][16], datagateway_info[0][17], datagateway_info[0][18],
                    datagateway_info[0][19],
                    datagateway_info[0][20], do_encrypt)
                cur1.execute(sql_datarunner)
                response_code = 200
                er_msg = '节点数据添加成功！！mock节点已刷新！！'
                cur1.execute(succ_sql)
                conn1.commit()
                conn.commit()
                conn.close()
                conn1.close()
                refresh.post()
                return {"code": response_code, "message": er_msg}


    elif do_encrypt == '1':
        if len(datagateway_info) < 1:
            response_code = 300000
            er_msg = '网关表无此接口信息，请检查后再执行！！！'
            cur1.execute(error_sql)
            conn1.commit()
            conn1.close()
            return {"code": response_code, "message": er_msg}
        else:
            if len(data) > 0:
                response_code = 300000
                er_msg = '`datarunner`.`dy_data_node` 表中已存在该接口信息，请先删除！！！'
                cur1.execute(error_sql)
                conn1.commit()
                conn1.close()
                return {"code": response_code, "message": er_msg}

            else:
                sql_datarunner = "INSERT INTO `datarunner`.`dy_data_node`(`ds_code`, `cache_table_name`, `node_code`, `node_en_name`, `node_ch_name`, `is_cache`, `cache_day`, `is_login`, `is_callback`, `find_cache_script`, `state`, `kafka_topic`, `subscribe_time`, `server_address`, `datanode_type`, `remarks`, `time_out`, `db_group`, `is_remote`, `is_turn_syn`, `version`, `application`, `address`, `data_source_id`, `is_connect_rules`, `old_method`, `res_sample`, `max_concurrent`, `node_version`, `data_version`, `current_status`, `daily_visits`, `cache_type`, `encrypt_script`, `res_store_tablename`, `connect_proxy`, `max_flow`, `query_more_ds`, `outside_push`, `query_cache`, `do_encrypt`, `account`, `secret_key`, `username`, `password`, `sample`, `subsequent_call`, `pre_call`, `is_product_daily_visits_effective`, `node_type`) VALUES ('%s', '%s', '%s', '%s', '%s', 1, %s, %s, %s, null, '%s', null, %s, null, '%s', '',%s, '', %s, %s, '%s', null, null, %s, b'1', NULL, NULL, 0, '%s', %s, '%s', %s, 'HBASE', NULL, '%s', 0, 500, 0, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);" % (
                    datagateway_info[0][0], datagateway_info[0][1], datagateway_info[0][2], datagateway_info[0][3],
                    datagateway_info[0][4], datagateway_info[0][5], datagateway_info[0][6], datagateway_info[0][7],
                    datagateway_info[0][8], datagateway_info[0][9], datagateway_info[0][10],
                    datagateway_info[0][11], datagateway_info[0][12], datagateway_info[0][13],
                    datagateway_info[0][14], datagateway_info[0][15], datagateway_info[0][16],
                    datagateway_info[0][17], datagateway_info[0][18], datagateway_info[0][19],
                    datagateway_info[0][20])
                cur1.execute(sql_datarunner)
                response_code = 200
                er_msg = "节点数据添加成功！！mock节点已刷新！！"
                cur1.execute(succ_sql)
                conn1.commit()
                conn.commit()
                conn.close()
                conn1.close()
                refresh.post()
                return {"code": response_code, "message": er_msg}
    elif do_encrypt == '':
        sql_data = "select ds_code,node_en_name from `datarunner`.`dy_data_node` where `ds_code` = '%s' AND `node_en_name`= '%s'" % (
            ds_code, node_en_name)
        cur1.execute(sql_data)
        data = cur1.fetchall()
        if len(data) > 0:
            del_sql = "delete from `datarunner`.`dy_data_node` where `ds_code` = '%s' AND `node_en_name`= '%s'" % (
                ds_code, node_en_name)
            cur1.execute(del_sql)

            response_code = 200  # 数据删除成功
            er_msg = '`datarunner`.`dy_data_node` 表中数据删除成功！！！'
            cur1.execute(succ_sql)
            conn1.commit()
            conn1.close()
            return {"code": response_code, "message": er_msg}
        else:
            response_code = 300000  # datarunner表无数据
            er_msg = '`datarunner`.`dy_data_node` 表中不存在节点数据，请检查！！！'
            cur1.execute(error_sql)
            conn1.commit()
            conn1.close()
            return {"code": response_code, "message": er_msg}
    else:
        response_code = 300000
        er_msg = "加密字段输入错误，请重新输入(0：否，1：是)"
        cur1.execute(error_sql)
        conn1.commit()
        conn1.close()
        return {"code": response_code, "message": er_msg}


@mock_page.route('/insert/mock_info', methods=['POST', 'GET'])
def insert_mockinfo():
    group = request.form.get("group")
    InterfaceId = request.form.get("interfaceId")
    if request.form.get("do_encrypt") is None:
        operation = 0
        do_encrypt = ""
    else:
        operation = 1
        do_encrypt = request.form.get("do_encrypt")
    if do_encrypt == "是":
        do_encrypt = '1'
    elif do_encrypt == "否":
        do_encrypt = '0'
    remark = request.form.get("remark")
    sql = "INSERT INTO mongqi.dy_data_node (`group`, InterfaceId, do_encrypt, remark,operation,status) VALUES('%s', '%s',  '%s', '%s',%d,'');" % (
        group, InterfaceId, do_encrypt, remark, operation)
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

@mock_page.route('/search/mockinfo', methods=['POST', 'GET'])
def search_mockinfo():
    global sql_all, sql
    page = int(request.args.get("page"))
    page_size = int(request.args.get("limit"))
    limit_start = (page - 1) * page_size
    group = request.args.get("group")
    InterfaceId = request.args.get("InterfaceId")
    if group != "":
        param_group = "`group` like" + '"' + '%' + '%s' % (group) + '%' + '"'
    else:
        param_group = ""

    if InterfaceId != "":
        param_InterfaceId = 'InterfaceId like' + '"' + '%' + '%s' % (InterfaceId) + '%' + '"'
    else:
        param_InterfaceId = ""

    sql_list = [param_group, param_InterfaceId]
    sql_real = []
    for sql_data in sql_list:
        if sql_data != "":
            sql_real.append(sql_data)

    if len(sql_real) == 0:
        sql = "select id,`group`,InterfaceId,do_encrypt,username,create_date,modify_date,remark,operation,status from mongqi.dy_data_node order by id desc limit %s,%s " % (
            limit_start, page_size)
        sql_all = "select id,`group`,InterfaceId,do_encrypt,username,create_date,modify_date,remark,operation,status from mongqi.dy_data_node  "
    elif len(sql_real) == 1:
        sql = "select id,`group`,InterfaceId,do_encrypt,username,create_date,modify_date,remark,operation,status from mongqi.dy_data_node  where %s order by id desc limit %s,%s " % (
            sql_real[0], limit_start, page_size)
        sql_all = "select id,`group`,InterfaceId,do_encrypt,username,create_date,modify_date,remark,operation,status from mongqi.dy_data_node  where %s" % (
            sql_real[0])
    elif len(sql_real) == 2:
        sql = "select select id,`group`,InterfaceId,do_encrypt,username,create_date,modify_date,remark,operation,status from mongqi.dy_data_node  where %s and %s order by id desc limit %s,%s " % (
            sql_real[0], sql_real[1], limit_start, page_size)
        sql_all = "select id,`group`,InterfaceId,do_encrypt,username,create_date,modify_date,remark,operation,status from mongqi.dy_data_node  where %s and %s " % (
            sql_real[0], sql_real[1])
    data = db_conn.get_all(sql)
    data_all = db_conn.get_all(sql_all)
    count = len(data_all)
    data_list = []
    for i in data:
        data_dic = {}
        data_dic["id"] = i[0]
        data_dic["group"] = i[1]
        data_dic["InterfaceId"] = i[2]
        if i[3] == '0':
            data_dic["do_encrypt"] = "否"
        elif i[3] == '1':
            data_dic["do_encrypt"] = "是"
        else:
            data_dic["do_encrypt"] = ""
        data_dic["username"] = i[4]
        data_dic["create_date"] = i[5].strftime('%Y-%m-%d %H:%M:%S')
        data_dic["modify_date"] = i[6].strftime('%Y-%m-%d %H:%M:%S')
        data_dic["remark"] = i[7]
        if i[8] == 0:
            data_dic["operation"] = "删除"
        elif i[8] == 1:
            data_dic["operation"] = "新增"

        if i[9] == '1':
            data_dic["status"] = "成功"
        elif i[9] == '0':
            data_dic["status"] = "失败"
        else:
            data_dic["status"] = "未执行"
        data_list.append(data_dic)

    return {"code": 0, "msg": "Success", "count": count, "data": data_list}