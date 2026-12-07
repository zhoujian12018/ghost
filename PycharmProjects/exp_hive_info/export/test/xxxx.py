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
    rs = 30000088 + n
    gp = str(rs)
    return gp

#接口人id
def getinterface_id(n):
    rs = 400000289 + n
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
    rec_num = 1
    for a in range(0,rec_num): #定义循环次数
        start = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('开始时间：',start)
        i = 0
        count = 5000 #每次插入数据条数
        param_wx_customer_add_event = []
        while i < count:
            job_id = getbiz_no(j)
            record_id = getinterface_id(j)
            wx_customer_add_event = (job_id,record_id)
            param_wx_customer_add_event.append(wx_customer_add_event)
            i += 1
            j += 1
        print("开始插入第%s批数据,网关条数为：%s" % (a + 1, count))
        sql_wx_crop_customer = "INSERT INTO pluton_baldr.mt_reach_job (job_id, batch_id, plan_id, mt_cust_id, job_type, conditional_exp, reach_channel, reach_status, scene_no, scene_name, product_name, product_no, record_id, real_time_type, retry_flag, retry_count, retry_time, reach_code, ext_info, pre_job_id, create_user_id, modify_user_id, create_date, modify_date, old_record_id, group_num, group_name)VALUES(%s, '200000127', '200000127', '6296be7b56a8121c69a619fcd1674f45', 2, '2', 8, 'S', '01', '场景01', '优享贷', '8010110157', %s, 1, 0, NULL, NULL, '', '', '', NULL, NULL, '2025-06-03 11:15:05', '2025-06-04 15:43:19', '1', '900000029', 'name44');"
        cur.executemany(sql_wx_crop_customer, param_wx_customer_add_event)
        conn.commit()
        end = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('结束时间：', end + '\n')
    print('本轮脚本共插入数据：%s条, update数据：%s条, delete数据：%s条'%(count*rec_num,rec_num,rec_num))


if __name__=='__main__':

    getParam()
