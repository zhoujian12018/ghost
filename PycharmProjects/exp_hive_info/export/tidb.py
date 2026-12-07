import random
import time
import pymysql
import string
import datetime
import hashlib
from export.test.person_name import create_name
# 连接数据库
conn = pymysql.connect(
    host='10.168.252.200',
    port=5000,
    user='bigdata',
    password='bigdata',
    db='app_message_bigdata',
    charset='utf8'
)
# 游标对象：用于执行查询和获取结果
cur = conn.cursor()

# 创建人id
def georder_id(n):
    snCount = 56000001 + n
    return "%s" %(str(snCount))

#进件流水号
def getmerchant_no(n):
    head = "CIOT"
    macCount =560001 + n
    HguId = head + '-'  + str(macCount)
    return HguId

#修改人id
def getmerchant_order_no(n):
    macCount = str(5600001 + n)
    return macCount

#场景编号
def getchannel_order_code(n):
    rs = 56001 + n
    gp = 'scene' + str(rs)
    return gp

def getuser_id(n):
    macCount = 12600001 + n
    return str(macCount)

# 批次号
def getcustomer_id(n):
    rs = 60000000 + n
    gp = str(rs)
    return gp

#风控系统内部生成的唯一编号
def getpartner_id(n):
    rs = 30000000001 + n
    gp = str(rs)
    return gp

def getinvite_partner_id(n):
    rs = 5600001 + n
    gp = 'invite_partner' + str(rs)
    return gp

# 产品编号
def getpay_appl_id(n):
    num_start = ['134', '135', '136', '137', '138', '139', '150', '151', '152', '158', '159', '157', '182', '187',
              '188', '147', '130', '131', '132', '155', '156', '185', '186', '133', '153', '180', '189', '170',
                  '171', '173', '177', '175', '178', '176', '198', '148', '166', '146', '199']
    phone_start = random.choice(num_start)
    phone_end = ''.join(random.sample(string.digits, 8))
    phoneNumber = phone_start + phone_end
    return str(phoneNumber)


def getcust_id_no(j):
    cust_id_no = 5002341995540540 + j
    return cust_id_no

#型号状态'0:生产进件 1:场景回溯 2:切片回溯'
def getproduct_type():
    # return random.choice([1,2])
    return random.choice([2])

def getmark():
    return random.choice([1])

def getcust_id_no_md5(j):
    cust_id_no = str(5002341995540540 + j).encode("utf8")
    str_md5 = hashlib.md5(cust_id_no).hexdigest()
    return str_md5

def getreach_channel():
    return random.choice([])

def getrequest_id(n):
    request_id = 702600001 + n
    return  str(request_id)

def getgroup_num(n):
    group_num = 90000001 + n
    return str(group_num)

def geterror_code():
    return random.choice(['000001','00000','999995'])

def getParam():
    global count, product_type
    j = 0
    for a in range(0, 440):
        i = 0
        count = 5000
        h = []
        start = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('开始时间：', start)
        while i < count:


            client_serial_no = getuser_id(j)
            batch_no = getrequest_id(j)
            h_mt_plan_reach_config = (client_serial_no,batch_no)
            h.append(h_mt_plan_reach_config)
            i += 1
            j += 1
        sql_mt_plan_reach_config = "INSERT INTO app_message_bigdata.tb_push_msg_log(client_serial_no, batch_no, biz_request_id, template_id, biz_param, cust_no, receive_id, create_user, create_date, modify_user, modify_date, biz_channel_no, center_scene_no, center_channel_no, channel, `result`, status, center_temp_code, channel_config, result_code, reach_overtime_date, reach_status, reach_desc) VALUES(%s, %s, '601101POA000001F51CCF777788091', 'message_box_trade_01', '', '8800013001753464', '8800013001753464', NULL, '2024-11-29 11:50:29', NULL, '2024-12-02 17:34:16', 'messageBox', '-1', '2005', 'MSG_BOX_PUSH', '调用成功', 'SUCCESS', '-1', '', '000000', '2024-11-29 11:51:28', 'reached', NULL);"
        cur.executemany(sql_mt_plan_reach_config, h)
        conn.commit()

        end = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('结束时间：', end + '\n')
        # print('本轮脚本共插入数据：%s条'%(count*rec_num))



if __name__=='__main__':
    getParam()

