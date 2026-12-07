import random
import time
import pymysql
import string
import datetime
from export.test.person_name import create_name
from export.test.cust_crtf_no import Ran

Ran = Ran()
# 连接数据库
conn = pymysql.connect(
    host='10.1.48.203',
    port=3306,
    user='root',
    password='Jtv4NE1l',
    db='inte',
    charset='utf8'
)
# 游标对象：用于执行查询和获取结果
cur = conn.cursor()

conn1 = pymysql.connect(
    host='10.1.48.203',
    port=3306,
    user='root',
    password='Jtv4NE1l',
    db='fm_partner',
    charset='utf8'
)
# 游标对象：用于执行查询和获取结果
cur1 = conn1.cursor()

conn2 = pymysql.connect(
    host='10.1.48.203',
    port=3306,
    user='root',
    password='Jtv4NE1l',
    db='fm_lefinance_creditloan',
    charset='utf8'
)
# 游标对象：用于执行查询和获取结果
cur2 = conn2.cursor()

conn3 = pymysql.connect(
    host='10.1.48.203',
    port=3306,
    user='root',
    password='Jtv4NE1l',
    db='dis_cloud',
    charset='utf8'
)
# 游标对象：用于执行查询和获取结果
cur3 = conn3.cursor()

# 创建人id
def georder_id(n):
    snCount = 70000001 + n
    return "%s" %(str(snCount))

#进件流水号
def getmerchant_no(n):
    head = "CIOT"
    macCount =700001 + n
    HguId = head + '-'  + str(macCount)
    return HguId

#修改人id
def getmerchant_order_no(n):
    macCount = str(8600003 + n)
    return macCount

#场景编号
def getchannel_order_code(n):
    rs = 76001 + n
    gp = 'scene' + str(rs)
    return gp

def getuser_id(n):
    macCount = 56001 + n
    return macCount

def getcust_id_no(j):
    cust_id_no = 500234199404114075 + j
    return cust_id_no


# 批次号
def getcust_no(n):
    rs = 33833330 + n
    gp = str(rs)
    return gp

#风控系统内部生成的唯一编号
def getpartner_id(n):
    rs = 100000001 + n
    gp = 'partner' + str(rs)
    return gp

def getinvite_partner_id(n):
    rs = 100000001 + n
    gp =  str(rs)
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


#型号状态'0:生产进件 1:场景回溯 2:切片回溯'
def getproduct_type():
    # return random.choice([1,2])
    return random.choice([2])

def getmark():
    return random.choice([1])

def getParam():
    global count, product_type
    j = 1
    rec_num = 1100
    for a in range(0, rec_num):  # 定义循环次数
        start = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('开始时间：',start)
        i = 0
        count = 1000 #每次插入数据条数
        param_tb_cust = []
        param_tb_cust_certified = []

        param_tb_partner_cust = []
        param_os_cbqx_order = []
        param_credit_appl_loan = []
        parm_acct_loan_apply_info = []
        parm_acct_business_account_info = []
        parm_tb_ele_acct = []
        parm_os_zczq_info = []
        parm_reference_invitee_info = []
        invite_partner_id = getinvite_partner_id(a)
        reference_id = invite_partner_id
        cust_no = getcust_no(a)
        while i < count:
            acct = int(j + 1)
            mark = getmark()
            cust_name = create_name()

            modifier = cust_name
            merchant_no = getmerchant_no(j)
            trans_code = getmerchant_order_no(j)
            trans_code_cbqx = 'cbqx_' + getmerchant_order_no(j)
            product_no = merchant_no
            partner_id = getpartner_id(j)

            user_id = getuser_id(j)
            cust_id_no = getcust_id_no(j)
            channel_order_code = getchannel_order_code(j)
            product_type = getproduct_type()
            time_now = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
            open_date = (datetime.datetime.now()).strftime('%Y-%m-%d')
            open_time = (datetime.datetime.now()).strftime('%H:%M:%S')
            h_tb_cust = (cust_no,cust_name,cust_id_no,time_now)
            h_tb_cust_certified = (cust_no,cust_name,cust_id_no,time_now)
            h_reference_invitee_info = (reference_id, cust_no, mark, user_id, user_id)
            param_tb_cust.append(h_tb_cust)
            param_tb_cust_certified.append(h_tb_cust_certified)
            parm_reference_invitee_info.append(h_reference_invitee_info)
            h_tb_partner_cust = (invite_partner_id, partner_id, cust_no, cust_name, merchant_no, product_type,time_now)
            param_tb_partner_cust.append(h_tb_partner_cust)
            h_tb_ele_acct = (acct, cust_no, open_date,open_time,modifier, merchant_no)
            parm_tb_ele_acct.append(h_tb_ele_acct)
            h_os_zczq_info = (product_no, merchant_no, cust_no, cust_name,cust_id_no, trans_code, channel_order_code, time_now,reference_id)
            parm_os_zczq_info.append(h_os_zczq_info)
            h_os_cbqx_order = (merchant_no,product_no,cust_no,cust_name,cust_id_no,trans_code_cbqx, channel_order_code, time_now)
            param_os_cbqx_order.append(h_os_cbqx_order)
            i += 1
            j += 1
        # sql_tb_cust = "INSERT INTO `dis_cloud`.`tb_cust`(`pre_cust_no`, `cust_no`, `cust_name`, `user_alias`, `cust_type`, `cust_login_no`, `cust_idt`, `cust_id_no`, `cust_mobile`, `cust_state`, `core_no`, `cust_chan`, `cust_auth_type`, `cust_reserve_info`, `creator`, `create_time`, `modifier`, `modify_time`, `email`, `enterprise_chan_no`, `merchant_no`, `open_account_flag`, `cust_tag`) VALUES (NULL, %s, %s, 'zhoushun', '00', NULL, '0', %s, '15810886003', '1', '7000000002', '801046', NULL, NULL, NULL, %s, NULL, NULL, NULL, NULL, '700000000003', NULL, NULL); "
        # cur.executemany(sql_tb_cust,param_tb_cust)
        if j < 2000004:
        #     sql_tb_cust_certified = "INSERT INTO `core_cust`.`tb_cust_certified`(`cust_no`, `cust_name`, `cust_idt`, `cust_id_no`, `idcard_url_back`, `idcard_url_front`, `cust_video_url`, `card_start_date`, `card_end_date`, `card_issuing_authority`, `home_addr`, `cust_sex`, `cust_birth`, `identity_class`, `nation`, `psd_photo_url`, `create_time`, `modify_time`, `idcard_url_head`, `modifier`, `card_expired_flag`, `message_send_flag`, `audio_url`, `merchant_no`, `super_cust_no`, `op_plat_img_id`, `area_code`, `op_plat_img_time`, `usual_place`, `age`, `job`, `inmoney`, `cust_comp_addr`, `cust_comp`, `nationality`, `id_no_modify_time`, `annual_income`, `cust_extra_video_url`) VALUES (%s,%s, '0', %s, 'http://192.168.4.64:8080/05.jpg', '192.168.4.64:8080/04.jpg', 'AP2wuAAVbUY073VE448.png', '2022-02-21', '2052-02-21', '重庆市渝北区公安局', '重庆市渝北区财富中心1-C8', 'M', '1994-04-04', '2', '汉族', 'http://192.168.4.64:8080/06.jpg', %s, '2022-03-22 11:55:54', 'http://192.168.4.64:8080/07.jpg', '700001', '1', '0', 'http://192.168.4.64:8080/06.mp3', '700000000018', '700000000000001', NULL, '023312', NULL, NULL, NULL, '1', NULL, NULL, '中台工作单位', 'CHN', '2048-02-19 22:19:26', '4', NULL);"
        #     cur.executemany(sql_tb_cust_certified,param_tb_cust)
        # if j < 10004:
        #     sql_reference_invitee_info = "INSERT INTO dis_cloud.reference_invitee_info (reference_id, cust_no, scene_type, mark, create_date, modify_date, create_userid, modify_userid) VALUES(%s, %s, 1,%s, '2022-06-15 16:08:15', '2022-06-15 16:08:15', %s, %s);"
        #     cur3.executemany(sql_reference_invitee_info,parm_reference_invitee_info)
        #     sql_tb_partner_cust = "INSERT INTO `dis_cloud`.`tb_partner_cust`(`invite_partner_id`, `partner_id`, `cust_no`, `cust_name`, `cust_mobile`, `open_id`, `merchant_no`, `product_type`, `status`, `create_user`, `create_date`, `modify_user`, `modify_date`, `interview_time`) VALUES (%s, %s, %s, %s, '15810886003', NULL, %s, %s, 1, NULL, %s, NULL, '2022-03-25 17:50:57', NULL);"
        #     cur1.executemany(sql_tb_partner_cust, param_tb_partner_cust)
        #     sql_tb_ele_acct = "INSERT INTO `core_cust`.`tb_ele_acct`(`acct`, `cust_no`, `open_date`, `open_time`, `acct_state`, `chan_no`, `passbook_no`, `modifier`, `modify_time`, `merchant_no`, `ip_addr`, `contact_addr`, `location`, `bind_card_photo_url`, `is_public_acct`, `device_id`, `imei`, `image_data_state`) VALUES (%s, %s, %s, %s, '1', '1', '一卡通', %s, '2022-02-21', %s, '192.168.10.1', '重庆市渝北区', '重庆市渝北区', 'xxxx', 'Y', '1002', '6265121245152', '1');"
        #     cur.executemany(sql_tb_ele_acct,parm_tb_ele_acct)
            sql_os_zczq_info = "INSERT INTO `dis_cloud`.`os_zczq_info`(`product_no`, `merchant_no`, `cust_no`, `cust_name`, `cust_mobile`, `cust_id`, `base_account_no`, `sub_account_no`, `capital`, `residual_capital`, `trans_code`, `encrypt_serial_num`, `order_status`, `order_type`, `core_date`, `maturity_date`, `next_transfer_deposit_date`, `channel_order_code`, `deposit_channel_order_code`, `biz_channel_userid`, `card_type`, `trans_days`, `trans_rate`, `trans_inte`, `version`, `deposit_core_date`, `rate_list_json`, `carry_inte_date`, `max_transfer_deposit_count`, `curr_transfer_deposit_count`, `settlement_type`, `settlement_num`, `create_date`, `modify_date`, `create_userid`, `modify_userid`, `reference_id`) VALUES (%s, %s, %s, %s, '15810886003', %s, '6214680035786111222', '62146800', 7000000.00, 700000.00, %s, '0470A30FDF81B78727AA619D45FF54B5', '1', 'C', '2048-03-24', NULL, '2048-06-24', %s, 'fmtest17000000004', NULL, '1', NULL, 3.55600, NULL, 'VERSION_608298231276765238', '2048-03-24', '[{\"realUsed\":\"1\",\"rateType\":1,\"createUserid\":1,\"modifyDate\":1628239125600,\"rate\":3,\"modifyUserid\":1,\"id\":2,\"versionName\":\"整存争取-3月期利率版本\",\"version\":\"VERSION_608298231276765239\",\"startBalance\":1,\"createDate\":1628229700000}]', '2048-03-24', 3, 0, 'M', 3, %s, '2022-03-25 19:02:41', NULL, NULL, %s);"
            cur3.executemany(sql_os_zczq_info,parm_os_zczq_info)
            sql_os_cbqx_order = "INSERT INTO dis_cloud.os_cbqx_order(merchant_no, merchant_name, product_no, product_name, cust_no, cust_name, cust_mobile, cust_id, base_account_no, sub_account_no, capital, residual_capital, trans_code, encrypt_serial_num, order_status, order_type, core_date, maturity_date, channel_order_code, deposit_channel_order_code, biz_channel_userid, card_type, deposit_core_date, settlement_date, settlement_type, rate, current_inte, current_rate, current_days, draw_days, middle_acct_type, create_date, modify_date, create_userid, modify_userid, reference_id) VALUES(%s, '百度', %s, '月加薪1号', %s, %s, '15810886003', %s, '6270611103004424806', NULL, 100.00, 100.00, %s, '5EBCA5FAF48FA8B40FEC0D2DCD73993D', '0', 'C', '2027-11-21', '2032-11-21', %s, '20190223y1582018766764', 'bd0218', '5', '2027-11-21', '2027-12-21', 'M1', 4.10000, 0.00, 0.35000, NULL, NULL, '8010020112', %s, '2022-07-11 11:06:24', NULL, NULL, NULL);"
            cur3.executemany(sql_os_cbqx_order,param_os_cbqx_order)
        conn3.commit()
        # conn1.commit()
        # conn.commit()
        # conn3.close()

    end = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
    print('结束时间：', end + '\n')
    print('本轮脚本共插入数据：%s条'%(count*rec_num))



if __name__=='__main__':
    getParam()

