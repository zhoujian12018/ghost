import random
import time
import pymysql
import datetime

# 连接数据库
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


def generate_random_datetime_within_current_year():
    """
    随机生成本年度时间
    """
    now = datetime.datetime.now()
    current_year = now.year
    start_of_year = datetime.datetime(current_year, 1, 1)
    total_seconds = int((now - start_of_year).total_seconds())
    random_seconds = random.randint(0, total_seconds)
    random_datetime = start_of_year + datetime.timedelta(seconds=random_seconds)
    return random_datetime.strftime("%Y-%m-%d %H:%M:%S")


def get_param():
    """
    主逻辑函数 - 优化版
    """
    global count
    count = 0
    rec_num = 20  # 外层循环次数
    j = 1  # 用于生成唯一ID的计数器
    k = 1  # 批次号计数器

    # 预定义 SQL 语句
    sql_mt_plan_reach_config = "INSERT INTO pluton_baldr.mt_plan_reach_config(plan_id, reach_channel, abtest_status, reach_rule, create_user_id, modify_user_id, create_date, modify_date) VALUES(%s, %s, 1, '{}', 'test2', NULL, %s, %s);"
    sql_mt_wecom_strategy = "INSERT INTO pluton_baldr.mt_wecom_strategy (plan_id, strategy_id, strategy_name, account_manager, temp_content, send_way, need_status, strategy_status, is_deleted, create_user_id, modify_user_id, create_date, modify_date, manager_added_time) VALUES(%s, %s, '2', '', '', %s, 0, 2, 1, 'ming01', 'mingxiangjun', %s, %s, 0);"
    sql_mt_reach_batch = "INSERT INTO pluton_baldr.mt_reach_batch(batch_id, plan_id, batch_date, batch_type, batch_status, batch_param, result_detail, create_user_id, modify_user_id, create_date, modify_date) VALUES(%s, %s, %s, 1, 5, '', NULL, NULL, NULL, %s, %s);"
    sql_mt_reach_job = "INSERT INTO pluton_baldr.mt_reach_job(job_id, batch_id, plan_id, mt_cust_id, job_type, conditional_exp, reach_channel, reach_status, scene_no, scene_name, product_name, product_no, record_id, real_time_type, retry_flag, retry_count, retry_time, reach_code, ext_info, pre_job_id, create_user_id, modify_user_id, create_date, modify_date, old_record_id, group_num, group_name) VALUES( %s, %s, %s, '6296be7b56a8121c69a619fcd1674f22', 2, '3', %s, 'S', '01', '场景01', '优享贷', '8010110157', %s, 0, 0, NULL, NULL, '', '', '', NULL, NULL, %s, %s, '', %s, 'name17');"
    sql_pbs_result_202003 = "INSERT INTO pbs.pbs_result_202506(request_id, reqno, msg_id, error_code, error_msg, app_id, touser_id, create_date, create_userid, modify_date, modify_userid, sys_id, temp_id, svc_id, chan_id, sence_id, temp_content, trans_no, res_context, req_content, temp_title, temp_bak01, temp_bak02, temp_bak03, submit_date, send_date, finish_date, product_no, fail_code, fail_msg, msg_length, msg_count, send_telphone, operator, cron_job, sp_account, temp_bak04, temp_bak05, temp_bak06) VALUES(%s, 'req1576117012322', %s, %s, '999987', NULL, 'dart0007@126.com', '2019-12-12 10:21:21', '', '2024-09-20 11:05:43', '', '100008', 'EMAIL0001',%s, 'SCRM2', '111', '', 'PBS20191212102111332828', '', '', '富民银行0001', NULL, NULL, NULL, %s, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);"
    sql_rc_gw_market_sms = "INSERT INTO pluton_baldr.rc_gw_market_sms(request_id, job_id, batch_id, phone, sms_template_id, service_channel_no, sms_template_var, sms_content, trigger_way, status, result_code, result_reason, detail_sync, send_time, receive_detail_time, create_user_id, modify_user_id, create_date, modify_date) VALUES(%s, %s, %s, '15660000017', 'M1G_100029_200', 'EMP', '', NULL, 2, 'S', '000000', '受理成功', 0, NULL, NULL, NULL, NULL, '2024-09-08 18:20:29', '2024-09-20 17:36:14');"
    sql_rc_gw_wecom_push = "INSERT INTO pluton_baldr.rc_gw_wecom_push(request_id, plan_id, strategy_id, job_id, batch_id, phone, union_id, push_template, push_type, push_content, user_group, server_serial_no, status, out_result_code, out_result_reason, detail_sync, create_user_id, modify_user_id, create_date, modify_date) VALUES( %s, %s, %s, %s, %s, '15105281003', '2', 'SCRMTESTE001', 1, '了解详情，拒收请回复R', '', '2025052818552708882', 'P', '000000', '受理成功', 1, NULL, NULL, '2025-05-30 15:14:07', '2025-06-04 15:43:33');"
    sql_scrm_ext_send_user_text_record = "INSERT INTO entwechat_scrm.scrm_ext_send_user_text_record (id,app_id, source_id, create_time, update_time, is_deleted, create_by, update_by, source, union_id, mobile, user_id, dept_id, dept_name, content, is_add_new, send_user_id, send_content, is_success, send_result) VALUES( %s,'20', %s, '2025-05-30 16:15:05', '2025-05-30 11:15:05', 0, NULL, NULL, 'supernova-message', '1', '18580830313', 'CuiBin', NULL, NULL, '这是一条企微测试短信---！如误收。请忽略！！', NULL, 'CuiBin', '这是一条企微测试短信---！如误收。请忽略！！', 1, '发送提醒成功');"
    sql_scrm_sop_mission_template = "INSERT INTO entwechat_scrm.scrm_sop_mission_template (id, source_id, app_id, create_time, name, `type`, content, enabled, start_time, end_time, goal_quantity, target_customer_search_type, target_customer_search_condition, target_customer_quantity, publish_status, status, branch_id, selected_dept_user, update_time, is_deleted, category) VALUES(%s, %s, '1', '2023-12-29 11:18:57', '1229测试', 'group-send', '测试', 1, '2023-12-29 00:00:00', '2023-12-30 00:00:00', 0, 'select', '', 24, 'published', 'end', NULL, '', '2023-12-29 11:25:34', 0, NULL);"
    sql_scrm_sop_mission = "INSERT INTO entwechat_scrm.scrm_sop_mission (id,sop_mission_template_id, msg_id, create_time, app_id, name, wx_user_id, `type`, status, start_time, end_time, finish_time, ignore_time, ongoing_quantity, goal_quantity, update_time, is_deleted, content, read_status, shoot, group_send_finish, category) VALUES(%s,%s, '4000036', '2025-06-04 14:06:53', '1', '群发消息', 'LiuZhongXuan', 'group-send', 'not-finish', '2022-02-23 12:00:00', '2022-02-24 00:00:00', NULL, NULL, 0, 17, '2025-06-03 09:37:52', 0, '1111111', 'read', 0, 1, NULL);"

    # 初始化参数列表
    param_mt_plan_reach_config = []
    param_mt_wecom_strategy = []
    param_mt_reach_batch = []
    param_mt_reach_job = []
    param_rc_gw_market_sms = []
    param_pbs_result_202003 = []
    param_rc_gw_wecom_push = []
    param_scrm_ext_send_user_text_record = []
    param_scrm_sop_mission_template = []
    param_scrm_sop_mission = []

    for a in range(rec_num):
        start = datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S')
        print(f'开始时间：{start}, 第 {a + 1}/{rec_num} 轮')

        plan_id = 10000001 + a
        strategy_id = 560000001 + a
        send_way = random.choice(['1', '2'])
        reach_channel = random.choice(['3', '8'])
        create_date = generate_random_datetime_within_current_year()

        # 1. 插入 mt_plan_reach_config
        param_mt_plan_reach_config.append((plan_id, reach_channel, create_date, create_date))

        # 2. 插入 mt_wecom_strategy (如果 reach_channel == '8')
        if reach_channel == '8':
            param_mt_wecom_strategy.append((plan_id, strategy_id, send_way, create_date, create_date))

        # 3. 处理批次和作业
        for b in range(200):
            batch_id = 60000000 + k
            group_num = 90000001 + k
            batch_date = generate_random_datetime_within_current_year()

            # 3.1 插入 mt_reach_batch
            param_mt_reach_batch.append((batch_id, plan_id, batch_date, batch_date, batch_date))

            # 3.2 处理作业
            for c in range(4000):
                job_id = 30000000001 + j
                request_id = 700000001 + j
                error_code = random.choice(['000001', '000000', '999995'])
                record_id = job_id
                msg_id = request_id
                source_id = msg_id
                svc_id = 'PBS_SMS_PUSH' if reach_channel == '3' else 'PBS_SCRM2_PUSH'
                scrm_ext_send_user_text_record_id = j
                sop_mission_template_id = scrm_ext_send_user_text_record_id
                submit_date = generate_random_datetime_within_current_year()
                create_date_job = generate_random_datetime_within_current_year()

                # 准备数据
                param_mt_reach_job.append(
                    (job_id, batch_id, plan_id, reach_channel, record_id, create_date_job, create_date_job, group_num))
                param_pbs_result_202003.append((request_id, msg_id, error_code, svc_id, submit_date))

                if reach_channel == '3':
                    param_rc_gw_market_sms.append((request_id, job_id, batch_id))
                elif reach_channel == '8':
                    param_rc_gw_wecom_push.append((request_id, plan_id, strategy_id, job_id, batch_id))
                    if send_way == '1':
                        param_scrm_ext_send_user_text_record.append((scrm_ext_send_user_text_record_id, source_id))
                    elif send_way == '2':
                        param_scrm_sop_mission_template.append((scrm_ext_send_user_text_record_id, source_id))
                        param_scrm_sop_mission.append((scrm_ext_send_user_text_record_id, sop_mission_template_id))

                j += 1

            k += 1

        # 批量插入所有数据
        cur.executemany(sql_mt_plan_reach_config, param_mt_plan_reach_config)
        if param_mt_wecom_strategy:
            cur.executemany(sql_mt_wecom_strategy, param_mt_wecom_strategy)
        cur.executemany(sql_mt_reach_batch, param_mt_reach_batch)
        cur.executemany(sql_mt_reach_job, param_mt_reach_job)
        # 如果需要使用 pbs_result，取消注释下面这行
        # cur.executemany(sql_pbs_result_202003, param_pbs_result_202003)

        if reach_channel == '3':
            cur.executemany(sql_rc_gw_market_sms, param_rc_gw_market_sms)
        elif reach_channel == '8':
            cur.executemany(sql_rc_gw_wecom_push, param_rc_gw_wecom_push)
            if send_way == '1':
                cur.executemany(sql_scrm_ext_send_user_text_record, param_scrm_ext_send_user_text_record)
            elif send_way == '2':
                cur.executemany(sql_scrm_sop_mission_template, param_scrm_sop_mission_template)
                cur.executemany(sql_scrm_sop_mission, param_scrm_sop_mission)

        # 清空列表，准备下一轮
        param_mt_plan_reach_config.clear()
        param_mt_wecom_strategy.clear()
        param_mt_reach_batch.clear()
        param_mt_reach_job.clear()
        param_pbs_result_202003.clear()
        param_rc_gw_market_sms.clear()
        param_rc_gw_wecom_push.clear()
        param_scrm_ext_send_user_text_record.clear()
        param_scrm_sop_mission_template.clear()
        param_scrm_sop_mission.clear()

        # 每轮提交一次
        conn.commit()
        end = datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S')
        print(f'结束时间：{end}\n')

    print(f'本轮脚本共插入数据：{count} 条')


if __name__ == '__main__':
    get_param()

    # 关闭连接
    conn.close()