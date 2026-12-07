import datetime
import json
import os
import time
from exec_sh import exec_sh
from split.splitFile import splitFile
from flask import Blueprint, render_template, session, redirect, request, make_response, jsonify
from _log.log import logger
from _log.r3 import R3
from _log.readLog import red_logs
from mysql_Pool import MySQLConnection
from concurrent.futures import ThreadPoolExecutor

db_conn = MySQLConnection('master')
executor = ThreadPoolExecutor()
file_list_page = Blueprint('file_list_page', __name__)  # 蓝图使用方法，参数里给定文件名，还可以给定url前缀


@file_list_page.route('/uploadFile/index', methods=['POST', 'GET'])
def uploadFile():
    user = session.get('user')
    if not user:
        return redirect('/')
    sql = "select nick_name from mongqi.sys_user where user_name='%s'" % (user)
    data = db_conn.get_all(sql)
    username = data[0][0]
    return render_template('upLoadFile.html', username=username)


@file_list_page.post('/file-upload')
def file_upload():
    file = request.files['file']
    agr_path = os.path.join(os.path.dirname(__file__), 'split')
    agr_path = agr_path.replace('\\', '/')
    project_path = os.path.join(agr_path, 'testfile')
    file_path = os.path.join(project_path, file.filename)
    file_path = file_path.replace('\\', '/')
    logger.info('文件保存路径:{0}'.format(file_path))
    file.save(file_path)  # 保存文件
    return jsonify({'code': 0, 'msg': '上传成功', 'data': {'src': file_path}, "file_name": file.filename})


@file_list_page.route('/insert/fileInfo', methods=['POST', 'GET'])
def insert_fileInfo():
    global result
    time_now = datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S')
    user = session.get('user')
    data = json.loads(request.get_data())
    file_name = data["file_name"]
    create_time = time_now
    create_by = user
    update_by = user
    sql_all = "INSERT INTO mongqi.filelist(file_name,upload_status, create_by, create_time, update_by,status) VALUES('%s',  '1','%s', '%s', '%s','3');" % (
        file_name, create_by, create_time, update_by)
    result, error = db_conn.insert(sql_all)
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


@file_list_page.route('/list/file_menu', methods=['POST', 'GET'])
def file_menu():
    page = int(request.args.get("page"))
    page_size = int(request.args.get("limit"))
    limit_start = (page - 1) * page_size
    sql = "SELECT id, file_name, file_size, upload_status, status, create_by, create_time, update_by, update_time, msg FROM mongqi.filelist order by id desc limit %s,%s " % (
        limit_start, page_size)
    data = db_conn.get_all(sql)
    sql_all = "SELECT id, file_name, file_size, upload_status, status, create_by, create_time, update_by, update_time, msg FROM mongqi.filelist order by id desc"
    data_all = db_conn.get_all(sql_all)
    count = len(data_all)
    data_list = []
    for i in data:
        data_dic = {}
        data_dic["id"] = i[0]
        data_dic["file_name"] = i[1]
        data_dic["file_size"] = i[2]
        data_dic["upload_status"] = i[3]
        data_dic["update_by"] = i[7]
        data_dic["create_time"] = i[6].strftime('%Y-%m-%d %H:%M:%S')
        if i[8] is None:
            data_dic["update_time"] = ''
        else:
            data_dic["update_time"] = i[8].strftime('%Y-%m-%d %H:%M:%S')
        if i[4] == 1:
            data_dic["status"] = "成功"
        elif i[4] == 0:
            data_dic["status"] = "失败"
        elif i[4] == 2:
            data_dic["status"] = "执行中"
        else:
            data_dic["status"] = "未执行"

        if i[3] == 1:
            data_dic["upload_status"] = "上传成功"
        elif i[3] == 0:
            data_dic["upload_status"] = "上传失败"
        elif i[3] == 2:
            data_dic["upload_status"] = "等待上传"

        data_list.append(data_dic)
    return {"code": 0, "msg": "Success", "count": count, "data": data_list}


@file_list_page.route('/update/fileInfo', methods=['POST', 'GET'])
def update_fileInfo():
    global result
    data = json.loads(request.get_data())
    file_name = data["file_name"]
    up_file = "update mongqi.filelist set upload_status='1' where file_name='%s'" % file_name
    result, error = db_conn.update(up_file)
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


@file_list_page.route('/exec/del_file', methods=['POST', 'GET'])
def exec_del_file():
    id = int(request.form.get("id"))
    sql = "delete from mongqi.filelist where id=%d" % (id)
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


@file_list_page.route('/search/file_menu', methods=['POST', 'GET'])
def search_file_menu():
    global sql_all, sql
    page = int(request.args.get("page"))
    page_size = int(request.args.get("limit"))
    limit_start = (page - 1) * page_size
    file_name = request.args.get("file_name")
    status = request.args.get("status")
    if file_name != "":
        param_file_name = "`file_name` like" + '"' + '%' + '%s' % (file_name) + '%' + '"'
    else:
        param_file_name = ""

    if status != "":
        param_status = 'status like' + '"' + '%' + '%s' % (status) + '%' + '"'
    else:
        param_status = ""

    sql_list = [param_file_name, param_status]
    sql_real = []
    for sql_data in sql_list:
        if sql_data != "":
            sql_real.append(sql_data)

    if len(sql_real) == 0:
        sql = "SELECT id, file_name, file_size, upload_status, status, create_by, create_time, update_by, update_time FROM mongqi.filelist order by id desc limit %s,%s " % (
            limit_start, page_size)
        sql_all = "SELECT id, file_name, file_size, upload_status, status, create_by, create_time, update_by, update_time FROM mongqi.filelist"
    elif len(sql_real) == 1:
        sql = "SELECT id, file_name, file_size, upload_status, status, create_by, create_time, update_by, update_time FROM mongqi.filelist   where %s order by id desc limit %s,%s " % (
            sql_real[0], limit_start, page_size)
        sql_all = "SELECT id, file_name, file_size, upload_status, status, create_by, create_time, update_by, update_time FROM mongqi.filelist  where %s" % (
            sql_real[0])
    elif len(sql_real) == 2:
        sql = "SELECT id, file_name, file_size, upload_status, status, create_by, create_time, update_by, update_time FROM mongqi.filelist  where %s and %s order by id desc limit %s,%s " % (
            sql_real[0], sql_real[1], limit_start, page_size)
        sql_all = "SELECT id, file_name, file_size, upload_status, status, create_by, create_time, update_by, update_time FROM mongqi.filelist   where %s and %s " % (
            sql_real[0], sql_real[1])
    data = db_conn.get_all(sql)
    data_all = db_conn.get_all(sql_all)
    count = len(data_all)
    data_list = []
    for i in data:
        data_dic = {}
        data_dic["id"] = i[0]
        data_dic["file_name"] = i[1]
        data_dic["file_size"] = i[2]
        if i[4] == 1:
            data_dic["status"] = "成功"
        elif i[4] == 0:
            data_dic["status"] = "失败"
        elif i[4] == 2:
            data_dic["status"] = "执行中"
        else:
            data_dic["status"] = "未执行"

        if i[3] == 1:
            data_dic["upload_status"] = "上传成功"
        elif i[3] == 0:
            data_dic["upload_status"] = "上传失败"
        elif i[3] == 2:
            data_dic["upload_status"] = "等待上传"
        data_dic["create_by"] = i[5]
        data_dic["create_time"] = i[6].strftime('%Y-%m-%d %H:%M:%S')
        data_dic["update_by"] = i[7]
        if i[8] is None:
            data_dic["update_time"] = ''
        else:
            data_dic["update_time"] = i[8].strftime('%Y-%m-%d %H:%M:%S')
        data_list.append(data_dic)

    return {"code": 0, "msg": "Success", "count": count, "data": data_list}


@file_list_page.route('/exec/file_list', methods=['POST', 'GET'])
def exec_file_list():
    # 连接数据库
    global id

    try:

        id = int(request.form.get("id"))
        sql_status = "update mongqi.filelist set status=2,msg='' where id={0} ".format(id)
        db_conn.update(sql_status)
        sql_file = "select file_name from mongqi.filelist  where id=%d " % id
        data = db_conn.get_all(sql_file)
        file_name = data[0][0]
        if file_name != '' or file_name is not None:
            logger.info("============================================")
            start_info = "[开始执行文件拆分任务]"
            logger.info(start_info)
            flag, tb_num = splitFile(file_name)
            # args = [file_name]
            # executor.submit(lambda p: splitFile(*p), args)
            # logger.info(table_list)
            end_info = "[拆分任务执行结束]"
            logger.info(end_info)
            logger.info("============================================")
            if flag == 1:
                args = [id, file_name, tb_num]
                executor.submit(lambda p: exec_sh(*p), args)
                code = 200
                message = "开始执行任务，若执行内容较多，请等待片刻后点击'查询'查看最新执行状态"
                data = {"code": code, "message": message}
                return data
            else:

                code = 300000
                message = "文件拆分失败，本地临时文件或被删除，请重新上传后执行"
                logger.error(message)
                data = {"code": code, "message": message}
                sql = "update mongqi.filelist set status=0,msg='%s' where id=%d " % (
                    message, id)
                db_conn.update(sql)
                return data
        else:
            code = 300000
            message = "文件名不能为空，请检查后重新执行"
            logger.error(message)
            data = {"code": code, "message": message}
            return data
    except Exception as e:
        logger.error(e)
        sql = "update mongqi.filelist set status=0,msg='%s' where id=%d " % (
            str(e).replace("'", '"'), id)
        db_conn.update(sql)
        data = {"code": 300000, "message": e}
        return data


line_number = [0]  # 存放当前日志行数


@file_list_page.route('/loginfo', methods=['GET', 'POST'])
def loginfo():
    id = int(request.args.get("id"))
    sql_file = "select file_name from mongqi.filelist  where id=%d " % id
    data = db_conn.get_all(sql_file)
    file_name = data[0][0]
    return render_template('loginfo.html', file_name=file_name)


@file_list_page.route("/message")
def get_message():
    file_name = request.args.get("file_name")
    R3.clear()
    log_data = red_logs(file_name)
    if type(log_data) is str:
        log_i = log_data
        if '被执行文件名称' in log_i or '执行结束' in log_i:
            R3.debug(log_i)
        elif 'FAILED' in log_i or 'ERROR' in log_i:
            R3.error(log_i)
        else:
            R3.info(log_i)
    else:
        for i in range(len(log_data)):
            try:                
                log_i = log_data[i].decode('utf-8')
            except UnicodeDecodeError:
                log_i = log_data[i].decode('gbk',errors='ignore')
            if '被执行文件名称' in log_i or '执行结束' in log_i:
                R3.debug(log_i)
            elif 'FAILED' in log_i or 'ERROR' in log_i:
                R3.error(log_i)
            else:
                R3.info(log_i)
    # if len(log_data) - line_number[0] > 0:
    #     log_difference = len(log_data) - line_number[0]  # 计算获取到少行新日志
    #     # 遍历获取到的新日志存放到log_list中
    #     for i in range(log_difference):
    #         log_i = log_data[-(i + 1)].decode('utf-8')
    #         R3.info(log_i)
    # line_number.pop()  # 删除上一次获取行数
    # line_number.append(len(log_data))  # 添加此次获取行数
    data = R3.get(len(log_data))
    line_number.pop()  # 删除上一次获取行数
    line_number.append(len(log_data))  # 添加此次获取行数
    return {"code": 200, "data": data, "msg": "ok"}


# 定义接口把处理日志并返回到前端
@file_list_page.route('/get_latest_message', methods=['GET', 'POST'])
def get_latest_message():
    time.sleep(0.1)
    data = []
    R3.clear()
    count = request.args.get("count", 500)
    file_name = request.args.get("file_name")
    log_data = red_logs(file_name)  # 获取日志
    if len(log_data) - line_number[0] > 0:
        log_difference = len(log_data) - line_number[0]  # 计算获取到少行新日志
        # 遍历获取到的新日志存放到log_list中
        for i in range(log_difference):
            if type(log_data[-log_difference + i]) is str:
                log_i = log_data[-log_difference + i]
            else:
                log_i = log_data[-log_difference + i].decode('utf-8')
            if '被执行文件名称' in log_i or '执行结束' in log_i:
                R3.debug(log_i)
            elif 'FAILED' in log_i or 'ERROR' in log_i:
                R3.error(log_i)
            else:
                R3.info(log_i)
        data = R3.get(count)
        red_line = line_number[0] + count
        line_number.pop()  # 删除上一次获取行数
        line_number.append(red_line)  # 添加此次获取行数
    return {"code": 200, "data": data, "msg": "ok"}


@file_list_page.errorhandler(500)
def page_not_found(error):
    return render_template('page_not_found.html'), 500
