import ast
import datetime
import io
import json
import re
import time
import pandas as pd
from flask import Blueprint, render_template, session, request, make_response,redirect
# from werkzeug.utils import redirect
from _log.log import logger
from pymysql.converters import escape_string
from concurrent.futures import ThreadPoolExecutor
from data.construct_data import getParam
from data.data_to_hbase import data2Hbase
from utils.mysql_Pool import MySQLConnection
from utils.safeTools import safe_decode
executor = ThreadPoolExecutor()

data_menu_page=Blueprint('data_menu_page',__name__)    #蓝图使用方法，参数里给定文件名，还可以给定url前缀



@data_menu_page.route('/interface/home', methods=['POST', 'GET'])
def interface_home():
    user = session.get('user')
    if not user:
        return redirect('/')
    db_conn = MySQLConnection('master')
    try:
        sql = "select nick_name from mongqi.sys_user where user_name=%s"
        data = db_conn.get_all(sql, (user,))
        username = data[0][0]
    finally:
        db_conn.close()
    return render_template('InterfacePage.html', username=username)

@data_menu_page.route('/auto/data_menu', methods=['POST', 'GET'])
def data_menu():
    page = int(request.args.get("page"))
    page_size = int(request.args.get("limit"))
    limit_start = (page - 1) * page_size
    db_conn = MySQLConnection('master')
    try:
        sql = "SELECT id, project_name, db_type, num, status, create_by, create_time, update_by, update_time, remark FROM mongqi.data_menu order by id desc limit %s,%s"
        data = db_conn.get_all(sql, (limit_start, page_size))
        sql_all = "SELECT id, project_name, db_type, num, status, create_by, create_time, update_by, update_time, remark FROM mongqi.data_menu order by id desc"
        data_all = db_conn.get_all(sql_all)
        count = len(data_all)
        data_list = []
        for i in data:
            data_dic = {}
            data_dic["id"] = i[0]
            data_dic["projects_name"] = i[1]
            data_dic["db_type"] = i[2]
            data_dic["num"] = i[3]
            data_dic["create_by"] = safe_decode(i[5])
            data_dic["update_by"] = safe_decode(i[7])
            data_dic["create_time"] = i[6].strftime('%Y-%m-%d %H:%M:%S')
            data_dic["update_time"] = i[8].strftime('%Y-%m-%d %H:%M:%S')
            if i[4] == 1:
                data_dic["status"] = "成功"
            elif i[4] == 0:
                data_dic["status"] = "失败"
            elif i[4] == 2:
                data_dic["status"] = "执行中"
            else:
                data_dic["status"] = "未执行"
            data_dic["remark"] = i[9]
            data_list.append(data_dic)

        return {"code": 0, "msg": "Success", "count": count, "data": data_list}
    finally:
        db_conn.close()

@data_menu_page.route('/exec/del_menu', methods=['POST', 'GET'])
def exec_del_menu():
    id = int(request.form.get("id"))
    db_conn = MySQLConnection('master')
    try:
        sql = "delete from mongqi.data_menu where id=%s"
        result, error = db_conn.delete(sql, (id,))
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
    finally:
        db_conn.close()


@data_menu_page.route('/edit/data_menu', methods=['POST', 'GET'])
def edit_data_menu():
    id = int(request.args.get("id"))
    db_conn = MySQLConnection('master')
    try:
        sql = "SELECT project_name, db_type, num, data_json,status, create_by, create_time, update_by, update_time, remark FROM mongqi.data_menu where id=%s"
        data = db_conn.get_all(sql, (id,))
        db_type_list = ['mysql', 'hbase', 'hive']
        data_dic = {}
        for i in data:
            data_dic["id"] = id
            data_dic["project_name"] = i[0]
            data_dic["db_type"] = i[1]
            data_dic["num"] = i[2]
            json_list = json.loads(i[3])
            if data_dic["db_type"] == 'mysql':
                data_dic["db_name"] = json_list["db_name"]
                data_dic["tb_name"] = json_list["tb_name"]
            elif data_dic["db_type"] == 'hbase':
                data_dic["hb_tb_name"] = json_list["hb_tb_name"]
                data_dic["hbase_liecu"] = json_list["hbase_liecu"]
        return render_template('edit_autoPage.html', data_dic=data_dic, data_list=db_type_list)
    finally:
        db_conn.close()


@data_menu_page.route('/cp/data_menu', methods=['POST', 'GET'])
def cp_data_menu():
    id = int(request.args.get("id"))
    db_conn = MySQLConnection('master')
    try:
        sql = "SELECT project_name, db_type, num, data_json,status, create_by, create_time, update_by, update_time, remark FROM mongqi.data_menu where id=%s"
        data = db_conn.get_all(sql, (id,))
        db_type_list = ['mysql', 'hbase', 'hive']
        data_dic = {}
        for i in data:
            data_dic["id"] = id
            data_dic["project_name"] = i[0]
            data_dic["db_type"] = i[1]
            data_dic["num"] = i[2]
            json_list = json.loads(i[3])
            if data_dic["db_type"] == 'mysql':
                data_dic["db_name"] = json_list["db_name"]
                data_dic["tb_name"] = json_list["tb_name"]
            elif data_dic["db_type"] == 'hbase':
                data_dic["hb_tb_name"] = json_list["hb_tb_name"]
                data_dic["hbase_liecu"] = json_list["hbase_liecu"]
        return render_template('cp_autoPage.html', data_dic=data_dic, data_list=db_type_list)
    finally:
        db_conn.close()


@data_menu_page.route('/insert/data_menu', methods=['POST', 'GET'])
def insert_data_menu():
    time_now = datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S')
    user = session.get('user')
    data = json.loads(request.get_data())
    projects_name = data["projects_name"]
    db_type = data["db_type"]
    num = int(data["num"])
    remark = data["remark"]

    create_time = time_now
    update_time = time_now
    create_by = user
    update_by = user

    db_conn = MySQLConnection('master')
    try:
        if db_type == 'mysql':
            db_name = data["db_name"]
            tb_name = data["tb_name"]
            dataList = data["dataList"]
            data_json = {"num": num, "db_name": db_name, "tb_name": tb_name, "dataList": dataList}
            data_json = json.dumps(data_json, ensure_ascii=False)
            sql_all = "INSERT INTO mongqi.data_menu(project_name, db_type, num, data_json, create_by, create_time, update_by, update_time, remark) VALUES(%s, %s, %s, %s, %s, %s, %s, %s, %s)"
            result, error = db_conn.insert(sql_all, (projects_name, db_type, num, data_json, create_by, create_time, update_by, update_time, remark))

        elif db_type == 'hbase':
            hb_tb_name = data["hb_tb_name"]
            hbase_liecu = data["hbase_liecu"]
            dataList = data["dataList"]
            data_json = {"num": num, "hb_tb_name": hb_tb_name, "hbase_liecu": hbase_liecu, "dataList": dataList}
            data_json = json.dumps(data_json, ensure_ascii=False)
            data_json = escape_string(data_json)
            sql_all = "INSERT INTO mongqi.data_menu(project_name, db_type, num, data_json, create_by, create_time, update_by, update_time, remark) VALUES(%s, %s, %s, %s, %s, %s, %s, %s, %s)"
            result, error = db_conn.insert(sql_all, (projects_name, db_type, num, data_json, create_by, create_time, update_by, update_time, remark))
        
        if result == 1:
            code = 200
            message = "添加成功"
            data = {"code": code, "message": message}
        else:
            code = 300000
            message = "添加失败: %s" % (error)
            data = {"code": code, "message": message}
        return data
    finally:
        db_conn.close()


@data_menu_page.route('/search/data_menu', methods=['POST', 'GET'])
def search_data_menu():
    page = int(request.args.get("page"))
    page_size = int(request.args.get("limit"))
    limit_start = (page - 1) * page_size
    projects_name = request.args.get("projects_name")
    db_type = request.args.get("db_type")
    
    conditions = []
    params = []
    if projects_name:
        conditions.append("`project_name` LIKE %s")
        params.append(f'%{projects_name}%')
    if db_type:
        conditions.append("`db_type` LIKE %s")
        params.append(f'%{db_type}%')
    
    where_clause = " AND ".join(conditions) if conditions else "1=1"
    
    db_conn = MySQLConnection('master')
    try:
        sql = f"SELECT id, project_name, db_type, num, data_json,status, create_by, create_time, update_by, update_time, remark FROM mongqi.data_menu WHERE {where_clause} ORDER BY id DESC LIMIT %s,%s"
        sql_all = f"SELECT id, project_name, db_type, num, data_json,status, create_by, create_time, update_by, update_time, remark FROM mongqi.data_menu WHERE {where_clause}"
        
        data = db_conn.get_all(sql, params + [limit_start, page_size])
        data_all = db_conn.get_all(sql_all, params)
        count = len(data_all)
        data_list = []
        for i in data:
            data_dic = {}
            data_dic["id"] = i[0]
            data_dic["projects_name"] = i[1]
            data_dic["db_type"] = i[2]
            if i[5] == 0:
                data_dic["status"] = "失败"
            elif i[5] == 1:
                data_dic["status"] = "成功 "
            elif i[5] == 2:
                data_dic["status"] = "执行中"
            else:
                data_dic["status"] = "未执行"
            data_dic["num"] = i[3]
            data_dic["data_json"] = i[4]
            data_dic["create_by"] = safe_decode(i[6])
            data_dic["create_time"] = i[7].strftime('%Y-%m-%d %H:%M:%S')
            data_dic["update_by"] = safe_decode(i[8])
            data_dic["update_time"] = i[9].strftime('%Y-%m-%d %H:%M:%S')
            data_dic["remark"] = i[10]
            data_list.append(data_dic)
        return {"code": 0, "msg": "Success", "count": count, "data": data_list}
    finally:
        db_conn.close()

@data_menu_page.route('/add/data_menu', methods=['POST', 'GET'])
def adddata_menu():
    return render_template('auto_addPage.html')

@data_menu_page.route('/export/data_menu', methods=['POST', 'GET'])
def export_task():
    db_conn = MySQLConnection('master')
    try:
        test_info_sql = "select project_name,db_type,num,create_by,create_time,update_by,update_time,status,remark,msg from mongqi.data_menu"
        data = db_conn.get_all(test_info_sql)
        
        project_name = []
        db_type = []
        num = []
        create_by = []
        create_time = []
        update_by = []
        update_time = []
        status = []
        remark = []
        msg = []
        
        for info in data:
            project_name.append(info[0])
            db_type.append(info[1])
            num.append(info[2])
            create_by.append(info[3])
            create_time.append(info[4])
            update_by.append(info[5])
            update_time.append(info[6])
            status.append(info[7])
            remark.append(info[8])
            msg.append(info[9])

        latest_data = {}
        latest_data['项目名称'] = project_name
        latest_data['数据库类型'] = db_type
        latest_data['构造数量'] = num
        latest_data['创建人'] = create_by
        latest_data['创建时间'] = create_time
        latest_data['修改人'] = update_by
        latest_data['修改时间'] = update_time
        latest_data['执行状态'] = status
        latest_data['备注'] = remark
        latest_data['执行详情'] = msg
        
        df = pd.DataFrame(latest_data)
        out = io.BytesIO()
        writer = pd.ExcelWriter(out, engine='xlsxwriter')
        df.to_excel(excel_writer=writer, index=False, sheet_name='示例')
        writer.save()
        file_name = "AutoContruct_" + time.strftime('%Y8%m%d', time.localtime(time.time())) + '.xlsx'
        response = make_response(out.getvalue())
        response.headers["Content-Disposition"] = "attachment; filename=%s" % file_name
        response.headers["Content-type"] = "application/x-xls"
        return response
    finally:
        db_conn.close()

@data_menu_page.route('/get/update_column', methods=['POST', 'GET'])
def get_update_column():
    request_id = int(request.args.get("id"))
    db_conn = MySQLConnection('master')
    try:
        sql_all = "select data_json from mongqi.data_menu  where id=%s"
        data = db_conn.get_all(sql_all, (request_id,))
        data_json = json.loads(data[0][0])
        data_column = data_json["dataList"]
        data_column_new = []
        for s in data_column:
            for k, v in s.items():
                if isinstance(v, str) :
                    k.replace('"', '\\"')
                    v.replace('"', '\\"')
            data_column_new.append(s)
        count = len(data)
        method_list = ['随机身份证号', '随机产品号', '随机日期', '自增数字', '自定义']
        return {"code": 0, "msg": "Success", "count": count, "data": data_column}
    finally:
        db_conn.close()


@data_menu_page.route('/get/column', methods=['POST', 'GET'])
def get_column():
    request_id = int(request.args.get("id"))
    db_conn = MySQLConnection('master')
    try:
        sql_all = "select data_json from mongqi.data_menu  where id=%s"
        data_info = db_conn.get_all(sql_all, (request_id,))
        data_json = json.loads(data_info[0][0])
        data_column = data_json["dataList"]
        column_info = []
        for data_list in data_column:
            if data_list['method'] == '1':
                info = '当前时间'
                data_list['method_info'] = info
            elif data_list['method'] == '2':
                info = '自增数字'
                data_list['method_info'] = info
            elif data_list['method'] == '3':
                info = '自定义'
                data_list['method_info'] = info
            elif data_list['method'] == '4':
                info = '随机中文姓名'
                data_list['method_info'] = info
            elif data_list['method'] == '5':
                info = '根据输入值随机选择'
                data_list['method_info'] = info
            elif data_list['method'] == '6':
                info = '随机本年日期年 - 月 - 日'
                data_list['method_info'] = info
            elif data_list['method'] == '7':
                info = '随机本年度内任意时间'
                data_list['method_info'] = info
            elif data_list['method'] == '8':
                info = '根据输入值自增取 MD5'
                data_list['method_info'] = info
            data_list['method_num'] = data_list['method']
            column_info.append(data_list)
        code = 200
        data = {"code": code, "message": column_info}
        return data
    finally:
        db_conn.close()


@data_menu_page.route('/update/data_menu', methods=['POST', 'GET'])
def update_data_menu():
    time_now = datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S')
    user = session.get('user')
    data = json.loads(request.get_data())
    id = int(data["id"])
    projects_name = data["projects_name"]
    db_type = data["db_type"]
    num = int(data["num"])
    remark = data["remark"]
    update_time = time_now
    create_by = user
    update_by = user
    
    db_conn = MySQLConnection('master')
    try:
        if db_type == 'mysql':
            db_name = data["db_name"]
            tb_name = data["tb_name"]
            dataList = data["dataList"]
            data_json = {"num": num, "db_name": db_name, "tb_name": tb_name, "dataList": dataList}
            data_json = json.dumps(data_json, ensure_ascii=False)
            data_json = escape_string(data_json)
            sql_all = "update mongqi.data_menu set project_name=%s, db_type=%s, num=%s, data_json=%s, update_by=%s, update_time=%s, remark=%s where id=%s"
            result, error = db_conn.update(sql_all, (projects_name, db_type, num, data_json, update_by, update_time, remark, id))

        elif db_type == 'hbase':
            hb_tb_name = data["hb_tb_name"]
            hbase_liecu = data["hbase_liecu"]
            dataList = data["dataList"]
            data_json = {"num": num, "hb_tb_name": hb_tb_name, "hbase_liecu": hbase_liecu, "dataList": dataList}
            data_json = json.dumps(data_json, ensure_ascii=False)
            data_json = escape_string(data_json)
            sql_all = "update mongqi.data_menu set project_name=%s, db_type=%s, num=%s, data_json=%s, update_by=%s, update_time=%s, remark=%s where id=%s"
            result, error = db_conn.update(sql_all, (projects_name, db_type, num, data_json, update_by, update_time, remark, id))
        
        if result == 1:
            code = 200
            message = "修改成功"
            data = {"code": code, "message": message}
        else:
            code = 300000
            message = "修改失败: %s" % (error)
            data = {"code": code, "message": message}
        return data
    finally:
        db_conn.close()


@data_menu_page.route('/exec/data_menu', methods=['POST', 'GET'])
def exec_data_menu():
    try:
        db_conn = MySQLConnection('master')
        id = int(request.form.get("id"))
        sql_status = "update mongqi.data_menu set status=2,msg='' where id={0} ".format(id)
        db_conn.update(sql_status)
        # 获取任务信息写入执行日志表
        sql = "SELECT project_name,status, create_by,create_time, update_time,num,db_type,msg,`data_json` FROM mongqi.data_menu where id=%d" % (
            id)
        data = db_conn.get_all(sql)
        data_json = json.loads(data[0][8])
        for i in data:
            project_name = i[0]
            status = i[1]
            create_by = safe_decode(i[2])
            create_time = i[3]
            update_time = i[4]
            msg = i[7]
            num = i[5]
            db_type = i[6]
            if db_type == 'mysql':
                db_name = data_json["db_name"]
                tb_name = data_json["tb_name"]
                tb = str(db_name) + '.' + str(tb_name)
            elif db_type == 'hbase':
                hb_tb_name = data_json["hb_tb_name"]
                tb = hb_tb_name
        sql = "INSERT INTO mongqi.exec_logs(project_name, db_type, num, status, create_by, create_time, update_time, tb_name, msg) VALUES('%s', '%s', '%s', '%s', '%s', '%s', '%s', '%s', '%s');" % (
            project_name, db_type, num, status, create_by, create_time, update_time, tb, msg)
        db_conn.insert(sql)
        sql_json = "select db_type,data_json from mongqi.data_menu  where id=%d " % id
        data = db_conn.get_all(sql_json)
        db_type = data[0][0]
        data_json = json.loads(data[0][1])
        id_max_sql = "select max(id) from mongqi.exec_logs where project_name='%s'" % (project_name)
        id_max = db_conn.get_one(id_max_sql)[0]
        if db_type == 'mysql':
            num = data_json["num"]
            db_name = data_json["db_name"]
            tb_name = data_json["tb_name"]
            data_column = data_json["dataList"]  # 字段名、属性、构造方法组成的json
            args = [id, num, db_name, tb_name, data_column, id_max]
            executor.submit(lambda p: getParam(*p), args)
            code = 200
            message = "开始执行任务，若构造大数据量，请等待片刻后点击'查询'查看最新执行状态"
            data = {"code": code, "message": message}
            return data
        elif db_type == 'hbase':
            num = data_json["num"]
            hb_tb_name = data_json["hb_tb_name"]
            hbase_liecu = data_json["hbase_liecu"]
            data_column = data_json["dataList"]
            args = [id, num, hb_tb_name, hbase_liecu, data_column, id_max]
            executor.submit(lambda p: data2Hbase(*p), args)
            code = 200
            message = "开始执行任务，若构造大数据量，请等待片刻后点击'查询'查看最新执行状态"
            data = {"code": code, "message": message}
            return data
        else:
            code = 300000
            message = "数据类型异常，请检查后重新执行"
            data = {"code": code, "message": message}
            return data
    except Exception as e:
        logger.error(e)
        sql_data_menu = "update mongqi.data_menu set status=0,msg='%s' where id=%d " % (
            str(e).replace("'", '"'), id)
        sql_exec_logs = "update mongqi.exec_logs set status=0,msg='%s' where id=%d " % (
            str(e).replace("'", '"'), id_max)
        db_conn.update(sql_data_menu)
        db_conn.update(sql_exec_logs)
        data = {"code": 300000, "message": e}
        return data


@data_menu_page.route('/view/exec_detail', methods=['POST', 'GET'])
def exec_detail():
    id = int(request.args.get("id"))
    db_conn = MySQLConnection('master')
    try:
        sql = "SELECT project_name,status, create_by, update_time,num,data_json,db_type,msg FROM mongqi.data_menu where id=%s"
        data = db_conn.get_all(sql, (id,))
        data_json = json.loads(data[0][5])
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
            data_dic["create_by"] = safe_decode(i[2])
            data_dic["update_time"] = i[3]
            data_dic["msg"] = i[7]
            data_dic["num"] = i[4]
            db_type = i[6]
            if db_type == 'mysql':
                db_name = data_json["db_name"]
                tb_name = data_json["tb_name"]
                data_dic["tb"] = str(db_name) + '.' + str(tb_name)
            elif db_type == 'hbase':
                hb_tb_name = data_json["hb_tb_name"]
                data_dic["tb"] = hb_tb_name
        return render_template('detail_menu.html', data_dic=data_dic)
    finally:
        db_conn.close()

@data_menu_page.route('/get/rowKey_Method', methods=['POST', 'GET'])
def get_rowKey_Method():
    request_id = int(request.args.get("id"))
    db_conn = MySQLConnection('master')
    try:
        sql_all = "select data_json from mongqi.data_menu  where id=%s"
        data = db_conn.get_all(sql_all, (request_id,))
        data_json = json.loads(data[0][0])
        data_column = data_json["dataList"]
        rowKey_info = []
        for data in data_column[0]:
            if data['method'] == '1':
                info = '当前时间'
                data['method_info'] = info
            elif data['method'] == '2':
                info = '自增数字'
                data['method_info'] = info
            elif data['method'] == '3':
                info = '自定义'
                data['method_info'] = info
            elif data['method'] == '4':
                info = '随机中文姓名'
                data['method_info'] = info
            elif data['method'] == '5':
                info = '根据输入值随机选择'
                data['method_info'] = info
            elif data['method'] == '6':
                info = '随机本年日期年 - 月 - 日'
                data['method_info'] = info
            elif data['method'] == '7':
                info = '随机本年度内任意时间'
                data['method_info'] = info
            elif data['method'] == '8':
                info = '根据输入值自增取 MD5'
                data['method_info'] = info
            data['method_num'] = data['method']
            rowKey_info.append(data)
        code = 200
        data = {"code": code, "message": rowKey_info}
        return data
    finally:
        db_conn.close()


@data_menu_page.route('/get/rowKey_value', methods=['POST', 'GET'])
def get_rowKey_value():
    request_id = int(request.args.get("id"))
    db_conn = MySQLConnection('master')
    try:
        sql_all = "select data_json from mongqi.data_menu  where id=%s"
        data = db_conn.get_all(sql_all, (request_id,))
        data_json = json.loads(data[0][0])
        rowKey_value = data_json["dataList"][0]
        count = len(data)
        method_list = ['随机身份证号', '随机产品号', '随机日期', '自增数字', '自定义']
        return {"code": 0, "msg": "Success", "count": count, "data": rowKey_value}
    finally:
        db_conn.close()


@data_menu_page.route('/get/lie_value', methods=['POST', 'GET'])
def get_lie_value():
    request_id = int(request.args.get("id"))
    db_conn = MySQLConnection('master')
    try:
        sql_all = "select data_json from mongqi.data_menu  where id=%s"
        data = db_conn.get_all(sql_all, (request_id,))
        count = len(data)
        lie_value = json.loads(data[0][0])["dataList"][1]
        return {"code": 0, "msg": "Success", "count": count, "data": lie_value}
    finally:
        db_conn.close()

@data_menu_page.route('/get/mysql_db/', methods=['POST', 'GET'])
def mysql_db():
    db_type = request.args.get("db_type")
    if db_type == 'mysql':
        db_conn = MySQLConnection('master')
        try:
            sql_all = "SELECT distinct db_name FROM mongqi.db_info;"
            data_all = db_conn.get_all(sql_all)
            data_list = []
            for i in data_all:
                db_name = i[0]
                data_list.append(db_name)
            return {"data": data_list}
        finally:
            db_conn.close()


@data_menu_page.route('/get/mysql_tb', methods=['POST', 'GET'])
def mysql_tb():
    db_name = request.args.get("db_name")
    if db_name:
        db_conn = MySQLConnection('master')
        try:
            sql_all = "SELECT tb_name FROM mongqi.db_info where db_name=%s"
            data_all = db_conn.get_all(sql_all, (db_name,))
            data_list = []
            for i in data_all:
                db_name = i[0]
                data_list.append(db_name)
            return {"data": data_list}
        finally:
            db_conn.close()


@data_menu_page.route('/get/column_info', methods=['POST', 'GET'])
def column_info():
    page = int(request.args.get("page"))
    page_size = int(request.args.get("limit"))
    limit_start = (page - 1) * page_size
    tb_name = request.args.get("tb_name")
    db_name = request.args.get("db_name")
    db_conn = MySQLConnection('master')
    try:
        sql_all = "select cl.COLUMN_NAME,cl.remark,cl.type_name,cl.COLUMN_KEY from mongqi.column_info cl , (select tb_id from mongqi.db_info where tb_name=%s and db_name=%s) tb where cl.tb_id = tb.tb_id;"
        data_all = db_conn.get_all(sql_all, (tb_name, db_name))
        count = len(data_all)
        data_list = []
        for i in data_all:
            data_dic = {}
            data_dic["COLUMN_NAME"] = i[0]
            data_dic["remark"] = i[1]
            data_dic["type_name"] = i[2]
            data_dic["COLUMN_KEY"] = i[3]
            data_list.append(data_dic)
        return {"code": 0, "msg": "Success", "count": count, "data": data_list}
    finally:
        db_conn.close()

@data_menu_page.route('/exec/logs_details', methods=['POST', 'GET'])
def logs_details():
    page = int(request.args.get("page"))
    page_size = int(request.args.get("limit"))
    limit_start = (page - 1) * page_size
    db_conn = MySQLConnection('master')
    try:
        sql = "SELECT id, project_name, db_type, num, status, create_by, create_time, update_by, update_time, tb_name, msg FROM mongqi.exec_logs order by id desc limit %s,%s"
        data = db_conn.get_all(sql, (limit_start, page_size))
        sql_all = "SELECT id, project_name, db_type, num, status, create_by, create_time, update_by, update_time, tb_name, msg FROM mongqi.exec_logs order by id desc"
        data_all = db_conn.get_all(sql_all)
        count = len(data_all)
        data_list = []
        for i in data:
            data_dic = {}
            data_dic["id"] = i[0]
            data_dic["projects_name"] = i[1]
            data_dic["db_type"] = i[2]
            data_dic["num"] = i[3]
            data_dic["create_by"] = safe_decode(i[5])
            data_dic["create_time"] = i[6].strftime('%Y-%m-%d %H:%M:%S')
            data_dic["update_time"] = i[8].strftime('%Y-%m-%d %H:%M:%S')
            if i[4] == 1:
                data_dic["status"] = "成功"
            elif i[4] == 0:
                data_dic["status"] = "失败"
            elif i[4] == 2:
                data_dic["status"] = "执行中"
            else:
                data_dic["status"] = "未执行"
            data_dic["tb_name"] = i[9]
            data_dic["msg"] = i[10]
            data_list.append(data_dic)
        return {"code": 0, "msg": "Success", "count": count, "data": data_list}
    finally:
        db_conn.close()




@data_menu_page.route('/search/exec_logs', methods=['POST', 'GET'])
def search_exec_logs():
    page = int(request.args.get("page"))
    page_size = int(request.args.get("limit"))
    limit_start = (page - 1) * page_size
    projects_name = request.args.get("project_name")
    
    conditions = []
    params = []
    if projects_name:
        conditions.append("`project_name` LIKE %s")
        params.append(f'%{projects_name}%')
    
    where_clause = " AND ".join(conditions) if conditions else "1=1"
    
    db_conn = MySQLConnection('master')
    try:
        sql = f"SELECT id, project_name, db_type, num, status, create_by, create_time, update_by, update_time, tb_name, msg FROM mongqi.exec_logs WHERE {where_clause} ORDER BY id DESC LIMIT %s,%s"
        data = db_conn.get_all(sql, params + [limit_start, page_size])
        sql_all = f"SELECT id, project_name, db_type, num, status, create_by, create_time, update_by, update_time, tb_name, msg FROM mongqi.exec_logs WHERE {where_clause}"
        data_all = db_conn.get_all(sql_all, params)
        count = len(data_all)
        data_list = []
        for i in data:
            data_dic = {}
            data_dic["id"] = i[0]
            data_dic["projects_name"] = i[1]
            data_dic["db_type"] = i[2]
            data_dic["num"] = i[3]
            data_dic["create_by"] = safe_decode(i[5])
            data_dic["create_time"] = i[6].strftime('%Y-%m-%d %H:%M:%S')
            data_dic["update_time"] = i[8].strftime('%Y-%m-%d %H:%M:%S')
            if i[4] == 1:
                data_dic["status"] = "成功"
            elif i[4] == 0:
                data_dic["status"] = "失败"
            elif i[4] == 2:
                data_dic["status"] = "执行中"
            else:
                data_dic["status"] = "未执行"
            data_dic["tb_name"] = i[9]
            data_dic["msg"] = i[10]
            data_list.append(data_dic)
        return {"code": 0, "msg": "Success", "count": count, "data": data_list}
    finally:
        db_conn.close()

@data_menu_page.route('/exec/logs', methods=['POST', 'GET'])
def exec_logs():
    user = session.get('user')
    if not user:
        return redirect('/')
    if request.method == 'GET':
        return render_template('exec_logs.html')