from io import BytesIO

from flask import Blueprint, render_template, session, redirect, request,Response
import base64

from generate_code import generate_code
from mysql_Pool import MySQLConnection
from concurrent.futures import ThreadPoolExecutor
from mock_refresh import postrequests
refresh = postrequests()

db_conn = MySQLConnection('master')
executor = ThreadPoolExecutor()
login_page=Blueprint('login_page',__name__)    #蓝图使用方法，参数里给定文件名，还可以给定url前缀
@login_page.route('/', methods=['POST', 'GET'])
def index():
    if request.method == 'GET':
        return render_template('login.html')

@login_page.route("/logout", methods=["GET"])
def logout():
    session.clear()
    return redirect('/')

@login_page.route('/code/')
def show_code():
    code, img = generate_code()
    output = BytesIO()
    img.save(output, format='JPEG')
    response = Response(output.getvalue())
    response.headers['Content-Type'] = 'image/jpeg'
    response.headers['Cache-Control'] = 'no-store'
    response.headers['Pragma'] = 'no-cache'
    session['code'] = code
    return response


@login_page.route('/login/check', methods=['POST', 'GET'])
def login():
    code = request.form.get('code', '').strip()
    username = str(request.form.get("Userame"))
    passwd = base64.b64encode(str(request.form.get("Password")).encode('utf-8')).decode()
    sql = "select user_name,password from mongqi.sys_user where user_name='%s' and password='%s'" % (username, passwd)
    result = db_conn.get_one(sql)
    if result:
        if 'code' in session:  #and code.lower() == session['code'].lower():
            session['user'] = username
            code = 200
            message = "登录成功"
            data = {"code": code, "message": message}
            return data
        else:
            code = 300000
            message = "验证码错误"
            data = {"code": code, "message": message}
            return data
    else:
        code = 300000
        message = "用户名或密码不正确"
        data = {"code": code, "message": message}
        return data