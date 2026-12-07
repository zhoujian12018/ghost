import random
import time
import pymysql
import string
from datetime import datetime, timedelta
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
    macCount = 90063801 + n
    HguId = head + '-'  + str(macCount)
    return HguId

#修改人id
def getmodify_user_id(n):
    macCount = 100000001 + n
    return macCount

def getrecord_id(n):
    record = 169 + n
    return str(record)

# 流水号
def getbiz_no(n):
    rs = 100010169 + n
    gp = str(rs)
    return gp

#接口人id
def getinterface_id(n):
    rs = 100070015 + n
    gp =  str(rs)
    return gp

# 产品编号
def gettel_no(n):
    num_start = ['134', '135', '136', '137', '138', '139', '150', '151', '152', '158', '159', '157', '182', '187',
              '188', '147', '130', '131', '132', '155', '156', '185', '186', '133', '153', '180', '189', '170',
                  '171', '173', '177', '175', '178', '176', '198', '148', '166', '146', '199']
    phone_start = random.choice(num_start)
    phone_end = ''.join(random.sample(string.digits, 8))
    phoneNumber = phone_start + phone_end
    return str(phoneNumber)

# 创建时间
def getmodify_date():
    time_now = datetime.datetime.now()
    j = random.randint(1,500)
    time_info = (time_now + datetime.timedelta(days=-j)).strftime('%Y-%m-%d %H:%M:%S')
    return time_info


def generate_hour_strings(a):
    # 获取今天的日期
    today = datetime.now().date() + timedelta(days=-a)

    # 创建一个起始时间点
    start_time = datetime.combine(today, datetime.min.time())

    # 创建一个空列表来存储时间字符串
    hour_strings = []

    # 遍历一天中的每个小时
    for hour in range(24):
        # 格式化时间字符串
        time_string = start_time.strftime('%Y-%m-%d %H:%M:%S')
        hour_strings.append(time_string)

        # 增加一个小时
        start_time += timedelta(hours=1)

    return hour_strings

#是否被删除
def getis_delete():
    return random.choice([1,0])

def getproduct_no():
    return random.choice(['ZCZQ008','ZCZQFM01','ZCZQ002','CIOT-700002'])

def remove_chars(s, chars_to_remove):
    # 创建一个翻译表，将要删除的字符映射为空字符
    translation_table = str.maketrans('', '', chars_to_remove)

    # 使用 translate 方法应用翻译表
    result = s.translate(translation_table)

    return result

def getParam():
    # sql = 'select max(id) from riskportal.datasource_records_b;' #查询自增id
    # cur.execute(sql)
    # j = cur.fetchone()[0]
    global count, i
    j = 0
    rec_num = 10
    for a in range(0,rec_num): #定义循环次数
        start = (datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('开始时间：',start)
        i = 0
        count = 5000 #每次插入数据条数
        param = []
        param_acct_loan_finance_record = []
        param_switch_loan_apply_order = []
        while i < count:
            LOAN_ORDER_NO = getbiz_no(j)
            LOAN_APPLY_NO = getbiz_no(j)
            CREATION_TIME_list = generate_hour_strings(0)
            CREATION_TIME = CREATION_TIME_list[10]
            UPDATE_TIME = CREATION_TIME
            record_id = getrecord_id(j)
            request_id = getrecord_id(j)
            in_trade_id = request_id
            loan_order_no = getbiz_no(j)
            order_loan_apply_no = getbiz_no(j)
            create_date = CREATION_TIME
            modify_date = CREATION_TIME
            str_info = "-: "
            finish_time = remove_chars(CREATION_TIME, str_info) + '.000'
            h = (LOAN_ORDER_NO,LOAN_APPLY_NO,CREATION_TIME,UPDATE_TIME)
            h_acct_loan_finance_record = (record_id,LOAN_APPLY_NO,CREATION_TIME,UPDATE_TIME)
            h_switch_loan_apply_order = (request_id,in_trade_id,loan_order_no,order_loan_apply_no,finish_time,create_date, modify_date)
            i += 1
            j += 1
            param.append(h)
            param_acct_loan_finance_record.append(h_acct_loan_finance_record)
            param_switch_loan_apply_order.append(h_switch_loan_apply_order)
        print("开始插入第%s批数据,网关条数为：%s" % (a + 1, count))
        sql_insert = "INSERT INTO pluton_order.acct_loan_apply_info (UUID, pay_appl_id, pay_confirm_id, pay_reservation_id, ORDER_TYPE, busi_code, account_channel, confirm_flag, completion_time, notify_third_addr, inner_trade_third_callback_addr, merchant_no, LOAN_ORDER_NO, LOAN_APPLY_NO, USER_ACCOUNT_ID, USER_ACCOUNT_NAME, LOAN_AMOUNT, HAND_AMOUNT, REPAYMENT_WAY, CURRENCY, LOAN_APPLY_DATE, LOAN_START_DATE, LOAN_END_DATE, PERIOD, PRODUCT_TYPE_ONE, PRODUCT_TYPE_TWO, PRODUCT_TYPE_THREE, LOAN_STATUS, error_code, error_msg, OA_TYPE, IRR, EXTENSION_FIELD_ONE, EXTENSION_FIELD_TWO, EXTENSION_FIELD_THREE, EXTENSION_FIELD_FOUR, EXTENSION_FIELD_FIVE, CREATION_TIME, UPDATE_TIME, LOAN_PURPOSE, industry, IN_TRADE_NO, FIRST_REPAYMENT_DATE, REPAY_DAY, ACCOUNTING_ID, DD_NO, LOAN_NO, BOOKED_BILL_ID, PAY_SERIAL_NUMBER, RISK_ID, risk_msg, goods_name, REMARK, BUSINESS_ACCOUNT, order_no, CALLBACK_TOPIC, file_ext_info, callback_type, inner_trade_callback_addr, source_application_type, is_farming, farm_loan_type, is_farmer, loan_type, loan_subtype, multi_core_support, abs_pack_date, abs_unpack_date, abs_selled_date, abs_buyback_date, operatetion_type, abs_contract_no, abs_out_account_no, abs_buyback_account_no, trusted_code, abs_build_date, is_trilateral, loan_mark, extra_info, send_status, risk_completion_busi_date) VALUES('b1b450c60be84c41b0d5de1520891455', '2000000000015', '10007', '1', 0, 'JYJK-TYB-XF', '2', '1', '2024-07-25 10:29:35', '1', '1', '8808001011111452', %s,  %s, '33833341', '吴靶吓2', 30000.0000, 9000.0000, 'ACPI', '1', '2023-02-12', '2023-02-06', '2024-02-06', 2, '202011101012410141210001', '202011101012410141210001', '202203211911230195100084', 501, '504', '征信异常', 1, 12.500000, '2', '1', '1', '1', '1', %s,  %s, '99', '1', 'xxx', '2023-03-10', 10, '1', '1', '1', '1', '1', '16022022031840910000002', '1', '1', '1', 1, '2000000000074', '1', '1', '1', '1', '1', '1', '1', '1', '1', '1', '1', '2023-02-06 00:00:00', '2023-02-06 00:00:00', '2023-02-06 00:00:00', '2023-02-06 00:00:00', '1', '1', '1', '1', '1', '2023-03-07 09:00:00', '1', '1', '1', '1', NULL);"
        sql_acct_loan_finance_record = "INSERT INTO pluton_order.acct_loan_finance_record (record_id, loan_apply_no, channel_no, channel_name, account_no, account_name, account_phone, account_id_card_type, account_id_card, account_type, account_bank_name, account_bank_short_name, account_bank_no, priority, fund_proportion, fund_amount, fund_trade_req_no, finance_status, finance_msg, create_user_id, modify_user_id, create_date, modify_date, fund_fail_code, fund_fail_msg, fund_channel_req_no, fund_trade_resp_no, fund_ch_resp_completion_time, union_loan_apply_no) VALUES(%s, %s, '1', '1', '2', '1', '1', '1', '1', '1', '1', '1', '1', 1, '1', 1.00, '1', 'S', '1', 1, NULL, %s, %s, NULL, NULL, NULL, NULL, NULL, NULL);"
        sqll_switch_loan_apply_order = "INSERT INTO pluton_switch.switch_loan_apply_order (request_id, source, in_trade_id, credit_in_trade_id, platform_merchant_no, product_code, product_name, loan_order_no, cust_no, cust_name, id_card_type, id_card_no, mobile, order_loan_apply_no, state, apply_amount, customer_rate, loan_term, repayment_mode, apply_time, finish_time, lock_state, create_user, modify_user, create_date, modify_date) VALUES(%s, '1', %s, '1', '1', 'JYJK-TYB-XF', 'xxx', %s, '1', '1', '1', '1', '1',%s, '1', 1.0000, 1.0000, 1, '1', '20240726090745.000', %s, 1, '2', NULL, %s, %s);"
        cur.executemany(sql_insert, param)
        cur.executemany(sql_acct_loan_finance_record, param_acct_loan_finance_record)
        cur.executemany(sqll_switch_loan_apply_order, param_switch_loan_apply_order)

        conn.commit()
        end = (datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('结束时间：', end + '\n')
        time.sleep(0.5)
    print('本轮脚本共插入数据：%s条, update数据：%s条, delete数据：%s条'%(count*rec_num,rec_num,rec_num))


if __name__=='__main__':

    getParam()



