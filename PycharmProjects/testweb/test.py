from flask import Flask,render_template,request
from mock_refresh import postrequests
import pymysql,time

refresh = postrequests()
# 连接数据库
conn = pymysql.connect(
    host='10.1.48.203',
    port=3306,
    user='root',
    password='Jtv4NE1l',
    db='datagateway',
    charset='utf8'
)
# 游标对象：用于执行查询和获取结果
cur = conn.cursor()

app = Flask(__name__)
conn1 = pymysql.connect(
    host='10.1.48.203',
    port=3306,
    user='root',
    password='Jtv4NE1l',
    db='datarunner',
    charset='utf8'
)
# 游标对象：用于执行查询和获取结果
cur1 = conn1.cursor()

print(conn)
