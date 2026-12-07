# coding=utf-8
from __future__ import unicode_literals
from utils.safeTools import safe_decode
import time
from datetime import datetime
from flask import Flask, render_template, session, redirect, jsonify

from app.tools_page import tools_page
from data.data_menu_page import data_menu_page
from scene.scene_menu_page import scene_menu_page
from file.filelist_page import file_list_page
from test.test_system_page import test_system_page
from mock.mock_page import mock_page
from task.task_page import task_page
from app.login_page import login_page
from concurrent.futures import ThreadPoolExecutor
from utils.mysql_Pool import MySQLConnection

executor = ThreadPoolExecutor()

app = Flask(__name__)
app.secret_key = 'so-secret'

@app.route('/home/index', methods=['POST', 'GET'])
def home():
    user = session.get('user')
    if not user:
        return redirect('/')
    else:
        db_conn = MySQLConnection('master')
        try:
            sql = "select nick_name from mongqi.sys_user where user_name=%s"
            data = db_conn.get_all(sql, (user,))
            username = data[0][0]
        finally:
            db_conn.close()
    return render_template('index.html', username=username)


@app.route('/get/tester_name', methods=['POST', 'GET'])
def get_tester_name():
    db_conn = MySQLConnection('master')
    try:
        tester_name_sql = "select nick_name from mongqi.sys_user su where dept_id =1 order by user_id"
        tester_name_list = []
        tester_name = db_conn.get_all(tester_name_sql)
        for tester in tester_name:
            tester_name_list.append({'name': safe_decode(tester[0]), 'value': safe_decode(tester[0])})
        data = {'tester_name_list': tester_name_list}
        return data
    finally:
        db_conn.close()




@app.route('/datetime_to_timestamp/<datetime_str>', methods=['POST','GET'])
def datetime_to_timestamp(datetime_str):
    # 假设传入的日期时间字符串符合一定的格式
    # 解析日期时间
    dt_object = datetime.strptime(datetime_str, '%Y-%m-%d %H:%M:%S')
    # 转换为时间戳
    timestamp = int(time.mktime(dt_object.timetuple()))
    return f'The timestamp for {datetime_str} is {timestamp}.'

# if __name__ == '__main__':
#     app.run(debug=True)

urls = [data_menu_page, scene_menu_page, file_list_page, test_system_page, mock_page, task_page, login_page,tools_page]  # 将各路由构建数组
for url in urls:
    app.register_blueprint(url)  # 将路由均实现蓝图注册到主app应用上


if __name__ == '__main__':
    app.run(host='localhost', port=5051)

