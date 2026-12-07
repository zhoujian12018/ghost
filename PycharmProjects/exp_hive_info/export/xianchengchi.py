import random
import time
import pymysql
import string
import datetime
import hashlib
from concurrent.futures import ThreadPoolExecutor
# 连接数据库
# conn = pymysql.connect(
#     host='10.1.76.106',
#     port=3306,
#     user='root',
#     password='Cqm4ycPb',
#     db='pbs',
#     charset='utf8'
# )
conn = pymysql.connect(
    host='10.1.48.203',
    port=3306,
    user='root',
    password='Jtv4NE1l',
    db='pbs',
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
    macCount = 80000001 + n
    return str(macCount)

# 批次号
def getcustomer_id(n):
    rs = 80000000 + n
    gp = str(rs)
    return gp

#风控系统内部生成的唯一编号
def getpartner_id(n):
    rs = 80000000001 + n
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
    request_id = 800000001 + n
    return  str(request_id)

def getgroup_num(n):
    group_num = 80000001 + n
    return str(group_num)

def geterror_code():
    return random.choice(['000001','000000','999995'])

def getParam():
    global count, product_type
    j = 3000000001
    k = 1
    rec_num = 300
    for a in range(0, rec_num):  # 定义循环次数
        start = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('开始时间：',start)
        param_mt_plan_reach_config = []

        plan_id = getuser_id(a)
        h_mt_plan_reach_config = (plan_id,)
        param_mt_plan_reach_config.append(h_mt_plan_reach_config)
        sql_mt_plan_reach_config = "INSERT INTO pluton_baldr.mt_plan_reach_config(plan_id, reach_channel, abtest_status, reach_rule, create_user_id, modify_user_id, create_date, modify_date)VALUES(%s, 3, 1, '{}', 'test2', NULL, '2023-03-27 19:25:05', '2024-09-19 17:20:28');"
        cur.executemany(sql_mt_plan_reach_config, param_mt_plan_reach_config)
        conn.commit()
        param_mt_reach_batch = []
        param_mt_reach_job = []
        param_rc_gw_market_sms = []
        param_pbs_result_202003 = []
        batch_id = getcustomer_id(k)
        group_num = getgroup_num(k)
        h_mt_reach_batch = (batch_id, plan_id)
        param_mt_reach_batch.append(h_mt_reach_batch)
        sql_mt_reach_batch = "INSERT INTO pluton_baldr.mt_reach_batch(batch_id, plan_id, batch_date, batch_type, batch_status, batch_param, result_detail, create_user_id, modify_user_id, create_date, modify_date)VALUES(%s, %s, '2024-09-19 00:00:03', 1, 5, '', NULL, NULL, NULL, '2024-08-27 15:15:45', '2024-09-23 10:44:40');"
        cur.executemany(sql_mt_reach_batch, param_mt_reach_batch)
        conn.commit()
        for c in range(0,3000):
            job_id = getpartner_id(j)
            request_id = getrequest_id(j)
            error_code = geterror_code()
            record_id = j
            h_mt_reach_job = (job_id,batch_id,plan_id,record_id,group_num)
            h_c_gw_market_sms = (request_id,job_id,batch_id)
            h_pbs_result_202003 = (request_id,error_code)

            param_mt_reach_job.append(h_mt_reach_job)
            param_rc_gw_market_sms.append(h_c_gw_market_sms)
            param_pbs_result_202003.append(h_pbs_result_202003)
            j +=1
        sql_mt_reach_job = "INSERT INTO pluton_baldr.mt_reach_job(job_id, batch_id, plan_id, mt_cust_id, job_type, conditional_exp, reach_channel, reach_status, scene_no, scene_name, product_name, product_no, record_id, real_time_type, retry_flag, retry_count, retry_time, reach_code, ext_info, pre_job_id, create_user_id, modify_user_id, create_date, modify_date, old_record_id, group_num, group_name)VALUES( %s, %s, %s, '6296be7b56a8121c69a619fcd1674f22', 2, '3', 1, 'S', '01', '场景01', '优享贷', '8010110157', %s, 0, 0, NULL, NULL, '', '', '', NULL, NULL, '2024-07-20 23:59:59', '2024-09-24 11:22:02', '', %s, 'name17');"
        sql_rc_gw_market_sms = "INSERT INTO pluton_baldr.rc_gw_market_sms(request_id, job_id, batch_id, phone, sms_template_id, service_channel_no, sms_template_var, sms_content, trigger_way, status, result_code, result_reason, detail_sync, send_time, receive_detail_time, create_user_id, modify_user_id, create_date, modify_date)VALUES(%s, %s, %s, '15660000017', 'M1G_100029_200', 'EMP', '', NULL, 2, 'S', '000000', '受理成功', 0, NULL, NULL, NULL, NULL, '2024-09-08 18:20:29', '2024-09-20 17:36:14');"
        sql_pbs_result_202003 = "INSERT INTO pbs.pbs_result_202003(request_id, reqno, msg_id, error_code, error_msg, app_id, touser_id, create_date, create_userid, modify_date, modify_userid, sys_id, temp_id, svc_id, chan_id, sence_id, temp_content, trans_no, res_context, req_content, temp_title, temp_bak01, temp_bak02, temp_bak03, submit_date, send_date, finish_date, product_no, fail_code, fail_msg, msg_length, msg_count, send_telphone, operator, cron_job, sp_account, temp_bak04, temp_bak05, temp_bak06) VALUES(%s, 'req1576117012322', NULL, %s, '999987', NULL, 'dart0007@126.com', '2019-12-12 10:21:21', '', '2024-09-20 11:05:43', '', '100008', 'EMAIL0001', 'PBS_SMS_PUSH', 'EMAIL', '111', '', 'PBS20191212102111332828', '', '', '富民银行0001', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);"

        cur.executemany(sql_mt_reach_job, param_mt_reach_job)
        cur.executemany(sql_rc_gw_market_sms, param_rc_gw_market_sms)
        cur.executemany(sql_pbs_result_202003, param_pbs_result_202003)

        conn.commit()
        k += 1

        end = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('结束时间：', end + '\n')
    # print('本轮脚本共插入数据：%s条'%(count*rec_num))



if __name__=='__main__':
    getParam()

