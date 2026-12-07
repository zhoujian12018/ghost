import random
import time
import pymysql
import string
import datetime
import hashlib

# 连接数据库
conn = pymysql.connect(
    host='10.1.48.203',
    port=3306,
    user='root',
    password='Jtv4NE1l',
    db='fmrealtimedb',
    charset='utf8'
)
# 游标对象：用于执行查询和获取结果
cur = conn.cursor()


# 创建人id
def georder_id(n):
    snCount = 56000001 + n
    return "%s" % (str(snCount))


# 进件流水号
def getmerchant_no(n):
    head = "CIOT"
    macCount = 560001 + n
    HguId = head + '-' + str(macCount)
    return HguId


# 修改人id
def getmerchant_order_no(n):
    macCount = str(5600001 + n)
    return macCount


# 场景编号
def getchannel_order_code(n):
    rs = 56001 + n
    gp = 'scene' + str(rs)
    return gp


def gethird_id(n):
    macCount = 1 + n
    return macCount


# 批次号
def getcust_no(n):
    rs = 56000000 + n
    gp = str(rs)
    return gp


# 风控系统内部生成的唯一编号
def getpartner_id(n):
    rs = 5600001 + n
    gp = 'partner' + str(rs)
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


# 型号状态'0:生产进件 1:场景回溯 2:切片回溯'
def getproduct_type():
    # return random.choice([1,2])
    return random.choice([2])


def getmark():
    return random.choice([1])


def getcust_id_no_md5(j):
    cust_id_no = str(5002341995540540 + j).encode("utf8")
    str_md5 = hashlib.md5(cust_id_no).hexdigest()
    return str_md5


def getParam():
    global cust_no, count
    j = 1
    rec_num = 100000
    for a in range(0, rec_num):  # 定义循环次数
        start = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('开始时间：', start)
        i = 0
        count = 26  # 每次插入数据条数
        param = []
        param_we_chat = []
        while i < count:
            third_id = j
            union_id = str(j)
            cust_no = getcust_no(j)
            h = (cust_no, third_id)
            h_we_chat = (third_id, union_id)
            param.append(h)
            param_we_chat.append(h_we_chat)
            print(h_we_chat)
            i += 1
            j += 1
        print("开始插入第%s批业务数据,条数为：%s" % (a + 1, count))
        if j <= 400000:
            cc_third_relation_history = "INSERT INTO core_cust.cc_third_relation_history (third_relation_id, operate_type, operator_merchant_no, modify_info_json, cust_no, third_id, `type`, merchant_no, create_user, modify_user, create_date, modify_date, data_source_creator, data_source_modifier, data_source_system) VALUES(1, 'modify', '', '', %s, %s, NULL, NULL, '00306V', NULL, '2023-03-24 10:51:20', '2023-03-24 10:51:20', NULL, NULL, 'old');"
            cur.executemany(cc_third_relation_history, param)
            cc_we_chat_history = "INSERT INTO core_cust.cc_we_chat_history (we_chat_id, operate_type, operator_merchant_no, modify_info_json, open_id, union_id, app_channel_no,create_user, modify_user, create_date, modify_date, data_source_creator, data_source_modifier,data_source_system) VALUES(%s, '1', '1', '1', '1', %s, NULL, '1', '11', '2024-05-29 14:29:31', '2024-05-29 14:29:31', NULL,NULL, 'old');"
            cur.executemany(cc_we_chat_history, param_we_chat)
        cc_third_relation = "INSERT INTO core_cust.cc_third_relation(cust_no, third_id, `type`, merchant_no, create_user, modify_user, create_date, modify_date, data_source_creator, data_source_modifier, data_source_system) VALUES( %s, %s, 'weChat', NULL, '1', '1', '2024-05-23 10:51:00', '2024-05-23 10:55:29', NULL, NULL, 'old');"
        cc_we_chat = "INSERT INTO core_cust.cc_we_chat(id, open_id, union_id, app_channel_no, create_user, modify_user, create_date, modify_date,data_source_creator, data_source_modifier, data_source_system)VALUES(%s, '1', %s, '1', '1', '1', '2024-05-29 14:13:27', '2024-05-29 14:13:27', '1', '1', 'old');"
        cur.executemany(cc_we_chat, param_we_chat)
        cur.executemany(cc_third_relation, param)
        conn.commit()
    end = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
    print('结束时间：', end + '\n')
    print('本轮脚本共插入数据：%s条' % (count * rec_num))





if __name__ == '__main__':
    # getParam()
    time_now = time.time()
    print(time_now)
    tre_time = time.localtime(1712886088)
    a = time.strftime('%Y-%m-%d %H:%M:%S',tre_time)
    print(a)
    # a = ''
    # print(a.split()[0].strip('"'))