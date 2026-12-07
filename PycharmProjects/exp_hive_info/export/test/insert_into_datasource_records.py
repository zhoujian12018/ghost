import random
import time
import pymysql
import string
import datetime
# 连接数据库
conn = pymysql.connect(
    host='10.1.48.77',
    port=3306,
    user='root',
    password='5P8AwuuO',
    db='riskportal',
    charset='utf8'
)
# 游标对象：用于执行查询和获取结果
cur = conn.cursor()

# 创建人id
def getcreate_user_id(n):
    snCount = 1000000001 + n
    return "%d" %(int(snCount))

#用户申请id
def getapply_id(n):
    head = "CIOT"
    macCount = 70000001 + n
    HguId = head + '-'  + str(macCount)
    return HguId

#修改人id
def getmodify_user_id(n):
    macCount = 100000001 + n
    return macCount


# 流水号
def getbiz_no(n):
    rs = 100000001 + n
    gp = str(rs)
    return gp

#接口人id
def getinterface_id(n):
    rs = 100000001 + n
    gp = 'interf' + str(rs)
    return gp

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

#是否被删除
def getis_delete():
    return random.choice([1,0])

def getParam():
    sql = 'select max(id) from riskportal.datasource_records_b;' #查询自增id
    cur.execute(sql)
    j = cur.fetchone()[0]
    global count, i
    # j = 0
    rec_num = 1
    for a in range(0,rec_num): #定义循环次数
        start = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('开始时间：',start)
        i = 1
        count = 600 #每次插入数据条数
        param = []
        while i < count:
            id_info = int(j+1)
            create_date = getcreate_date()
            create_user_id = getcreate_user_id(j)
            is_delete = getis_delete()
            modify_date = getmodify_date()
            modify_user_id = getmodify_user_id(j)
            apply_id = getapply_id(j)
            biz_no = getbiz_no(j)
            interface_id = getinterface_id(j)
            parameter = 'test'
            product_no = getproduct_no(j)
            h = (create_date,create_user_id,is_delete,modify_date,modify_user_id,apply_id,biz_no,interface_id,parameter,product_no)
            i += 1
            j += 1
            param.append(h)
        print("开始插入第%s批数据,网关条数为：%s" % (a + 1, count))
        sql_insert = "INSERT INTO datasource_records_b (create_date,create_user_id,is_delete,modify_date,modify_user_id,apply_id,biz_no,interface_id,parameter,product_no) VALUES (%s,%s,%s,%s,%s,%s,%s,%s,%s,%s) "
        cur.executemany(sql_insert, param)
        sql_update = "update datasource_records_b set is_delete=2 where id = %d"%(j)
        print("更新id为{0}的数据".format(j))
        cur.execute(sql_update)
        sql_del = "delete from datasource_records_b where id = %d" % (j)
        print("删除id为{0}的数据".format(j))
        cur.execute(sql_del)
        conn.commit()
        end = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('结束时间：', end + '\n')
        time.sleep(0.5)
    print('本轮脚本共插入数据：%s条, update数据：%s条, delete数据：%s条'%(count*rec_num,rec_num,rec_num))


if __name__=='__main__':

    getParam()



