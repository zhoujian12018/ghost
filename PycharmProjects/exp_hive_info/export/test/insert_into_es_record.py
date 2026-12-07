import random
import time
import pymysql
import string
import datetime,json
# 连接数据库
conn = pymysql.connect(
    host='10.1.48.78',
    port=3306,
    user='root',
    password='Fmyh@2021',
    db='risk_spartan',
    charset='utf8'
)
# 游标对象：用于执行查询和获取结果
cur = conn.cursor()

# 创建人id
def getcreate_user_id(n):
    snCount = 1000000001 + n
    return "%d" %(int(snCount))

#用户申请id
def getcontent(n):
    head = "CIOT"
    macCount = 70000001 + n
    HguId = {'CIOT':head + '-'  + str(macCount)}
    HguId = json.dumps(HguId)
    return HguId

#修改人id
def getmodify_user_id(n):
    macCount = 100000001 + n
    return macCount

# 创建时间
def getcreate_date():
    time_now = datetime.datetime.now()
    time_info = (time_now + datetime.timedelta(days=0)).strftime('%Y-%m-%d %H:%M:%S')
    return time_info


# 修改时间
def getmodify_date():
    time_now = datetime.datetime.now()
    time_info = time_now.strftime('%Y-%m-%d %H:%M:%S')
    return time_info


def getParam():
    global count
    sql = 'select max(id) from risk_spartan.es_record;' #查询自增id
    cur.execute(sql)
    j = cur.fetchone()[0]
    # j = 0
    rec_num = 1
    for a in range(0,rec_num): #定义循环次数
        start = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('开始时间：',start)
        i = 0
        count = 600 #每次插入数据条数
        param = []
        while i < count:
            id_info = int(j+1)
            create_date = getcreate_date()
            create_userid = getcreate_user_id(j)
            content = getcontent(j)
            modify_date = getmodify_date()
            modify_userid = getmodify_user_id(j)
            h = (content,create_userid,create_date,modify_userid,modify_date)
            i += 1
            j += 1
            param.append(h)
        print("开始插入第%s批数据,网关条数为：%s" % (a + 1, count))
        sql = "INSERT INTO es_record (content,create_userid,create_date,modify_userid,modify_date) VALUES (%s,%s,%s,%s,%s) "
        cur.executemany(sql, param)
        sql_update = "update es_record set create_userid=2 where id = %d" % (j)
        print("更新id为{0}的数据".format(j))
        cur.execute(sql_update)
        sql_del = "delete from es_record where id = %d" % (j)
        print("删除id为{0}的数据".format(j))
        cur.execute(sql_del)
        conn.commit()
        end = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('结束时间：', end + '\n')
        time.sleep(1)
    print('本轮脚本共插入数据：%s条, update数据：%s条, delete数据：%s条'%(count*rec_num,rec_num,rec_num))


if __name__=='__main__':

    getParam()


