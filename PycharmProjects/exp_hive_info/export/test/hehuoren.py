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
    snCount = 10000001 + n
    return "%s" %(str(snCount))

#进件流水号
def getmerchant_no(n):
    head = "CIOT"
    macCount =100001 + n
    HguId = head + '-'  + str(macCount)
    return HguId

#修改人id
def getmerchant_order_no(n):
    macCount = str(1000001 + n)
    return macCount

#场景编号
def getchannel_order_code(n):
    rs = 10001 + n
    gp = 'scene' + str(rs)
    return gp

def getuser_id(n):
    macCount = 10001 + n
    return macCount

# 批次号
def getcust_no(n):
    rs = 10000001 + n
    gp = str(rs)
    return gp

#风控系统内部生成的唯一编号
def getpartner_id(n):
    rs = 1000001 + n
    gp = 'partner' + str(rs)
    return gp

def getinvite_partner_id(n):
    rs = 1000001 + n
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
    cust_id_no = 500234199004041470 + j
    return cust_id_no

#型号状态'0:生产进件 1:场景回溯 2:切片回溯'
def getproduct_type():
    # return random.choice([1,2])
    return random.choice([2])

def getmark():
    return random.choice([1])

def getParam():
    global count, product_type
    j = 1
    rec_num = 1
    for a in range(0, rec_num):  # 定义循环次数
        start = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('开始时间：',start)
        i = 0
        count = 1 #每次插入数据条数
        param_tb_partner_cust = []
        param_credit_appl_loan = []
        parm_acct_loan_apply_info = []
        parm_acct_business_account_info = []
        parm_tb_ele_acct = []
        parm_os_zczq_info = []
        parm_reference_invitee_info = []
        mark = getmark()
        cust_name = create_name()
        cust_no = getcust_no(a)
        cust_id_no = getcust_id_no(a)
        sql_tb_cust = "INSERT INTO `core_cust`.`tb_cust`(`pre_cust_no`, `cust_no`, `cust_name`, `user_alias`, `cust_type`, `cust_login_no`, `cust_idt`, `cust_id_no`, `cust_mobile`, `cust_state`, `core_no`, `cust_chan`, `cust_auth_type`, `cust_reserve_info`, `creator`, `create_time`, `modifier`, `modify_time`, `email`, `enterprise_chan_no`, `merchant_no`, `open_account_flag`, `cust_tag`) VALUES (NULL, '%s', '%s', 'zhoushun', '00', NULL, '0', '%s', '15810886003', '1', '1000000002', '801046', NULL, NULL, NULL, '2023-02-03 03:22:05', NULL, NULL, NULL, NULL, '100000000003', NULL, NULL); "%(cust_no,cust_name,cust_id_no)
        # cur.execute(sql_tb_cust)
        # sql_tb_cust_certified = "INSERT INTO `dis_cloud`.`tb_cust_certified`(`cust_no`, `cust_name`, `cust_idt`, `cust_id_no`, `idcard_url_back`, `idcard_url_front`, `cust_video_url`, `card_start_date`, `card_end_date`, `card_issuing_authority`, `home_addr`, `cust_sex`, `cust_birth`, `identity_class`, `nation`, `psd_photo_url`, `create_time`, `modify_time`, `idcard_url_head`, `modifier`, `card_expired_flag`, `message_send_flag`, `audio_url`, `merchant_no`, `super_cust_no`, `op_plat_img_id`, `area_code`, `op_plat_img_time`, `usual_place`, `age`, `job`, `inmoney`, `cust_comp_addr`, `cust_comp`, `nationality`, `id_no_modify_time`, `annual_income`, `cust_extra_video_url`) VALUES ('%s','%s', '0', '%s', 'http://192.168.4.64:8080/05.jpg', '192.168.4.64:8080/04.jpg', 'AP2wuAAVbUY073VE448.png', '2022-02-21', '2052-02-21', '重庆市渝北区公安局', '重庆市渝北区财富中心1-C8', 'M', '1994-04-04', '2', '汉族', 'http://192.168.4.64:8080/06.jpg', '2048-02-19 22:19:26', '2022-03-22 11:55:54', 'http://192.168.4.64:8080/07.jpg', '100001', '1', '0', 'http://192.168.4.64:8080/06.mp3', '100000000018', '100000000000001', NULL, '023312', NULL, NULL, NULL, '1', NULL, NULL, '中台工作单位', 'CHN', '2048-02-19 22:19:26', '4', NULL);"%(cust_no,cust_name,cust_id_no)
        # cur.execute(sql_tb_cust_certified)
        # conn.commit()
        # sql_reference_invitee_info = "INSERT INTO dis_cloud.reference_invitee_info (reference_id, cust_no, scene_type, mark, create_date, modify_date, create_userid, modify_userid) VALUES('%s', '%s', 1,%s, '2022-06-15 16:08:15', '2022-06-15 16:08:15', %s, %s);"%(reference_id,cust_no,mark,user_id,user_id)
        # cur3.execute(sql_reference_invitee_info)
        # conn3.commit()
        while i < count:
            merchant_no = getmerchant_no(j)
            product_no = merchant_no
            product_type = getproduct_type()
            order_id = georder_id(j)
            merchant_order_no = getmerchant_order_no(j)
            cust_id = cust_no
            acct = int(j+1)
            user_name = cust_name
            pay_appl_id = getpay_appl_id(j)
            USER_ACCOUNT_ID = cust_no
            USER_ACCOUNT_NAME = cust_name
            ORDER_NO = getmerchant_order_no(j)
            business_account_number = getmerchant_order_no(j)
            modifier = cust_name
            trans_code = getmerchant_order_no(j)
            channel_order_code = getchannel_order_code(j)
            cust_no = getcust_no(j)
            partner_id = getpartner_id(j)
            invite_partner_id = getinvite_partner_id(j)
            reference_id = invite_partner_id
            user_id = getuser_id(j)

            if product_type == 1:
                h_tb_partner_cust = (invite_partner_id,partner_id,cust_no,cust_name,merchant_no,product_type)
                h_credit_appl_loan = (order_id,merchant_order_no,cust_id,user_name,merchant_no,invite_partner_id)
                h_acct_loan_apply_info = (pay_appl_id,merchant_no,USER_ACCOUNT_ID,USER_ACCOUNT_NAME,ORDER_NO)
                h_acct_business_account_info = (business_account_number,merchant_no,USER_ACCOUNT_ID)
                h_reference_invitee_info = (invite_partner_id,cust_no,mark,user_id,user_id)
                param_tb_partner_cust.append(h_tb_partner_cust)
                parm_reference_invitee_info.append(h_reference_invitee_info)
                param_credit_appl_loan.append(h_credit_appl_loan)
                parm_acct_loan_apply_info.append(h_acct_loan_apply_info)
                parm_acct_business_account_info.append(h_acct_business_account_info)
            elif product_type == 2:
                h_reference_invitee_info = (invite_partner_id,cust_no,mark,user_id,user_id)
                parm_reference_invitee_info.append(h_reference_invitee_info)
                h_tb_partner_cust = (invite_partner_id,partner_id,cust_no,cust_name,merchant_no,product_type)
                param_tb_partner_cust.append(h_tb_partner_cust)
                h_tb_ele_acct = (acct,cust_no,modifier,merchant_no)
                h_os_zczq_info = (product_no,merchant_no,cust_no,cust_name,trans_code,channel_order_code,reference_id)
                parm_tb_ele_acct.append(h_tb_ele_acct)
                parm_os_zczq_info.append(h_os_zczq_info)

            i += 1
            j += 1
        # time.sleep(0.8)

        print("开始插入第%s批业务数据,条数为：%s" % (a + 1, count))
        # sql_tb_partner_cust = "INSERT INTO `dis_cloud`.`tb_partner_cust`(`invite_partner_id`, `partner_id`, `cust_no`, `cust_name`, `cust_mobile`, `open_id`, `merchant_no`, `product_type`, `status`, `create_user`, `create_date`, `modify_user`, `modify_date`, `interview_time`) VALUES (%s, %s, %s, %s, '15810886003', NULL, %s, %s, 1, NULL, '2022-03-14 14:43:35', NULL, '2022-03-25 17:50:57', NULL);"
        # cur1.executemany(sql_tb_partner_cust, param_tb_partner_cust)
        # conn1.commit()
        #
        # if len(param_tb_partner_cust) !=0:
        #     sql_credit_appl_loan = "INSERT INTO `fm_lefinance_creditloan`.`credit_appl_loan`(`order_id`, `scene`, `source_ip`, `fingerprint_mark`, `referral_code`, `auth_contact_no`, `platform_mer_code`, `platform_code`, `merchant_order_no`, `product_type_one`, `recommended_amount`, `recommended_rate`, `cust_id`, `cust_mobile`, `user_name`, `card_number`, `e_account_mobile`, `industry`, `risk_id`, `status`, `fail_reason`, `loan_type`, `business_account_number`, `channel_mer_code`, `merchant_no`, `create_date`, `modify_date`, `completion_time`, `create_userid`, `modify_userid`, `cust_type`, `step`, `busi_code`, `callback_type`, `callback_addr`, `notify_third_addr`, `loan_purpose`, `error_code`, `error_msg`, `multi_core_support`, `multi_unite_limit`, `loan_mark`, `send_status`, `credit_order_type`, `valid_start_date`, `valid_end_date`, `corp_size`, `partner_id`) VALUES (%s, '060401', NULL, NULL, NULL, NULL, '8888001000801031', '803100', %s, '202011101012410141210001', NULL, NULL, %s, '15810886003', %s, NULL, NULL, 'C1499', '16022022031840910000001', 'S', NULL, 'B', '11000000000000000000006', '803100', %s, '2022-03-18 16:58:34', '2022-03-25 18:07:09', '2022-03-25 18:07:05', NULL, NULL, '00', NULL, '11406058', NULL, NULL, NULL, NULL, NULL, NULL, '0', '0', '0', '0', '1', '20220321', '20820313', 'A2', %s);"
        #     cur2.executemany(sql_credit_appl_loan, param_credit_appl_loan)
        #     sql_acct_loan_apply_info = "INSERT INTO `fm_lefinance_creditloan`.`acct_loan_apply_info`(`UUID`, `pay_appl_id`, `pay_confirm_id`, `pay_reservation_id`, `ORDER_TYPE`, `busi_code`, `account_channel`, `confirm_flag`, `completion_time`, `notify_third_addr`, `inner_trade_third_callback_addr`, `merchant_no`, `LOAN_ORDER_NO`, `LOAN_APPLY_NO`, `USER_ACCOUNT_ID`, `USER_ACCOUNT_NAME`, `LOAN_AMOUNT`, `HAND_AMOUNT`, `REPAYMENT_WAY`, `CURRENCY`, `LOAN_APPLY_DATE`, `LOAN_START_DATE`, `LOAN_END_DATE`, `PERIOD`, `PRODUCT_TYPE_ONE`, `PRODUCT_TYPE_TWO`, `PRODUCT_TYPE_THREE`, `LOAN_STATUS`, `error_code`, `error_msg`, `OA_TYPE`, `IRR`, `EXTENSION_FIELD_ONE`, `EXTENSION_FIELD_TWO`, `EXTENSION_FIELD_THREE`, `EXTENSION_FIELD_FOUR`, `EXTENSION_FIELD_FIVE`, `CREATION_TIME`, `UPDATE_TIME`, `LOAN_PURPOSE`, `IN_TRADE_NO`, `FIRST_REPAYMENT_DATE`, `REPAY_DAY`, `ACCOUNTING_ID`, `DD_NO`, `LOAN_NO`, `BOOKED_BILL_ID`, `PAY_SERIAL_NUMBER`, `RISK_ID`, `risk_msg`, `GOODS_NAME`, `REMARK`, `BUSINESS_ACCOUNT`, `ORDER_NO`, `CALLBACK_TOPIC`, `file_ext_info`, `callback_type`, `inner_trade_callback_addr`, `source_application_type`, `is_farming`, `farm_loan_type`, `is_farmer`, `loan_type`, `loan_subtype`, `multi_core_support`, `abs_pack_date`, `abs_unpack_date`, `abs_selled_date`, `abs_buyback_date`, `operatetion_type`, `abs_contract_no`, `abs_out_account_no`, `abs_buyback_account_no`, `trusted_code`, `abs_build_date`, `is_trilateral`, `loan_mark`, `extra_info`, `send_status`) VALUES ('b1b450c60be84c41b0d5de1520891455', %s, '10007', '10007', 0, '11406058', '2', '1', '2022-03-21 19:11:27', NULL, NULL, %s, 'loan1000000000007', '16022022032140910000626', %s, %s, 1000.0000, 1000.0000, 'ACPI', '1', '2048-02-24', '2048-02-24', '2050-02-10', 24, '202011101012410141210001', '202011101014450141210001', '202203211911230195100084', 106, NULL, NULL, 1, 12.510000, NULL, NULL, NULL, NULL, NULL, '2022-03-21 19:11:23', '2022-03-25 16:43:32', '99', NULL, '2048-03-10', 10, NULL, NULL, NULL, '2022032119112601950100000001', NULL, '16022022031840910000001', NULL, NULL, '贷款描述5', NULL, %s, NULL, NULL, NULL, NULL, '1', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', '0', NULL, '0'); "
        #     cur2.executemany(sql_acct_loan_apply_info, parm_acct_loan_apply_info)
        #     sql_acct_business_account_info = "INSERT INTO `fm_lefinance_creditloan`.`acct_business_account_info`(`business_account_number`, `account_type`, `identity_type`, `id_number`, `BORROWER_ID`, `BUSINESS_ID`, `CHANNEL_ID`, `ITEM_ID`, `IS_CREDIT_LIMIT`, `IS_ACTIVATE_LIMIT`, `IS_PAY_POLICY_AMOUNT`, `INITIAL_CREDIT_LIMIT`, `AVAILABLE_LIMIT`, `PAY_POLICY_AMOUNT`, `CREDIT_TIME`, `ACTIVATE_TIME`, `PAY_POLICY_AMOUNT_TIME`, `PAY_POLICY_AMOUNT_EXPIRE_TIME`, `ACCOUNT_DAY`, `REPAYMENT_DAY`, `BUSINESS_ACCOUNT_STATUS`, `CREATE_TIME`, `UPDATE_TIME`, `MERCHANT_NO`, `PRODUCT_TYPE_TWO`, `ACTIVABLE_DATE`, `EX_INFO`, `USER_ACCOUNT_ID`, `busi_code`, `bt_account_status`, `risk_irr`, `ADJUEST_ACTIVABLE_DATE`, `loan_activable_date`) VALUES (%s, '2', 'IT01', '50023419940404547X', NULL, '202011101012410141210001', NULL, NULL, 1, 1, NULL, 10000.0000, NULL, NULL, '2022-03-21 19:04:10', NULL, NULL, NULL, NULL, NULL, 1, NULL, '2022-03-21 19:11:24', %s, NULL, '2022-03-21 19:04:10', '{\"customerIndustryCode\":\"51\"}', %s, '11406058', 1, 0.1255, '2022-03-21 19:04:10', '2022-03-21 00:00:00');"
        #     cur2.executemany(sql_acct_business_account_info, parm_acct_business_account_info)
        #     conn2.commit()
        if len(parm_tb_ele_acct)!=0:
        #     sql_tb_ele_acct = "INSERT INTO `dis_cloud`.`tb_ele_acct`(`acct`, `cust_no`, `open_date`, `open_time`, `acct_state`, `chan_no`, `passbook_no`, `modifier`, `modify_time`, `merchant_no`, `ip_addr`, `contact_addr`, `location`, `bind_card_photo_url`, `is_public_acct`, `device_id`, `imei`, `image_data_state`) VALUES (%s, %s, '2022021', '2022021', '1', '1', '一卡通', %s, '2022-02-21', %s, '192.168.10.1', '重庆市渝北区', '重庆市渝北区', 'xxxx', 'Y', '1002', '6265121245152', '1');"
        #     cur.executemany(sql_tb_ele_acct,parm_tb_ele_acct)
        #     conn.commit()
            sql_os_zczq_info = "INSERT INTO `dis_cloud`.`os_zczq_info`(`product_no`, `merchant_no`, `cust_no`, `cust_name`, `cust_mobile`, `cust_id`, `base_account_no`, `sub_account_no`, `capital`, `residual_capital`, `trans_code`, `encrypt_serial_num`, `order_status`, `order_type`, `core_date`, `maturity_date`, `next_transfer_deposit_date`, `channel_order_code`, `deposit_channel_order_code`, `biz_channel_userid`, `card_type`, `trans_days`, `trans_rate`, `trans_inte`, `version`, `deposit_core_date`, `rate_list_json`, `carry_inte_date`, `max_transfer_deposit_count`, `curr_transfer_deposit_count`, `settlement_type`, `settlement_num`, `create_date`, `modify_date`, `create_userid`, `modify_userid`, `reference_id`) VALUES (%s, %s, %s, %s, '15810886003', '50023419940404547X', '6214680035786111222', '62146800', 1000000.00, 100000.00, %s, '0470A30FDF81B78727AA619D45FF54B5', '1', 'C', '2048-03-24', NULL, '2048-06-24', %s, 'fmtest11000000004', NULL, '1', NULL, 3.51000, NULL, 'VERSION_608298231276765238', '2048-03-24', '[{\"realUsed\":\"1\",\"rateType\":1,\"createUserid\":1,\"modifyDate\":1628239121000,\"rate\":3,\"modifyUserid\":1,\"id\":2,\"versionName\":\"整存争取-3月期利率版本\",\"version\":\"VERSION_608298231276765239\",\"startBalance\":1,\"createDate\":1628229100000}]', '2048-03-24', 3, 0, 'M', 3, '2022-03-22 16:09:06', '2022-03-25 19:02:41', NULL, NULL, %s);"
            cur3.executemany(sql_os_zczq_info,parm_os_zczq_info)
            conn3.commit()


    end = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
    print('结束时间：', end + '\n')
    print('本轮脚本共插入数据：%s条'%(count*rec_num))



if __name__=='__main__':
    getParam()

