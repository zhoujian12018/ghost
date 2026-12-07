import random
import time
import pymysql
import string
import datetime
from export.multi_Thread_interface import postrequests

# 连接数据库
conn = pymysql.connect(
    host='10.1.48.203',
    port=3306,
    user='root',
    password='Jtv4NE1l',
    db='fd_var',
    charset='utf8'
)
# 游标对象：用于执行查询和获取结果
cur = conn.cursor()


# 产品编号
def getproduct_no(n):
    num_start = ['134', '135', '136', '137', '138', '139', '150', '151', '152', '158', '159', '157', '182', '187',
                 '188', '147', '130', '131', '132', '155', '156', '185', '186', '133', '153', '180', '189', '170',
                 '171', '173', '177', '175', '178', '176', '198', '148', '166', '146', '199']
    phone_start = random.choice(num_start)
    phone_end = ''.join(random.sample(string.digits, 8))
    phoneNumber = phone_start + phone_end
    return str(phoneNumber)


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


# 是否被删除
def getis_delete():
    return random.choice([1, 0])


def getParam():
    # sql = 'select max(id) from fd_var.t_user_list;' #查询自增id
    # cur.execute(sql)
    # j = cur.fetchone()[0]
    global count, i
    j = 1
    rec_num = 20
    for a in range(0, rec_num):  # 定义循环次数
        start = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('开始时间：', start)
        i = 0
        count = 5000  # 每次插入数据条数
        print("开始插入第%s批数据,条数为：%s" % (a + 1, count))
        while i < count:
            apply_id = "qq" + "%06d" % j
            print(apply_id)
            id_number_sha256 = 'f8f7e49309958e8056b69c9b228904f1408e91ead0312943f8b717929898cf' + str(80 + j)
            i += 1
            j += 1
            sql_insert = "INSERT INTO fd_var.t_user_list(apply_id, apply_no, id_number_md5, mobile_md5, product_no, id_number_sha256)VALUES('%s', 'ant', 'cd094a02b671bd5cf5ae645ff368efde', 'c9f6e0765b8836d00310ac344c404681', 'fyd', '%s');" % (
            apply_id, id_number_sha256)
            cur.execute(sql_insert)
        conn.commit()
        end = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('结束时间：', end + '\n')
    print('本轮脚本共插入数据：%s条, update数据：%s条, delete数据：%s条' % (count * rec_num, rec_num, rec_num))


if __name__ == '__main__':

    getParam()


