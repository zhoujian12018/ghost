import random
import time
import pymysql
import string
import datetime
from export.test.person_name import create_name
# 连接数据库
conn = pymysql.connect(
    host='10.1.48.203',
    port=3306,
    user='root',
    password='Jtv4NE1l',
    db='fm_partner',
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
    macCount = 90073801 + n
    HguId = head + '-'  + str(macCount)
    return HguId

#修改人id
def getmodify_user_id(n):
    macCount = 100000001 + n
    return macCount


# 流水号
def getbiz_no(n):
    rs = 300000001 + n
    gp = str(rs)
    return gp

#接口人id
def getinterface_id(n):
    rs = 100070015 + n
    gp =  str(rs)
    return gp

# 产品编号
def getelno(n):
    num_start = ['134', '135', '136', '137', '138', '139', '150', '151', '152', '158', '159', '157', '182', '187',
              '188', '147', '130', '131', '132', '155', '156', '185', '186', '133', '153', '180', '189', '170',
                  '171', '173', '177', '175', '178', '176', '198', '148', '166', '146', '199']
    phone_start = random.choice(num_start)
    phone_end = ''.join(random.sample(string.digits, 8))
    phoneNumber = phone_start + phone_end
    return str(phoneNumber)


def getelno_auto(n):
    tel = str(15810886003 + n)
    return str(tel)

# 创建时间
def getmodify_date():
    time_now = datetime.datetime.now()
    j = random.randint(1,500)
    time_info = (time_now + datetime.timedelta(days=-j)).strftime('%Y-%m-%d %H:%M:%S')
    return time_info


#是否被删除
def getis_delete():
    return random.choice([1,0])

def getParam():
    # sql = 'select max(id) from riskportal.datasource_records_b;' #查询自增id
    # cur.execute(sql)
    # j = cur.fetchone()[0]
    global count, i, scrm_friend_cancel
    j = 1
    rec_num = 100
    for a in range(0,rec_num): #定义循环次数
        start = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('开始时间：',start)
        i = 0
        count = 1000 #每次插入数据条数
        param_wx_crop_customer = []
        param_wx_crop_customer_follow_user = []
        param_scrm_friend_cancel = []
        param_wx_customer_add_event = []
        user_id = random.choice(["FuMinYinHangXiaoDan","FuXiaoPan","FuMinYinHang"])
        while i < count:
            id_customer = getbiz_no(j)
            app_id = id_customer
            external_user_id = id_customer
            name = create_name()
            union_id = id_customer
            # mobile = getelno(j)
            mobile = getelno_auto(j)
            wx_crop_customer = (id_customer,app_id,external_user_id,name,union_id,user_id, mobile)
            wx_crop_customer_follow_user = (id_customer,app_id,user_id,id_customer,mobile)
            wx_customer_add_event = (id_customer,id_customer,user_id)
            param_wx_crop_customer.append(wx_crop_customer)
            param_wx_crop_customer_follow_user.append(wx_crop_customer_follow_user)
            scrm_friend_cancel = (id_customer,app_id,id_customer,user_id)
            param_scrm_friend_cancel.append(scrm_friend_cancel)
            param_wx_customer_add_event.append(wx_customer_add_event)
            i += 1
            j += 1
        print("开始插入第%s批数据,网关条数为：%s" % (a + 1, count))
        sql_wx_crop_customer = "INSERT INTO entwechat_scrm.wx_crop_customer (id, app_id, create_time, update_time, is_deleted, external_user_id, `name`, avatar, `type`, gender, union_id, `position`, corp_name, corp_full_name, crop_app_id, update_no, create_at, user_id, mobile) VALUES(%s, %s, '2025-04-27 10:20:27', '2025-04-27 10:20:27', 0, %s, %s, '1', 1, 1, %s, '1', '乐缛鸪', '1', '1', '1', 1745720214, %s, %s);"
        sql_wx_crop_customer_follow_user = "INSERT INTO entwechat_scrm.wx_crop_customer_follow_user(id, app_id, create_time, update_time, is_deleted, user_id,customer_id, remark, description, corp_name, create_at, add_way,mobiles, last_follow_time, status) VALUES(%s, %s, '2025-04-27 10:24:37', '2025-04-27 10:24:37', 0, %s, %s, '1','1', '1', 1745720214, 1,%s, '2025-04-27 10:24:37', 'normal');"
        sql_wx_customer_add_event = "INSERT INTO entwechat_scrm.wx_customer_add_event (id, customer_id, user_id, crop_id, create_time, `day`, direction, app_id) VALUES(%s, %s, %s, '1', '2024-05-23 10:30:00', '1', '1', '1');"
        # 删除表数据
        if j <= 60000:
            sql_scrm_friend_cancel = "INSERT INTO entwechat_scrm.scrm_friend_cancel(id, app_id, create_time, update_time, is_deleted, customer_id, user_id, delete_time, direction) VALUES(%s, %s, '2024-04-12 09:41:29', NULL, 0,%s, %s, 1745720214, 'customer-delete-user');"
            cur.executemany(sql_scrm_friend_cancel, param_scrm_friend_cancel)
        cur.executemany(sql_wx_crop_customer, param_wx_crop_customer)
        cur.executemany(sql_wx_crop_customer_follow_user, param_wx_crop_customer_follow_user)
        cur.executemany(sql_wx_customer_add_event, param_wx_customer_add_event)
        conn.commit()
        end = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('结束时间：', end + '\n')
    print('本轮脚本共插入数据：%s条, update数据：%s条, delete数据：%s条'%(count*rec_num,rec_num,rec_num))


if __name__=='__main__':

    getParam()



