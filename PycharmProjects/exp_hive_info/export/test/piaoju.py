import random
import time
import pymysql
import string
import datetime
from export.test.person_name import create_name
# 连接数据库
conn = pymysql.connect(
    host='10.1.48.77',
    port=3306,
    user='root',
    password='5P8AwuuO',
    db='bs_user_default',
    charset='utf8'
)
# 游标对象：用于执行查询和获取结果
cur = conn.cursor()

conn1 = pymysql.connect(
    host='10.1.48.77',
    port=3306,
    user='root',
    password='5P8AwuuO',
    db='bs_middle_factor',
    charset='utf8'
)
# 游标对象：用于执行查询和获取结果
cur1 = conn1.cursor()

# 创建人id
def georder_id(n):
    snCount = 200000000001 + n
    return "%s" %(str(snCount))

#进件流水号
def getcert_apply_id(n):
    head = "CIOT"
    macCount =2000000001 + n
    HguId = head + '-'  + str(macCount)
    return HguId

#修改人id
def getmerchant_order_no(n):
    macCount = str(20000000001 + n)
    return macCount

#场景编号
def getchannel_order_code(n):
    rs = 200000001 + n
    gp = 'scene' + str(rs)
    return gp


# 批次号
def getcust_no(n):
    rs = 200000000001 + n
    gp = str(rs)
    return gp

#风控系统内部生成的唯一编号
def getpartner_id(n):
    rs = 20000000001 + n
    gp = 'partner' + str(rs)
    return gp

def getinvite_partner_id(n):
    rs = 20000000001 + n
    gp = 'invite_partner' + str(rs)
    return gp

# 产品编号
def getpay_appl_id(j):
    num_start = ['134', '135', '136', '137', '138', '139', '150', '151', '152', '158', '159', '157', '182', '187',
              '188', '147', '130', '131', '132', '155', '156', '185', '186', '133', '153', '180', '189', '170',
                  '171', '173', '177', '175', '178', '176', '198', '148', '166', '146', '199']
    phone_start = random.choice(num_start)
    phone_end = ''.join(random.sample(string.digits, 8))
    phoneNumber = int(phone_start + phone_end) + j
    return str(phoneNumber)


#型号状态'0:生产进件 1:场景回溯 2:切片回溯'
def getproduct_type():
    return random.choice([1,2])
    #return random.choice([1])

def getorder_status():
    order_status = random.choice([2,3,7])
    return order_status

def getproduct_id(n):
    product_id = 9000 + n
    return product_id

def getParam():
    global count, product_type
    j = 10
    rec_num = 1
    for a in range(0, rec_num):  # 定义循环次数
        start = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('开始时间：',start)
        i = 0
        count = 10 #每次插入数据条数
        param_u_ecif_cert_apply = []
        param_bs_user_info = []
        parm_u_sign_info = []
        parm_o_order_info = []
        parm_o_order_control_status = []
        while i < count:
            cert_apply_id = getcert_apply_id(j)
            client_serial_no = getcert_apply_id(j)
            company_name = create_name()
            user_id = getcust_no(j)
            sign_code = getcust_no(j)
            product_type = getproduct_type()
            mobile = getpay_appl_id(j)
            order_id = georder_id(j)
            out_order_id = getmerchant_order_no(j)
            order_status = getorder_status()
            h1 = (cert_apply_id,company_name,user_id)
            h2 = (user_id,mobile)
            h3 = (sign_code,client_serial_no,company_name)
            h4 = (out_order_id,order_id,order_status)
            h5 = (order_id)
            param_u_ecif_cert_apply.append(h1)
            param_bs_user_info.append(h2)
            parm_u_sign_info.append(h3)
            parm_o_order_info.append(h4)
            parm_o_order_control_status.append(h5)

            i += 1
            j += 1
        print("开始插入第%s批业务数据,条数为：%s" % (a + 1, count))
        sql_u_ecif_cert_apply = "INSERT INTO `bs_user_default`.`u_ecif_cert_apply`(`cert_apply_id`, `ecif_id`, `credit_code`, `company_name`, `employee_amount`, `annual_sales`, `asset`, `registered_capital`, `entpScl`, `capital_type`, `start_date`, `end_date`, `perennial`, `regi_address`, `busi_scope`, `busi_address`, `status`, `auth_letter_state`, `audit_person`, `audit_msg`, `audit_time`, `busi_lic_ocr`, `legal_front_ocr`, `legal_back_ocr`, `oper_front_ocr`, `oper_back_ocr`, `user_id`, `busi_lic_file_id`, `legal_front_file_id`, `legal_back_file_id`, `oper_front_file_id`, `oper_back_file_id`, `auth_file_id`, `verify_order_no`, `create_date`, `modify_date`, `create_userid`, `modify_userid`, `channel_no`, `apply_date`, `apply_source`, `auth_mode`) VALUES (%s, '200000000003', '200000000003', %s, 9999, 10000000.00, 100000000.00, 20000000.00, '2', '1', '20190701', '29991231', 1, '重庆市渝北区洪湖东路', '高利贷', '重庆市渝北区', '1', '0', 'zhoujian4', NULL, '2022-04-29 09:13:59', 'OCR1', 'OCR2', 'OCR3', 'OCR4', 'OCR4', %s, '50000000000000001', '50000000000000001', '50000000000000001', '50000000000000001', '50000000000000001', '50000000000000001', '50000000000000001', '2022-04-29 09:13:06', '2022-05-05 09:48:40', 50000000000000001, 50000000000000002, 'SP002', '2022-04-29 09:19:09', 'API', 0);"
        cur.executemany(sql_u_ecif_cert_apply, param_u_ecif_cert_apply)
        sql_bs_user_info = "INSERT INTO `bs_user_default`.`bs_user_info`(`user_id`, `user_name`, `password`, `mobile`, `pass_err_num`, `state`, `lock_time`, `last_login_ip`, `last_login_time`, `protocol_state`, `protocol_time`, `password_set_state`, `create_date`, `modify_date`, `create_userid`, `modify_userid`) VALUES (%s, 'zhoujian', '1234567', %s, 3, 1, '2022-04-29 09:24:55', '192.168.10.1', '2022-04-29 09:25:08', 0, '2022-04-29 09:25:14', '1', '2022-04-29 09:26:48', '2022-04-29 16:18:39', NULL, NULL);"
        cur.executemany(sql_bs_user_info, param_bs_user_info)
        sql_u_sign_info = "INSERT INTO `bs_user_default`.`u_sign_info`(`sign_code`, `client_serial_no`, `ecif_id`, `product_id`, `company_name`, `contact_mobile`, `credit_code`, `ent_org_code`, `register_time`, `eigen_code`, `login_cap`, `login_cap_currency`, `reality_cap`, `reality_cap_currency`, `total_liab`, `total_asset`, `operat_income`, `financier_quota`, `staff_num`, `report_file_id`, `area_code`, `area_address`, `address`, `comment`, `reject_resons`, `cust_type_code`, `trade_type_det_code`, `ent_type_code`, `jg_type_code`, `jg_genre_code`, `scale_ent`, `economic_type_code`, `cif_type`, `detail_type_code`, `enterprise_type_code`, `ownership_type_code`, `trade`, `sign_contract_no`, `sign_contract_id`, `sign_time`, `sign_status`, `open_acct_type`, `cust_manager`, `create_userid`, `modify_userid`, `create_date`, `modify_date`, `channel_no`, `apply_source`, `back_url`, `update_times`, `ebill_business`, `lower_type`, `product_type`, `regist_date`, `regist_time`, `verify_userid`, `verify_username`, `verify_status`) VALUES (%s, %s, 10001, '3002', %s,'15810886005', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '11111', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', NULL, NULL, NULL, NULL, '2022-04-29 09:44:10', '2022-05-05 10:00:58', 'SP002', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0');"
        cur.executemany(sql_u_sign_info, parm_u_sign_info)
        conn.commit()
        sql_o_order_info = "INSERT INTO `bs_middle_factor`.`o_order_info`(`out_order_id`, `order_id`, `merchant_no`, `product_id`, `rule_id`, `product_src_id`, `tenant_src_id`, `channel_no`, `product_src_name`, `product_name`, `tenant_src_name`, `channel_name`, `user_id`, `phone_num`, `ecif_id`, `credit_code`, `company_name`, `receipt_no`, `bill_count`, `total_amt`, `expect_amt`, `expect_amt_before`, `trade_service_amt`, `payee_acct_no`, `payee_bank_no`, `payee_acct_name`, `payee_bank_name`, `email`, `order_status`, `sign_review_comment`, `sign_review_date`, `submit_order_date`, `apply_source`, `back_url`, `reference_no`, `comment`, `product_business_type`, `dis_pledge_date`, `dis_pledge`, `is_first_trade`, `loan_days`, `loan_rate`, `loan_limit_date`, `loan_date_begin`, `loan_date_end`, `quota_occupy_serial_no`, `business_no`, `target_id`, `complete_date`, `create_date`, `modify_date`, `create_userid`, `modify_userid`) VALUES (%s, %s, '1000000003', '3002', NULL, '3002', '3002', 'SP002', '釜山暖宫贴1', '釜山暖宫贴1', '釜山暖宫贴', NULL, '500000000000000017', '15810886003', '100000000001', '100000000001', '盛大传奇1', NULL, 1, 8000.00, 10000.00, NULL, NULL, '1000000000000000000', '100000000001', 'cq', 'fmbank', NULL, %s, '俺是山大王', NULL, '2022-04-29 09:57:37', 'API', NULL, NULL, '交易成功', '0', NULL, '0', '0', NULL, NULL, NULL, NULL, NULL, '10000000000000000001', NULL, NULL, '2022-04-29 09:58:27', '2022-04-29 09:59:55', '2022-05-05 10:49:36', NULL, NULL);"
        sq_o_order_control_status = "INSERT INTO `bs_middle_factor`.`o_order_control_status`(`order_id`, `risk_status`, `pledge_status`, `sign_status`, `busi_review_status`, `pre_incoming_status`, `incoming_status`, `ifs_upload_status`, `sign_contract_status`, `abs_sign_contract_status`, `loan_status`, `repayment_plan_status`, `risk_comment`, `pledge_comment`, `sign_comment`, `busi_review_comment`, `pre_incoming_comment`, `incoming_comment`, `ifs_upload_comment`, `sign_contract_comment`, `abs_sign_contract_comment`, `loan_comment`, `repayment_plan_comment`, `risk_date`, `pledge_date`, `sign_date`, `busi_review_date`, `pre_incoming_date`, `incoming_date`, `ifs_upload_date`, `sign_contract_date`, `abs_sign_contract_date`, `loan_date`, `repayment_plan_date`, `create_date`, `modify_date`, `create_userid`, `modify_userid`) VALUES (%s, '01', '00', '02', '02', '00', '00', '00', '01', '00', '02', '00', '风控校验通过', NULL, '签收完成', NULL, NULL, NULL, NULL, '富民合同签订-签订完成', NULL, '放款-放款完成', NULL, '2022-03-04 16:26:03', NULL, '2022-03-04 16:32:01', '2022-03-04 15:42:16', NULL, NULL, NULL, '2022-03-04 16:28:12', NULL, '2022-03-04 18:48:05', NULL, '2022-03-04 15:41:08', '2022-04-25 16:14:41', NULL, NULL);"
        cur1.executemany(sql_o_order_info, parm_o_order_info)
        cur1.executemany(sq_o_order_control_status, parm_o_order_control_status)
        conn1.commit()
        end = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('结束时间：', end + '\n')
    print('本轮脚本共插入数据：%s条'%(count*rec_num))



if __name__=='__main__':
    getParam()


