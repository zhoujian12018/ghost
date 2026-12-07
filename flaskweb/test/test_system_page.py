from flask import Blueprint, render_template, session, redirect, request, make_response,jsonify
from _log.log import logger
from _log.r3 import R3
from _log.readLog import red_logs
from utils.mysql_Pool import MySQLConnection
from concurrent.futures import ThreadPoolExecutor
from utils.safeTools import safe_decode

db_conn = MySQLConnection('master')
executor = ThreadPoolExecutor()
test_system_page=Blueprint('test_system_page',__name__)    #蓝图使用方法，参数里给定文件名，还可以给定url前缀


def check_env(type):
    if type == 'SIT':
        system_type = '0'
    elif type == 'UAT':
        system_type = '1'
    elif type == 'PRE':
        system_type = '2'
    elif type == '其它':
        system_type = '3'
    else:
        system_type = ''
    return system_type

def check_type(type):
    if type == '0':
        system_type = 'SIT'
    elif type == '1':
        system_type = 'UAT'
    elif type == '2':
        system_type = 'PRE'
    else:
        system_type = '其它'
    return system_type

@test_system_page.route('/edit/info', methods=['POST', 'GET'])
def edit_info():
    system_id = int(request.args.get("system_id"))
    sql = "select system_type,system_name,url,ip,account,password,remark,system_id from mongqi.test_system where system_id=%d" % (
        system_id)
    data = db_conn.get_all(sql)
    data_list = ['SIT', 'UAT', 'PRE', '其它']
    data_dic = {}
    for i in data:
        data_dic["system_type"] = check_type(i[0])
        data_dic["system_name"] =  safe_decode(i[1])
        data_dic["url"] = safe_decode(i[2])
        data_dic["ip"] = safe_decode(i[3])
        data_dic["account"] = safe_decode(i[4])
        data_dic["password"] = safe_decode(i[5])
        data_dic["remark"] = safe_decode(i[6])
        data_dic["system_id"] = i[7]
    return render_template('editpage.html', data_dic=data_dic, data_list=data_list)

@test_system_page.route('/add/info', methods=['POST', 'GET'])
def add_info():
    return render_template('addinfo.html')

@test_system_page.route('/update/info', methods=['POST', 'GET'])
def update_info():
    system_id = int(request.form.get("system_id"))
    system_type = check_env(request.form.get("system_type"))
    system_name = request.form.get("system_name")
    url = request.form.get("url").replace("'", "\"")
    ip = request.form.get("ip")
    account = request.form.get("account")
    password = request.form.get("password")
    remark = request.form.get("remark").replace("'", "\"")
    sql = "update mongqi.test_system set system_type='%s',system_name='%s',url='%s',ip='%s',account='%s',password='%s',remark='%s' where system_id=%d; " % \
          (system_type, system_name, url, ip, account, password, remark, system_id)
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


@test_system_page.route('/insert/info', methods=['POST', 'GET'])
def insert_info():
    system_type = check_env(request.form.get("system_type"))
    system_name = request.form.get("system_name")
    url = request.form.get("url").replace("'", "''")
    ip = request.form.get("ip")
    account = request.form.get("account")
    password = request.form.get("password")
    remark = request.form.get("remark").replace("'", "\"")
    sql = "INSERT INTO mongqi.test_system (dept_id, system_type, system_name, url, ip, account, password, create_by, create_time, update_by, update_time, remark) VALUES(103, '%s', '%s',  '%s', '%s', '%s', '%s', 'zhoujian', '2022-06-22 10:17:50', '', '2022-06-22 10:17:50', '%s');" % (
        system_type, system_name, url, ip, account, password, remark)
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


@test_system_page.route('/home/test_info', methods=['POST', 'GET'])
def test_info():
    page = int(request.args.get("page"))
    page_size = int(request.args.get("limit"))
    limit_start = (page - 1) * page_size
    sql = "select system_id,system_type,system_name,url,ip,account,password,remark from mongqi.test_system order by system_id desc limit %s,%s " % (
        limit_start, page_size)
    data = db_conn.get_all(sql)
    sql_all = "select system_id,system_type,system_name,url,ip,account,password,remark from mongqi.test_system"
    data_all = db_conn.get_all(sql_all)
    count = len(data_all)
    data_list = []
    for i in data:
        data_dic = {}
        data_dic["system_id"] = i[0]
        data_dic["system_type"] = check_type(i[1])
        data_dic["system_name"] =  safe_decode(i[2])
        data_dic["url"] = safe_decode(i[3])
        data_dic["ip"] = safe_decode(i[4])
        data_dic["account"] = safe_decode(i[5])
        data_dic["password"] = safe_decode(i[6])
        data_dic["remark"] = safe_decode(i[7])
        data_list.append(data_dic)
    return {"code": 0, "msg": "Success", "count": count, "data": data_list}


@test_system_page.route('/search/info', methods=['POST', 'GET'])
def search_info():
    global param_system_name, param_system_type, param_system_ip, sql_all, sql
    page = int(request.args.get("page"))
    page_size = int(request.args.get("limit"))
    limit_start = (page - 1) * page_size
    system_type = check_env(request.args.get("system_type"))
    system_name = request.args.get("system_name")
    system_ip = request.args.get("ip")
    if system_type != "":
        param_system_type = "system_type ='%s'" % (system_type)
    else:
        param_system_type = ""

    if system_name != "":
        param_system_name = 'system_name like' + '"' + '%' + '%s' % (system_name) + '%' + '"'
    else:
        param_system_name = ""

    if system_ip != "":
        param_system_ip = 'ip like ' + '"' + '%' + '%s' % (system_ip) + '%' + '"'
    else:
        param_system_ip = ""
    sql_list = [param_system_type, param_system_name, param_system_ip]
    sql_real = []
    for sql_data in sql_list:
        if sql_data != "":
            sql_real.append(sql_data)

    if len(sql_real) == 0:
        sql = "select system_id,system_type,system_name,url,ip,account,password,remark from mongqi.test_system order by system_id desc limit %s,%s " % (
            limit_start, page_size)
        sql_all = "select system_id,system_type,system_name,url,ip,account,password,remark from mongqi.test_system "
    elif len(sql_real) == 1:
        sql = "select system_id,system_type,system_name,url,ip,account,password,remark from mongqi.test_system where %s order by system_id desc limit %s,%s " % (
            sql_real[0], limit_start, page_size)
        sql_all = "select system_id,system_type,system_name,url,ip,account,password,remark from mongqi.test_system where %s" % (
            sql_real[0])
    elif len(sql_real) == 2:
        sql = "select system_id,system_type,system_name,url,ip,account,password,remark from mongqi.test_system where %s and %s order by system_id desc limit %s,%s " % (
            sql_real[0], sql_real[1], limit_start, page_size)
        sql_all = "select system_id,system_type,system_name,url,ip,account,password,remark from mongqi.test_system where %s and %s " % (
            sql_real[0], sql_real[1])
    elif len(sql_real) == 3:
        sql = "select system_id,system_type,system_name,url,ip,account,password,remark from mongqi.test_system where %s and %s and %s order by system_id desc limit %s,%s " % (
            sql_real[0], sql_real[1], sql_real[2], limit_start, page_size)
        sql_all = "select system_id,system_type,system_name,url,ip,account,password,remark from mongqi.test_system where %s and %s and %s " % (
            sql_real[0], sql_real[1], sql_real[2])
    data = db_conn.get_all(sql)
    data_all = db_conn.get_all(sql_all)
    count = len(data_all)
    data_list = []
    for i in data:
        data_dic = {}
        data_dic["system_id"] = i[0]
        data_dic["system_type"] = check_type(i[1])
        data_dic["system_name"] =  safe_decode(i[2])
        data_dic["url"] = safe_decode(i[3])
        data_dic["ip"] = safe_decode(i[4])
        data_dic["account"] = safe_decode(i[5])
        data_dic["password"] = safe_decode(i[6])
        data_dic["remark"] = safe_decode(i[7])
        data_list.append(data_dic)
    logger.info({"code": 0, "msg": "Success", "count": count, "data": data_list})
    return {"code": 0, "msg": "Success", "count": count, "data": data_list}


@test_system_page.route('/del/info', methods=['POST', 'GET'])
def del_info():
    system_id = request.form.get("system_id")
    sql = "delete from mongqi.test_system where system_id='%s'" % (system_id)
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
