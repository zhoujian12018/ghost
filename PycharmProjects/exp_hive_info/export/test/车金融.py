import hashlib
import random
import time
import pymysql
import string
import datetime, json
from export.test.person_name import create_name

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
def getcreate_user_id(n):
    snCount = 1000000001 + n
    return "%d" % (int(snCount))


# 用户申请id
def getcontent(n):
    head = "CIOT"
    macCount = 70000001 + n
    HguId = {'CIOT': head + '-' + str(macCount)}
    HguId = json.dumps(HguId)
    return HguId


# 修改人id
def getjob_id(n):
    macCount = 100000001 + n
    return macCount


# 修改人id
def getbatch_id(n):
    macCount = 200000001 + n
    return macCount


# 修改人id
def getplan_id(n):
    macCount = 300000001 + n
    return macCount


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


# 随机生成本年度时间（）
def generate_random_datetime_within_current_year():
    # 获取当前时间
    now = datetime.datetime.now()
    current_year = now.year

    # 定义本年度的第一天
    start_of_year = datetime.datetime(current_year, 1, 1)

    # 计算从年初到当前时间的总秒数
    total_seconds = int((now - start_of_year).total_seconds())

    # 随机选择一个秒数偏移量
    random_seconds = random.randint(0, total_seconds)

    # 生成随机日期时间
    random_datetime = start_of_year + datetime.timedelta(seconds=random_seconds)

    return random_datetime.strftime("%Y-%m-%d %H:%M:%S")


# 根据输入参数取MD5
def getMd5data(data, n):
    try:
        data_incre = int(data) + n
        data = str(data_incre).encode("utf8")
        b = hashlib.md5(data).hexdigest()
        return b
    except Exception as e:
        print(e)


# 随机手机号
def gettel():
    try:
        num_start = ['134', '135', '136', '137', '138', '139', '150', '151', '152', '158', '159', '157', '182', '187',
                     '188', '147', '130', '131', '132', '155', '156', '185', '186', '133', '153', '180', '189', '170',
                     '171', '173', '177', '175', '178', '176', '198', '148', '166', '146', '199']
        phone_start = random.choice(num_start)
        phone_end = ''.join(random.sample(string.digits, 8))
        phoneNumber = phone_start + phone_end
        return str(phoneNumber)
    except Exception as e:
        print(e)


def getid_car_no(j):
    idcard = 500234199404045471 + j
    return  str(idcard)

def getParam():
    global count
    # sql = 'select max(id) from risk_spartan.es_record;' #查询自增id
    # cur.execute(sql)
    # j = cur.fetchone()[0]
    j = 0
    rec_num = 200
    for a in range(0, rec_num):  # 定义循环次数
        start = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('开始时间：', start)
        i = 0
        count = 5000  # 每次插入数据条数
        param_tmk_job = []
        param_loan_apply = []
        param_fund_apply = []
        param_ued_user_journey_api = []
        param_hive_ued_user_journey_api_d = []
        while i < count:
            job_id = getjob_id(j)
            batch_id = getbatch_id(j)
            plan_id = getplan_id(j)
            id_card_md5 = getMd5data("500234199404045471", j)
            mt_cust_name = create_name()
            product_no = random.choice(["8010110256", "CFGENERAL", "020805001", "XWR", "020805002"])
            phone = gettel()
            intention_status = random.choice(["1", "2"])
            receive_time = generate_random_datetime_within_current_year()
            create_date = generate_random_datetime_within_current_year()
            modify_date = create_date
            last_call_time = generate_random_datetime_within_current_year()
            first_call_time = last_call_time
            cue_id = job_id
            cust_name = mt_cust_name
            cust_no = getjob_id(j)
            id_car_no = getid_car_no(j)
            loan_apply_no = getjob_id(j)
            apply_no = getjob_id(j)
            loan_order_no = getplan_id(j)
            loan_system_order_no = loan_order_no
            loan_bill_id = loan_order_no
            completion_time = generate_random_datetime_within_current_year()
            data_id = getplan_id(j)
            crowd_id = job_id
            expand_info = json.dumps({"regist_time": "2025-07-22 10:50:03","loan_apply_time": "2025-07-22 10:50:03"})

            h_tmk_job = (
            job_id, batch_id, plan_id, mt_cust_name, id_card_md5, product_no, phone, intention_status, receive_time,
            create_date, modify_date, last_call_time, first_call_time)
            h_loan_apply = (create_date, modify_date, cue_id, cust_name, cust_no, id_car_no, loan_apply_no)
            h_fund_apply = (create_date, modify_date,apply_no, cue_id,loan_apply_no,loan_order_no, loan_system_order_no, loan_bill_id, completion_time)
            if product_no == "8010110256":
                h_ued_user_journey_api = (data_id, crowd_id, id_card_md5,create_date,modify_date)
                param_ued_user_journey_api.append(h_ued_user_journey_api)
            if product_no == "020805001":
                h_hive_ued_user_journey_api_d = (data_id, crowd_id, id_card_md5, expand_info, create_date, modify_date)
                param_hive_ued_user_journey_api_d.append(h_hive_ued_user_journey_api_d)
            param_tmk_job.append(h_tmk_job)
            param_loan_apply.append(h_loan_apply)
            param_fund_apply.append(h_fund_apply)
            i += 1
            j += 1

        print("开始插入第%s批数据,条数为：%s" % (a + 1, count))
        sql_tmk_job = "INSERT INTO pluton_helios.tmk_job (job_id, batch_id, plan_id, sale_id, sale_name, sale_org_id, mt_cust_id, mt_cust_name, id_card_md5, scene_no, scene_name, product_name, product_no, cust_link, phone, intention_status, job_status, job_type, receive_status, receive_time, priority, call_status, intention_degree, intention_comment, call_cust_exp, create_user_id, modify_user_id, create_date, modify_date, submit_time, last_call_time, last_remark, delay_data, data_date, discard_reason, is_click_outbound, call_node, job_status_res, intention_already, last_call_type, first_call_time, real_call_status, comment, phone_status, data_source, follow_up_type, follow_up_status, follow_up_next_time, clue_apply_type, pre_sale_id, is_public_pool, icc_total_number, is_intention_public_pool) VALUES(%s, %s, %s, 'test', '唔渡悼1', '1', '632f0077b5d6b1ba11ffaa523328e611', %s, %s, '02', '意向外呼-已授信未用信', '测试', %s, '100', %s,%s, 4, 1, 1, %s, 9999, 1, 1, 0, 1, '1', '213', %s, %s, '2023-04-23 11:03:05', %s, '测试', '1', '2025-02-02', 'reason', 0, 1, 5, 1, 0, %s, 1, '说明', 0, 1, 1, 1, '2025-01-01 12:12:12', '1', '1', 0, 0, 0);"
        cur.executemany(sql_tmk_job, param_tmk_job)
        sql_loan_apply = "INSERT INTO flood.loan_apply (create_date, create_user, modify_date, modify_user, app_channel_no, business_code, channel_no, cue_id, cust_name, cust_no, id_car_no, leads_no, loan_amount, loan_apply_no, loan_apply_stage, mobile, platform_id, platform_leads_no, platform_merchant_no, source_ip, source_platform, sub_loan_apply_state, traffic_platform, channel_code, card_bind_apply_no, completion_time, gateway_channel, sign_channel_product_code, repay_channel_product_code, early_settle_rate, guarantee_co_code, disbursement_card_no, loan_mode) VALUES(%s, 'system', %s, 'system', NULL, 'FMD-YXD-CZXF', 'none', %s, %s, %s, %s, '8224175222539685', NULL, %s, 'PRE_CREDIT', '13500335678', 'none', '12175583231367547631533738118334', '7080001000001848', '127.0.0.1', 'IOS', 'PRE_CREDIT_SUCCESS', 'XINGHE_LENDASSIST_CARFIN', NULL, NULL, NULL, 'YIBAO2', 'YIBAO_S001_01_06', 'YIBAO2_D001_01_04', 0.0000, 'YXDS0000003', NULL, 'FLOW');"
        cur.executemany(sql_loan_apply, param_loan_apply)
        sql_fund_apply = "INSERT INTO flood.fund_apply (create_date, create_user, modify_date, modify_user, apply_no, cue_id, invoke_status, loan_apply_no, sub_loan_apply_state, error_code, error_message, fund_number, loan_order_no, loan_system_order_no, last_call_time, loan_bill_id, completion_time, operator_id, fund_type) VALUES(%s, 'system', %s, 'system', %s, %s, NULL,%s, 'FUND_SUCCESS', '', '', 3, %s, %s, '2025-07-11 17:16:37', %s,%s, NULL, NULL);"
        cur.executemany(sql_fund_apply,param_fund_apply)
        if len(param_ued_user_journey_api) > 0:
            sql_ued_user_journey_api = "INSERT INTO fmrealtimedb.ued_user_journey_api(data_id, crowd_id, product_id, id_card_md5, mobile_number, member_id, member_name, preference_score, expand_info, create_user, create_date, modify_user, modify_date)VALUES(%s,%s, '8010110256',%s, '13812650015', '', '', 52.00,'', NULL,%s, NULL, %s);"
            cur.executemany(sql_ued_user_journey_api, param_ued_user_journey_api)
        if len(param_hive_ued_user_journey_api_d) >0:

            sql_hive_ued_user_journey_api_d = "INSERT INTO fmrealtimedb.hive_ued_user_journey_api_d(data_id, crowd_id, product_id, id_card_md5, mobile_number, member_id, member_name, preference_score, expand_info, create_user, create_date, modify_user, modify_date) VALUES(%s, %s, '020805001', %s, '11752225397', '1122', '1122', 85.00, %s, NULL, %s, NULL, %s);"
            cur.executemany(sql_hive_ued_user_journey_api_d, param_hive_ued_user_journey_api_d)
        conn.commit()
        end = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('结束时间：', end + '\n')
        time.sleep(1)
    print('本轮脚本共插入数据：%s条, update数据：%s条, delete数据：%s条' % (count * rec_num, rec_num, rec_num))


if __name__ == '__main__':
    getParam()
