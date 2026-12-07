import time
from datetime import datetime

from flask import Blueprint, render_template, session, redirect, request
from utils.mysql_Pool import MySQLConnection
from concurrent.futures import ThreadPoolExecutor
from mock.mock_refresh import postrequests
refresh = postrequests()
executor = ThreadPoolExecutor()
tools_page = Blueprint('tools_page', __name__)  # 蓝图使用方法，参数里给定文件名，还可以给定url前缀


@tools_page.route('/devtools/index', methods=['POST', 'GET'])
def devtools_home():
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
    return render_template('tools_page.html', username=username)


@tools_page.route('/timestamp_to_date', methods=['POST', 'GET'])
def timestamp_to_date():

    try:
        timestamp = request.form.get("timestamp")
        date = datetime.fromtimestamp(int(timestamp[:10]))
        date_format = date.strftime('%Y-%m-%d %H:%M:%S')  # 转换为标准格式
        code = 200
        data = {"code": code, 'date_format': date_format}
        return data
    except Exception as e:
        code = 300000
        data = {"code": code, 'message': e}
        return data


@tools_page.route('/datetime_to_timestamp', methods=['POST', 'GET'])
def datetime_to_timestamp():

    try:
        datetime_str = request.form.get("datetime_sec")
        dt_object = datetime.strptime(datetime_str, '%Y-%m-%d %H:%M:%S')
        # 转换为时间戳
        timestamp_format = int(time.mktime(dt_object.timetuple()))
        code = 200
        data = {"code": code, 'timestamp_format': timestamp_format}
        return data
    except Exception as e:
        code = 300000
        data = {"code": code, 'message': e}
        return data
