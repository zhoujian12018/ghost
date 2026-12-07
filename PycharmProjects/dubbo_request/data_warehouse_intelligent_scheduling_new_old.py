# -*- coding:utf-8 -*-
'''
'''

import logging.config
import os

from config import configs
import ArangodbConnect_new as ArangodbConnectx
import datetime
import time
from pyhdfs import HdfsClient
import traceback
import requests
from multiprocessing import Process
import json
import contextlib
import re
import ast
import multiprocessing
import date_util
from multiprocessing import Pool

# 读取日志配置文件内容
logging.config.fileConfig('logging.conf')

# 创建一个日志器logger
logger = logging.getLogger('dwis')
logger_dingding = logging.getLogger('dingding')
logger_hdfs = logging.getLogger('hdfs')

# 配置文件
config_file_path = 'config_new.py'


# 输出日志
def echo_log(log_content):
    '''

    :param log_content:
    :return:
    '''
    # logger.error("echo_log 输出日志 开始 ...")
    log_str = """{"appName":"smart_schedule","body":{"msg":"%s"},"env":"prod","hostName":"","timestamp":%d}""" \
              % (log_content, int(round(time.time() * 1000)))

    logger_dingding.error(log_str)
    # logger.error("echo_log 输出日志 结束 ...")


# 获取最新的配置文件信息
def get_new_config_content(configs_key_name):
    try:
        # 读取文件
        with open(config_file_path, "r+", encoding="utf8") as s:
            config_content = s.read()
            zhushi_list = re.findall("#.*", config_content)
            for zhushi_listx in zhushi_list:
                config_content = config_content.replace(zhushi_listx, "")
            config_content = config_content.replace("'", "\"").replace("configs = ", "")
            config_dict = json.loads(config_content)
        if configs_key_name in config_dict.keys():
            value = config_dict[configs_key_name]
        else:
            raise Exception("配置文件中未找到此key:%s" % configs_key_name)
        return value
    except Exception as e:
        logger.info("获取配置文件抛出异常，错误信息为: %s" % str(e))
        echo_log("获取配置文件抛出异常，错误信息为: %s" % str(e))


# 查找任务个数是否达到任务数阈值
def check_can_continue_add_task():
    task_num_threshold = get_new_config_content("task_num_threshold")
    hql_workflow_collection_name = get_new_config_content("hql_workflow_collection_name")
    now_date = datetime.datetime.now().strftime('%Y-%m-%d')
    # 查找当前正在跑批的流个数
    select_running_task_info_aql = """
    FOR v IN %s
        FILTER v.run_status == "not_run" && v.run_date == "%s"
        RETURN v
    """ % (hql_workflow_collection_name, str(now_date))

    logger.info("select_running_task_info_aql is %s" % select_running_task_info_aql)

    running_task_info = ArangodbConnect.execute_all(select_running_task_info_aql)
    running_task_num = len(running_task_info)

    logger.info("task_num_threshold is %d" % task_num_threshold)
    logger.info("running_task_num is %d" % running_task_num)

    if task_num_threshold > running_task_num:
        return True
    else:
        return False


# 暂停任务
def check_is_suspend(ArangodbConnect, content):
    basic_config_collection_name = get_new_config_content("basic_config_collection_name")
    loop_is_suspend_second = get_new_config_content("loop_is_suspend_second")
    while True:
        # 查询程序执行状态
        select_status_aql = """
            FOR result IN %s
                return result.status
            """ % basic_config_collection_name

        status_info = ArangodbConnect.execute_all(select_status_aql)

        if len(status_info) != 0:
            run_status = status_info[0]
        else:
            run_status = "run"

        # 判断是否达到任务阈值
        if run_status == "run" and check_can_continue_add_task():
            break

        logger.info("%s 暂停状态或者任务个数达到阈值,暂停加入任务，等待%d秒" % (content, loop_is_suspend_second))
        time.sleep(loop_is_suspend_second)


submit_job_url = get_new_config_content("submit_job_url")


# 写入 hdfs 日志文件
def write_hdfs_log(log_content):
    # 写入 hdfs 的日志文件名字
    hdfs_log_name = "data_warehouse_intelligent_scheduling_hdfs_%s.log" % (
        str(datetime.datetime.now().strftime('%Y-%m-%d')))

    with open(hdfs_log_name, "a+") as f:
        log_content = "[%s] %s \n" % (datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S'), log_content)
        f.write(log_content.lstrip())


# 根据路径返回表名
def change_path(path):
    '''

    :param path:
    :return:
    '''
    if "nameservice1" in path:
        path = path.split("nameservice1/")[1].replace("/", "_").split(".")[0]
    else:
        path = path.replace("/", "", 1).replace("/", "_").split(".")[0]
    return path


# 根据 hql 路径 获取 table_name
def get_table_name_by_hql_path(to_hql):
    '''

    :param to_hql:
    :return:
    '''
    actionName_dict = to_hql.split("/")
    actionName = actionName_dict[len(actionName_dict) - 1]
    table_name = actionName.split(".")[0]
    return table_name


# 记录此脚本成功或失败 执行成功多少个，失败多少个
def reckon_script_result(content):
    '''

    :param content:内容
    :return:
    '''
    select_hql_workflow_succeeded_count_aql = """
    FOR result IN %s
        FILTER result.run_status == "SUCCEEDED" && result.run_date == "%s"
        return result
    """ % (hql_workflow_collection_name, now_date)

    logger.info(
        "select_hql_workflow_succeeded_count_aql is %s" % select_hql_workflow_succeeded_count_aql)

    hql_workflow_succeeded_count_info = ArangodbConnect.execute_all(
        select_hql_workflow_succeeded_count_aql)

    hql_workflow_succeeded_count = len(hql_workflow_succeeded_count_info)

    select_hql_workflow_failed_count_aql = """
    FOR result IN %s
        FILTER result.run_status == "FAILED" && result.run_date == "%s"
        return result
    """ % (hql_workflow_collection_name, now_date)

    logger.info("select_hql_workflow_failed_count_aql is %s" % select_hql_workflow_failed_count_aql)

    hql_workflow_failed_count_info = ArangodbConnect.execute_all(
        select_hql_workflow_failed_count_aql)

    hql_workflow_failed_count = len(hql_workflow_failed_count_info)

    content += "成功了 %d 个;失败了 %d 个" % (hql_workflow_succeeded_count, hql_workflow_failed_count)
    return content


# 创建workflow
def add_workflow(to_hql, now_date, yesterday_date, ArangodbConnect, filter_hql_str,
                 execution_schedule, retry_count=0):
    '''

    :param to_hql:
    :param now_date:
    :param yesterday_date:
    :param ArangodbConnect:
    :param filter_hql_str:
    :param execution_schedule:
    :return:
    '''

    try:
        # 判断是否到达今日不再等待执行的时间
        is_need_keep_wait_implement_status = is_need_keep_wait_implement(now_date)
        if is_need_keep_wait_implement_status:
            logger.info("循环 加流 add_workflow 超过今日不再继续等待时间，return")
            return
        # document_collection 名字
        document_collection_name = get_new_config_content("document_collection_name")
        # edge_collection 名字
        edge_collection_name = get_new_config_content("edge_collection_name")
        # 记录加入流的 collection 名字
        hql_workflow_collection_name = get_new_config_content("hql_workflow_collection_name")

        table_namew = get_table_name_by_hql_path(to_hql)
        logger.info("table_namew is %s" % table_namew)
        # 查找是否有 OK 文件 如果有则不需要加入流。
        table_namew_dict = table_namew.split(".")

        is_ok_file_have_status = True

        # 判断此脚本是否在此 start_time 应该跑（日，月，周）
        is_need_run_status = check_need_run(now_date, execution_schedule)

        if table_namew_dict[0] != "dv" and table_namew_dict[0] != "DV":

            # 获取现在时间 存入arango流记录（加流时间，结束时间）
            now_time = datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S')
            # 可以加入流队列 在加入流之前，把此条记录加到 hql_workflow 记录里面
            insert_hql_workflow_aql = '''
            INSERT { hql_name: "%s", workflow_name: "%s",run_date:"%s",
            "run_status": "not_run","workflow_id":"","type": "hql","execution_schedule":"%s","retry_count":%d,"add_time":"%s","end_time":"%s"} 
                INTO %s
            ''' % (to_hql, change_path(to_hql), now_date, execution_schedule, retry_count, now_time, now_time, hql_workflow_collection_name)

            logger.info("insert_hql_workflow_aql is %s" % insert_hql_workflow_aql)

            ArangodbConnect.execute_all(insert_hql_workflow_aql)

            # 如果不是需要过滤的脚本，则加流
            if filter_hql_str not in to_hql:
                if is_need_run_status:
                    is_ok_file_have_status = check_ok_file_is_have_by_hql_path(to_hql)
                    if not is_ok_file_have_status:
                        logger.info("%s OK 文件不存在，需加入流" % table_namew)

                        # 调用 oozie 需要的参数
                        properties = get_new_config_content("properties")
                        # 新增流的时候需要用到的参数

                        workflow_params = get_new_config_content("workflow_params")

                        workflow_params["appName"] = change_path(to_hql)

                        logger.info("appName is %s" % change_path(to_hql))

                        to_hql_dictx = to_hql.split("/")

                        to_hql_replace = to_hql_dictx[0] + "//" + to_hql_dictx[2]

                        script = to_hql.replace(to_hql_replace, "")

                        workflow_params["wfPad"]["des"]["script"] = script

                        workflow_params["wfPad"]["des"]["actionName"] = get_table_name_by_hql_path(to_hql)
                        workflow_params["wfPad"]["des"]["params"] = ["load_dat=" + yesterday_date]
                        workflow_params["wfPad"]["des"]["params"].append(
                            "load_dat_5d=" + str(date_util.get_day_of_day(-5)))
                        workflow_params["wfPad"]["des"]["params"].append(
                            "load_dat_10d=" + str(date_util.get_day_of_day(-10)))
                        workflow_params["wfPad"]["des"]["params"].append(
                            "load_dat_1m=" + str(date_util.get_today_month(-1)))
                        workflow_params["wfPad"]["des"]["params"].append(
                            "load_dat_3m=" + str(date_util.get_today_month(-3)))
                        workflow_params["wfPad"]["des"]["params"].append(
                            "load_dat_6m=" + str(date_util.get_today_month(-6)))
                        workflow_params["wfPad"]["des"]["params"].append(
                            "load_dat_1y=" + str(date_util.get_today_month(-12)))
                        workflow_params["wfPad"]["des"]["params"].append(
                            "load_dat_2y=" + str(date_util.get_today_month(-24)))

                        # 请求 submit_job_url 地址提交任务
                        submit_job_post_data = {}
                        submit_job_post_data["workflowModel"] = json.dumps(workflow_params)
                        submit_job_post_data["properties"] = json.dumps(properties)

                        headers = {'Content-Type': 'application/json'}

                        submit_job_result = requests.post(submit_job_url, headers=headers,
                                                          data=json.dumps(submit_job_post_data))
                        workflow_id = submit_job_result.text

                        logger.info("workflow_id is %s" % workflow_id)
                        if "oozie-oozi-W" not in workflow_id:
                            workflow_id = ""

                        # 修改此流的 workflow_id
                        update_workflow_id_aql = """
                           FOR result IN %s
                               FILTER result.workflow_name == "%s" && result.run_status == "not_run" && result.run_date == "%s"
                               UPDATE result
                                 WITH { workflow_id: "%s" }
                                 IN %s
                           """ % (hql_workflow_collection_name, change_path(to_hql), now_date, workflow_id,
                                  hql_workflow_collection_name)

                        logger.info("update_workflow_id_aql is %s" % update_workflow_id_aql)

                        ArangodbConnect.execute_all(update_workflow_id_aql)
                    else:
                        logger.info("%s OK 文件存在，勿需加入流" % table_namew)
                else:
                    logger.info("%s 是今日不需要跑，勿需加入流" % table_namew)
            else:
                logger.info("%s 是过滤文件，勿需加入流" % table_namew)
        else:
            logger.info("%s 是dv层 文件，勿需加入流" % table_namew)

        if filter_hql_str not in to_hql:
            # 获取 workflow 状态。
            if not is_need_run_status:
                workflow_status = "SUCCEEDED"
            else:
                if is_ok_file_have_status:
                    workflow_status = "SUCCEEDED"
                else:
                    workflow_status = "FAILED"
        else:
            workflow_status = "SUCCEEDED"
        logger.info("workflow_status is %s" % workflow_status)

        if workflow_status == "SUCCEEDED":
            status = "execution_success"
            content = "%s 执行成功;" % (to_hql.replace("hdfs://nameservice1", ""))

            # 修改流的状态
            # 获取现在时间 存入arango流记录（加流时间，结束时间）
            now_time = datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S')
            if not is_need_run_status:
                update_workflow_status_aql = """
                FOR result IN %s
                    FILTER result.workflow_name == "%s" && result.run_status == "not_run" && result.run_date == "%s" 
                    UPDATE result
                      WITH { run_status: "%s", is_schedule_not_run: "true", end_time: "%s"}
                      IN %s
                    """ % (hql_workflow_collection_name, change_path(to_hql), now_date, workflow_status, now_time,
                           hql_workflow_collection_name)
            else:
                update_workflow_status_aql = """
                FOR result IN %s
                    FILTER result.workflow_name == "%s" && result.run_status == "not_run" && result.run_date == "%s" 
                    UPDATE result
                      WITH { run_status: "%s", end_time: "%s" }
                      IN %s
                    """ % (hql_workflow_collection_name, change_path(to_hql), now_date, workflow_status, now_time,
                           hql_workflow_collection_name)

            logger.info("update_workflow_status_aql is %s" % update_workflow_status_aql)

            ArangodbConnect.execute_all(update_workflow_status_aql)

            if filter_hql_str not in to_hql:
                # 如果在此周期应该跑，则打成功失败的日志，如果不应该跑，则输出不应该跑的是多少个
                if is_need_run_status:
                    content = reckon_script_result(content)
                else:
                    select_hql_workflow_not_run_with_schedule_count_aql = """
                    FOR result IN %s
                        FILTER result.run_date == "%s" && result.is_schedule_not_run == "true"
                        return result
                    """ % (hql_workflow_collection_name, now_date)

                    logger.info(
                        "select_hql_workflow_not_run_with_schedule_count_aql is %s" % select_hql_workflow_not_run_with_schedule_count_aql)

                    hql_workflow_not_run_with_schedule_count_info = ArangodbConnect.execute_all(
                        select_hql_workflow_not_run_with_schedule_count_aql)

                    hql_workflow_not_run_with_schedule_count = len(hql_workflow_not_run_with_schedule_count_info)

                    content += "此脚本因为周期问题不应该跑，且截至当前因为周期问题不应该跑的脚本个数为 %d 个。" % (
                        hql_workflow_not_run_with_schedule_count)
                write_hdfs_log(content)

            # 查找 from_hql 含有 to_hql 的 document,循环其 from_hql, 如果都执行过，则修改状态为  execution_success
            select_from_hql_to_change_status_aql = """
            FOR result IN %s
                FILTER result.from_hql like "%%%s%%" && result.status == "unexecuted"
                return result
            """ % (document_collection_name, to_hql)

            logger.info("select_from_hql_to_change_status_aql is %s" % select_from_hql_to_change_status_aql)

            from_hql_to_change_status_info = ArangodbConnect.execute_all(select_from_hql_to_change_status_aql)

            for from_hql_to_change_status_infox in from_hql_to_change_status_info:
                _keye = from_hql_to_change_status_infox["_key"]
                from_hql = from_hql_to_change_status_infox["from_hql"]
                from_hql_dict = from_hql.split(",")

                is_change_status = True

                for from_hql in from_hql_dict:

                    if filter_hql_str in from_hql:
                        continue

                    # 查找此 from_hql 是否有流，且是否跑成功。
                    select_hql_workflow_by_from_hql_aql = """
                    FOR result IN %s
                        FILTER result.hql_name == "%s" && result.run_date == "%s" 
                        && (result.run_status == "SUCCEEDED" || result.run_status == "FAILED")
                        return result
                    """ % (hql_workflow_collection_name, from_hql, now_date)

                    logger.info("select_hql_workflow_by_from_hql_aql is %s" % select_hql_workflow_by_from_hql_aql)

                    hql_workflow_by_from_hql_info = ArangodbConnect.execute_all(select_hql_workflow_by_from_hql_aql)

                    if len(hql_workflow_by_from_hql_info) == 0:
                        is_change_status = False
                        break

                if is_change_status:
                    # 修改 document 的状态为 execution_success。
                    update_status_to_execution_success_aql = """                        
                    UPDATE { _key: "%s" }
                      WITH { status: "execution_success" }
                      IN %s
                    """ % (_keye, document_collection_name)

                    logger.info(
                        "update_status_to_execution_success_aql is %s" % update_status_to_execution_success_aql)

                    ArangodbConnect.execute_all(update_status_to_execution_success_aql)

            # 查找 to_hql 包含 to_hql 的，查看其 to_hql 的流是否都跑完，
            # 如果有outbound，修改其状态为 unexecuted,如果没有则修改为 execution_success 或 execution_failure
            select_to_hql_to_change_status_aql = """
            FOR result IN %s
                FILTER result.to_hql like "%%%s%%"
                return result
            """ % (document_collection_name, to_hql)

            logger.info("select_to_hql_to_change_status_aql is %s" % select_to_hql_to_change_status_aql)

            to_hql_to_change_status_info = ArangodbConnect.execute_all(select_to_hql_to_change_status_aql)

            for to_hql_to_change_status_infox in to_hql_to_change_status_info:
                _idr = to_hql_to_change_status_infox["_id"]
                _keyr = to_hql_to_change_status_infox["_key"]
                to_hqlr = to_hql_to_change_status_infox["to_hql"]
                to_hql_dict = to_hqlr.split(",")

                is_change_status = True

                # 判断是否有  outbound 且 outbound 的 to_hql 不包含 for_init .
                select_document_outbound_status_aql = """
                with %s for c in 1..1 outbound '%s' %s
                    filter c._key != "%s"
                    return c
                """ % (document_collection_name, _idr, edge_collection_name, _keyr)

                document_outbound_status_info = ArangodbConnect.execute_all(select_document_outbound_status_aql)
                if len(document_outbound_status_info) != 0:
                    status = "unexecuted"

                logger.info("status is %s" % status)

                for to_hqlt in to_hql_dict:
                    if filter_hql_str in to_hqlt:
                        continue

                    # 查找此 to_hql 是否有流，且是否跑成功。
                    select_hql_workflow_by_to_hql_aql = """
                    FOR result IN %s
                        FILTER result.workflow_name == "%s" && result.run_date == "%s" 
                        return result
                    """ % (hql_workflow_collection_name, change_path(to_hqlt), now_date)

                    logger.info("select_hql_workflow_by_to_hql_aql is %s" % select_hql_workflow_by_to_hql_aql)

                    hql_workflow_by_to_hql_info = ArangodbConnect.execute_all(select_hql_workflow_by_to_hql_aql)

                    if len(hql_workflow_by_to_hql_info) == 0:
                        is_change_status = False
                        break
                    else:
                        for hql_workflow_by_to_hql_infox in hql_workflow_by_to_hql_info:
                            run_status = hql_workflow_by_to_hql_infox["run_status"]
                            if run_status == "FAILED":
                                status = "execution_failure"
                            elif run_status == "not_run":
                                is_change_status = False
                            break

                if is_change_status:
                    # 修改 document 的状态。
                    update_status_aql = """
                    UPDATE { _key: "%s" }
                      WITH { status: "%s" }
                      IN %s
                    """ % (_keyr, status, document_collection_name)

                    logger.info("update_status_aql is %s" % update_status_aql)

                    ArangodbConnect.execute_all(update_status_aql)
    except Exception as e:
        if "unique constraint violated" not in str(e):
            logger.info("抛出异常: %s " % str(e))
            logger.info(traceback.format_exc())
            echo_log("抛出异常，错误信息为: %s" % str(e))


# 执行 sqoop sh 文件
def implement_sqoop_sh_file(sh_file_path, ArangodbConnect, now_date, category="sqoop", retry_count=0,  condition=""):
    '''
    :param retry_count:
    :param sh_file_path:
    :param ArangodbConnect:
    :param now_date:
    :param category: 层级 如 load cdm
    :param condition: 类型  condition:是满足条件需要跑的类型，如果是此类型，则不需要再跑load
    :return:
    '''
    try:
        # 判断是否到达今日不再等待执行的时间
        is_need_keep_wait_implement_status = is_need_keep_wait_implement(now_date)
        if is_need_keep_wait_implement_status:
            logger.info("循环 加流 sqoop 超过今日不再继续等待时间，return")
            return
        # 记录加入流的 collection 名字
        hql_workflow_collection_name = get_new_config_content("hql_workflow_collection_name")

        # 调用 oozie 需要的参数
        properties = get_new_config_content("properties")

        if category == "sqoop":
            logging.info("sqoop  retry_count %d" % retry_count)
            logging.info("sqoop  sh_file_path %s" % sh_file_path)
            workflow_params = get_new_config_content("sqoop_workflow_params")
            workflow_params["appName"] = change_path(sh_file_path)
            workflow_params["wfPad"]["type"] = "sqoop"
            workflow_params["wfPad"]["des"]["actionName"] = get_table_name_by_hql_path(sh_file_path)

            client_pyhdfs = get_pyhdfs()
            # 读取 sh 内容传过去执行
            with contextlib.closing(client_pyhdfs.open(sh_file_path)) as f:
                command = f.read().decode()

            # 替换时间变量
            # command = command.replace("${load_dat}", "2019-10-10")
            command = command.replace("${load_dat}", yesterday_date)
            command_list = command.split("--")
            arguments = []
            i = 0
            for command_listx in command_list:
                command_listx = command_listx.strip()
                if i != 0:
                    command_listxx = command_listx.split(" ")
                    k = 0
                    for command_listxxx in command_listxx:
                        if k == 0:
                            command_listxxx = "--" + command_listxxx
                        if command_listxxx != "":
                            arguments.append(command_listxxx.replace("\"", ""))
                        # 如果是where,则不拆分开
                        if command_listxxx.lower() == "--where":
                            command_listxxxx = command_listx.split(" ", 1)[1]
                            arguments.append(command_listxxxx.replace("\"", ""))
                            break
                        k += 1
                else:
                    command_listx = command_listx.replace("sqoop", "").strip()
                    arguments.append(command_listx)
                i += 1

            logging.info("sqoop arguments is %s" % arguments)
            workflow_params["wfPad"]["des"]["arguments"] = arguments
        else:
            # 新增流的时候需要用到的参数
            workflow_params = get_new_config_content("workflow_params")

            workflow_params["appName"] = change_path(sh_file_path)

            logger.info("appName is %s" % change_path(sh_file_path))

            workflow_params["wfPad"]["type"] = "hive2"

            if category == "load":
                # load的重试机制暂时不在oozie那边开启
                workflow_params["wfPad"]["des"]["retryMax"] = '0'
                workflow_params["wfPad"]["des"]["retryInterval"] = '0'

            workflow_params["wfPad"]["des"]["script"] = sh_file_path

            workflow_params["wfPad"]["des"]["actionName"] = get_table_name_by_hql_path(sh_file_path)

            # workflow_params["wfPad"]["des"]["params"] = ["load_dat=2019-10-10"]
            workflow_params["wfPad"]["des"]["params"] = ["load_dat=" + yesterday_date]
            workflow_params["wfPad"]["des"]["params"].append("load_dat_5d=" + str(date_util.get_day_of_day(-5)))
            workflow_params["wfPad"]["des"]["params"].append("load_dat_10d=" + str(date_util.get_day_of_day(-10)))
            workflow_params["wfPad"]["des"]["params"].append("load_dat_1m=" + str(date_util.get_today_month(-1)))
            workflow_params["wfPad"]["des"]["params"].append("load_dat_3m=" + str(date_util.get_today_month(-3)))
            workflow_params["wfPad"]["des"]["params"].append("load_dat_6m=" + str(date_util.get_today_month(-6)))
            workflow_params["wfPad"]["des"]["params"].append("load_dat_1y=" + str(date_util.get_today_month(-12)))
            workflow_params["wfPad"]["des"]["params"].append("load_dat_2y=" + str(date_util.get_today_month(-24)))

        # 请求 submit_job_url 地址提交任务
        submit_job_post_data = {}
        submit_job_post_data["workflowModel"] = json.dumps(workflow_params)
        submit_job_post_data["properties"] = json.dumps(properties)
        logger.info("submit_job_post_data is %s" % json.dumps(submit_job_post_data))

        # 判断是否加入流
        select_hql_workflow_aql = """
            FOR result IN %s
                FILTER result.hql_name == "%s" && result.run_date == "%s"                                
                return result
            """ % (hql_workflow_collection_name, sh_file_path, now_date)

        logger.info("select_hql_workflow_aql is %s" % select_hql_workflow_aql)

        hql_workflow_info = ArangodbConnect.execute_all(select_hql_workflow_aql)

        if len(hql_workflow_info) == 0:
            # 获取现在时间 存入arango流记录（加流时间，结束时间）
            now_time = datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S')
            # 可以加入流队列 在加入流之前，把此条记录加到 hql_workflow 记录里面
            insert_hql_workflow_with_sqoop_aql = '''
                INSERT { hql_name: "%s", workflow_name: "%s",run_date:"%s",
                "run_status": "not_run","workflow_id":"", "type": "%s","execution_schedule":"[1]"
                ,"condition":"%s","retry_count":%d,"add_time":"%s","end_time":"%s"} 
                    INTO %s
                ''' % (sh_file_path, change_path(sh_file_path), now_date, category,
                       condition, retry_count,  now_time, now_time, hql_workflow_collection_name)

            logger.info("insert_hql_workflow_with_sqoop_aql is %s" % insert_hql_workflow_with_sqoop_aql)

            ArangodbConnect.execute_all(insert_hql_workflow_with_sqoop_aql)

            headers = {'Content-Type': 'application/json'}

            submit_job_result = requests.post(submit_job_url, headers=headers, data=json.dumps(submit_job_post_data))
            workflow_id = submit_job_result.text

            logger.info("workflow_id is %s" % workflow_id)
            if "oozie-oozi-W" not in workflow_id:
                workflow_id = ""

            # 修改此流的 workflow_id
            update_workflow_id_with_sqoop_aql = """
               FOR result IN %s
                   FILTER result.workflow_name == "%s" && result.run_status == "not_run" && result.run_date == "%s"
                   UPDATE result
                     WITH { workflow_id: "%s" }
                     IN %s
               """ % (hql_workflow_collection_name, change_path(sh_file_path), now_date, workflow_id,
                      hql_workflow_collection_name)

            logger.info("update_workflow_id_with_sqoop_aql is %s" % update_workflow_id_with_sqoop_aql)

            ArangodbConnect.execute_all(update_workflow_id_with_sqoop_aql)

    except Exception as e:
        if "unique constraint violated" not in str(e):
            logger.info("抛出异常: %s " % str(e))
            logger.info(traceback.format_exc())
            echo_log("抛出异常，错误信息为: %s" % str(e))


# 用jar 包 执行 xml
def add_workflow_with_xml(xml_directory, now_date, ArangodbConnect, retry_count=0):
    '''

    :param xml_directory: xml 路径
    :param now_date:
    :param ArangodbConnect:
    :return:
    '''

    try:
        # 判断是否到达今日不再等待执行的时间
        is_need_keep_wait_implement_status = is_need_keep_wait_implement(now_date)
        if is_need_keep_wait_implement_status:
            logger.info("循环 加流 xml 超过今日不再继续等待时间，return")
            return
        # 记录加入流的 collection 名字
        hql_workflow_collection_name = get_new_config_content("hql_workflow_collection_name")

        # 获取现在时间 存入arango流记录（加流时间，结束时间）
        now_time = datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S')

        # 可以加入流队列 在加入流之前，把此条记录加到 hql_workflow 记录里面
        insert_hql_workflow_aql = '''
            INSERT { hql_name: "%s", workflow_name: "%s",run_date:"%s",
            "run_status": "not_run","workflow_id":"","type": "xml","execution_schedule":"[1]","retry_count":%d,"add_time":"%s","end_time":"%s"} 
                INTO %s
            ''' % (xml_directory, change_path(xml_directory), now_date, retry_count, now_time, now_time, hql_workflow_collection_name)

        logger.info("insert_hql_workflow_aql is %s" % insert_hql_workflow_aql)

        ArangodbConnect.execute_all(insert_hql_workflow_aql)

        # 调用 oozie 需要的参数
        properties = get_new_config_content("properties")
        workflow_params = {"workFlowPath": xml_directory}

        submit_job_post_data = {}
        submit_job_post_data["workflowModel"] = json.dumps(workflow_params)
        submit_job_post_data["properties"] = json.dumps(properties)

        logger.info("submit_job_post_data_xml is %s" % json.dumps(submit_job_post_data))

        headers = {'Content-Type': 'application/json'}
        submit_job_num = 0
        while True:

            submit_job_result = requests.post(submit_job_url, headers=headers,
                                              data=json.dumps(submit_job_post_data))

            workflow_id = submit_job_result.text

            logger.info("workflow_id is %s" % workflow_id)
            if "oozie-oozi-W" in workflow_id:
                break
            if submit_job_num == 2:
                raise Exception("异常：workflow_id 错误")
            submit_job_num += 1
            time.sleep(5)

        # 修改此流的 workflow_id
        update_workflow_id_aql = """
           FOR result IN %s
               FILTER result.workflow_name == "%s" && result.run_status == "not_run" && result.run_date == "%s"
               UPDATE result
                 WITH { workflow_id: "%s" }
                 IN %s
           """ % (hql_workflow_collection_name, change_path(xml_directory), now_date, workflow_id,
                  hql_workflow_collection_name)

        logger.info("update_workflow_id_aql is %s" % update_workflow_id_aql)

        ArangodbConnect.execute_all(update_workflow_id_aql)

        # while True:
        #     # 调用 jar 包 获取 workflow 状态。
        #     # 获取流状态
        #     get_job_status_url = get_new_config_content("get_job_status_url")
        #     get_job_status_url += "?jobId=" + workflow_id
        #
        #     headers = {'Content-Type': 'application/x-www-form-urlencoded'}
        #
        #     get_job_status_result = requests.post(get_job_status_url, headers=headers)
        #     workflow_status = get_job_status_result.text
        #     logger.info("workflow_status is %s" % workflow_status)
        #     if "Action does not exist" in workflow_status:
        #         workflow_status = "RUNNING"
        #     # 根据 workflow 状态，修改对应的document的状态。
        #     if workflow_status == "RUNNING" or workflow_status == "PREP":
        #         get_workflow_status_second = get_new_config_content("get_workflow_status_second")
        #         logger.info("休息 %d 秒去获取流状态" % get_workflow_status_second)
        #         time.sleep(get_workflow_status_second)
        #     else:
        #         if workflow_status == "SUCCEEDED":
        #             workflow_statusx = "SUCCEEDED"
        #             content = "xml文件 %s 执行成功;" % (xml_directory)
        #         else:
        #             workflow_statusx = "FAILED"
        #             content = "xml文件 %s 执行失败;" % (xml_directory)
        #
        #         update_workflow_status_aql = """
        #         FOR result IN %s
        #             FILTER result.workflow_name == "%s" && result.run_status == "not_run" && result.run_date == "%s"
        #             UPDATE result
        #               WITH { run_status: "%s" }
        #               IN %s
        #             """ % (hql_workflow_collection_name, change_path(xml_directory), now_date, workflow_statusx,
        #                    hql_workflow_collection_name)
        #
        #         logger.info("update_workflow_status_aql is %s" % update_workflow_status_aql)
        #
        #         ArangodbConnect.execute_all(update_workflow_status_aql)
        #
        #         write_hdfs_log(content)
        #         break
    except Exception as e:
        if "unique constraint violated" not in str(e):
            logger.info("抛出异常: %s " % str(e))
            logger.info(traceback.format_exc())
            echo_log("抛出异常，错误信息为: %s" % str(e))


# 获取 hdfs 连接（pyhdfs 包）
def get_pyhdfs():
    '''

    :return:
    '''
    logger.info("获取可用的pyhdfs")

    hdfs_url = get_new_config_content("hdfs_url")

    while True:
        hdfs_url_str = str(hdfs_url).replace("http://", "").replace("https://", "")
        hdfs_url = ast.literal_eval(hdfs_url_str)
        logger.info("hdfs_url is %s" % hdfs_url)
        hdfs_log_path = get_new_config_content("hdfs_log_path")
        client = HdfsClient(hosts=hdfs_url, user_name="etl")
        try:
            client.exists(hdfs_log_path)
            break
        except Exception as e:
            logger.info("没有可用的hdfs，等待60S再重试")
            logger.error("获取可用的pyhdfs发生异常 %s" % e)
            time.sleep(60)
    logger.info("hdfs_url is return %s" % hdfs_url)
    return client


# 写入hdfs
def write_hdfs(content):
    '''

    :param content:
    :return:
    '''
    hdfs_log_path = get_new_config_content("hdfs_log_path")
    # content = "[%s] %s \n" % (datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S'), content)
    content = content.encode("utf-8")
    client = get_pyhdfs()
    if client.exists(hdfs_log_path):

        client.delete(hdfs_log_path, recursive=True)
        client.create(hdfs_log_path, content)

        # overwrite = False
        # # 如果不是当天的日志，在覆盖写，否则追加
        # with contextlib.closing(client.open(hdfs_log_path)) as reader:
        #     for line in reader:
        #         if datetime.datetime.now().strftime('%Y-%m-%d') not in (line.strip()).decode("utf-8"):
        #             overwrite = True
        #         break
        # if overwrite:
        #     client.delete(hdfs_log_path, recursive=True)
        #     client.create(hdfs_log_path, content)
        # else:
        #     client.append(hdfs_log_path, content)
    else:
        client.create(hdfs_log_path, content)


def concat_hdfs_ok_file(fomat_str, hql_dir, yesterday_date, namex):
    ok_library_file_path = fomat_str % (hql_dir, yesterday_date, namex)
    return ok_library_file_path


# 通过 hql 路径查找OK文件
def check_ok_file_is_have_by_hql_path(hql_path):
    '''

    :param hql_path:
    :return:
    '''
    yesterday_date = (datetime.date.today() + datetime.timedelta(days=-1)).strftime('%Y-%m-%d')

    is_have_ok_file_status = True

    if "nameservice1/" in hql_path:
        document_info_from_full_infoq = hql_path.split("nameservice1/")[1]
    else:
        document_info_from_full_infoq = hql_path[1:]
    document_info_from_full_infoqw = document_info_from_full_infoq.split("/")
    document_info_from_full_infoqe = document_info_from_full_infoq.replace(
        "/" + document_info_from_full_infoqw[len(document_info_from_full_infoqw) - 1], "")
    document_info_from_full_infoqr = document_info_from_full_infoqe.replace("script/sql", "ctl")

    namex = document_info_from_full_infoqw[len(document_info_from_full_infoqw) - 1].split(".")

    client_py = get_pyhdfs()

    ok_file_path = get_new_config_content("ok_file_path") % (
        document_info_from_full_infoqr, str(yesterday_date), namex[0])

    logger.info("ok_file_path is %s" % ok_file_path)

    # 判断OK文件是否就在库的根目录下
    # hdfs://nameservice1/user/etl/script/sql/smart/mdl/vari_trade3_4_loan_d.hql

    ok_library = document_info_from_full_infoqw[4]
    # 需要先找到库
    if ok_library == "smart":
        ok_library = document_info_from_full_infoqw[5]
    logger.info("ok_library is %s" % ok_library)
    ok_files_path = [ok_file_path]
    ok_library = document_info_from_full_infoqw[4]
    fomat_str = "/user/etl/ctl/%s/OK/%s/%s"
    fomat_str_smart = "/user/etl/ctl/smart/%s/OK/%s/%s"
    # 需要先找到库
    if ok_library == "smart":
        ok_library = document_info_from_full_infoqw[5]
        if len(document_info_from_full_infoqw) > 7:
            len_d = len(document_info_from_full_infoqw) - 1
            hql_dir = '/'.join(document_info_from_full_infoqw[5:len_d])
            ok_library_file_path = concat_hdfs_ok_file(fomat_str, hql_dir, str(yesterday_date), namex[0])
            ok_files_path.append(ok_library_file_path)
            hql_dir = document_info_from_full_infoqw[5]
            ok_library_file_path = concat_hdfs_ok_file(fomat_str, hql_dir, str(yesterday_date), namex[0])
            ok_files_path.append(ok_library_file_path)
            ok_library_file_path = concat_hdfs_ok_file(fomat_str_smart, hql_dir, str(yesterday_date), namex[0])
            ok_files_path.append(ok_library_file_path)
            # logger.info("通过 hql 路径查找OK文件:有smart有子目录 ok_files_path is %s" % ok_files_path)
        else:
            ok_library_file_path = "/user/etl/ctl/%s/OK/%s/%s" % (ok_library, str(yesterday_date), namex[0])
            ok_files_path.append(ok_library_file_path)
            # logger.info("通过 hql 路径查找OK文件:有smart无子目录 ok_files_path is %s" % ok_files_path)
    else:
        ok_library = document_info_from_full_infoqw[4]
        if len(document_info_from_full_infoqw) > 6:
            len_d = len(document_info_from_full_infoqw) - 1
            ok_library_file_path = concat_hdfs_ok_file(fomat_str, ok_library, str(yesterday_date), namex[0])
            ok_files_path.append(ok_library_file_path)
            ok_library_file_path = concat_hdfs_ok_file(fomat_str_smart, ok_library, str(yesterday_date), namex[0])
            ok_files_path.append(ok_library_file_path)
            hql_dir = '/'.join(document_info_from_full_infoqw[4:len_d])
            ok_library_file_path = concat_hdfs_ok_file(fomat_str_smart, hql_dir, str(yesterday_date), namex[0])
            ok_files_path.append(ok_library_file_path)
            # logger.info("通过 hql 路径查找OK文件:无smart有子目录 ok_files_path is %s" % ok_files_path)
        else:
            ok_library_file_path = concat_hdfs_ok_file(fomat_str_smart, ok_library, str(yesterday_date), namex[0])
            ok_files_path.append(ok_library_file_path)
            # logger.info("通过 hql 路径查找OK文件:无smart无子目录 ok_files_path is %s" % ok_files_path)
    # ok_library_file_path = "/user/etl/ctl/%s/OK/%s/%s" % (ok_library, str(yesterday_date), namex[0])

    # logger.info("通过 hql 路径查找OK文件 结果: ok_files_path is %s" % ok_files_path)
    is_have_ok_file_status = False
    for ok_file in ok_files_path:
        if client_py.exists(ok_file):
            is_have_ok_file_status = True
    logger.info("通过 hql 路径查找OK文件 返回结果: is_have_ok_file_status is %s" % is_have_ok_file_status)
    return is_have_ok_file_status


# 判断 ok 文件是否存在
def check_ok_file_is_have(table_name, ArangodbConnect, yesterday_date, from_hql=None):
    '''

    :param table_name: cdm.xxxxxx
    :param ArangodbConnect:
    :param yesterday_date:
    :param from_hql: dv.stage 层表来推OK文件路径的
    :return:
    '''
    table_name_list = table_name.split(".")
    table_name = table_name.lower()
    library = table_name_list[0]
    logger.info("library is %s" % library)

    is_ok_file_have_status = False
    if library == "dv" or library == "DV":
        # 判断是否是DV层的表，然后判断是否跑流成功，如果没有则修改状态为 not_complete。
        # 如果是 sat 层的 dv 表，先判断正常的OK文件路径是否存在，如果不存在，则找总的OK文件
        if "dv.sat_" in table_name:
            # 从总的血缘关系找到此脚本的全路径
            select_document_info_from_full_aql = """
            FOR result IN %s
                FILTER result._key == "%s"
                    return result.to_hql
            """ % (get_new_config_content("full_document_collection_name"), table_name)

            logger.info("select_document_info_from_full_aql is %s" % select_document_info_from_full_aql)

            document_info_from_full_info = ArangodbConnect.execute_all(select_document_info_from_full_aql)
            to_hql = ""
            is_have_ok_file_status = True
            if len(document_info_from_full_info) == 1:
                to_hql = document_info_from_full_info[0]
            if to_hql != "" and to_hql != "null" and to_hql is not None:

                to_hqlaa = to_hql.split(",")

                for to_hqlaay in to_hqlaa:

                    # 需要过滤的脚本字符串
                    filter_hql_str = get_new_config_content("filter_hql_str")
                    if filter_hql_str in to_hqlaay:
                        continue

                    is_have_ok_file_statusx = check_ok_file_is_have_by_hql_path(to_hqlaay)

                    if is_have_ok_file_statusx == False:
                        is_have_ok_file_status = False
                        break
            is_ok_file_have_status = is_have_ok_file_status
            # if not is_ok_file_have_status:
            #     if str(yesterday_date) in client.listdir(get_new_config_content("dv_ok_file_path")):
            #         # dv层的ok文件目录
            #         dv_ok_file_path = get_new_config_content("dv_ok_file_path") + str(yesterday_date)
            #
            #         for ok_file in client.listdir(dv_ok_file_path):
            #             ok_filex = ok_file.split(".")[0]
            #
            #             if ok_filex in table_name:
            #                 is_ok_file_have_status = True
            #                 break
        elif "dv.stage_" in table_name:
            # 构造 dv_stage 的 OK 文件路径。
            if from_hql != "":
                # hdfs://nameservice1/user/etl/script/sql/smart/dv/sat/fmbank/load_sat_fmbank_fm_credit_platform_credit_precredit_apply_info.hql
                from_hqlq = from_hql.replace("/sat", "/stage").replace("/std/sp", "/dv/stage")
                # 需要把 from_hqlq 里面的表名替换为table_name
                from_hqlq_list = from_hqlq.split("/")
                from_table_name = from_hqlq_list[len(from_hqlq_list) - 1]
                from_hqlq = from_hqlq.replace(from_table_name, "load_" + table_name_list[1]) + ".hql"

                logger.info("from_hqlq is %s" % from_hqlq)

                is_ok_file_have_status = check_ok_file_is_have_by_hql_path(from_hqlq)
            else:
                is_ok_file_have_status = False
    else:
        # 从总的血缘关系找到此脚本的全路径
        select_document_info_from_full_aql = """
        FOR result IN %s
            FILTER result._key == "%s"
                return result.to_hql
        """ % (get_new_config_content("full_document_collection_name"), table_name)

        logger.info("select_document_info_from_full_aql is %s" % select_document_info_from_full_aql)

        document_info_from_full_info = ArangodbConnect.execute_all(select_document_info_from_full_aql)

        is_have_ok_file_status = True

        for document_info_from_full_infox in document_info_from_full_info:

            if document_info_from_full_infox != "null" and document_info_from_full_infox is not None:
                # "hdfs://nameservice1/user/etl/script/sql/risk/extinfo_wsd_creditDebList.hql"

                document_info_from_full_infot = document_info_from_full_infox.split(",")

                for document_info_from_full_infoy in document_info_from_full_infot:

                    # 需要过滤的脚本字符串
                    filter_hql_str = get_new_config_content("filter_hql_str")
                    if filter_hql_str in document_info_from_full_infoy:
                        continue

                    is_have_ok_file_statusx = check_ok_file_is_have_by_hql_path(document_info_from_full_infoy)

                    if is_have_ok_file_statusx == False:
                        is_have_ok_file_status = False
                        break

        is_ok_file_have_status = is_have_ok_file_status
    # return True
    return is_ok_file_have_status


# 判断 python 脚本是否需要告警
def python_script_not_complete_alarm(python_script_not_complete_alarm_time_dict, now_date):
    '''

    :param python_script_not_complete_alarm_time_dict:
    :param now_date:
    :return:
    '''
    # 今天告警时间
    for python_script_not_complete_alarm_timex in python_script_not_complete_alarm_time:
        if not python_script_not_complete_alarm_time_dict[python_script_not_complete_alarm_timex]:
            now_time = datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S')
            today_alarm_time = now_date + " " + python_script_not_complete_alarm_timex
            if now_time >= today_alarm_time:
                log_content = "%s,智能调度工具未结束，时间已超过告警时间 %s，请知晓。" % (
                    str(now_date), today_alarm_time)
                echo_log(log_content)
                python_script_not_complete_alarm_time_dict[python_script_not_complete_alarm_timex] = True
    return True


# 判断是否还需要继续等待下去
def is_need_keep_wait_implement(now_date):
    '''

    :param now_date:
    :return:
    '''
    # 今天停止等待时间
    not_keep_wait_implement_time = get_new_config_content("not_keep_wait_implement_time")

    today_not_keep_wait_implement_time = now_date + " " + not_keep_wait_implement_time

    now_time = datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S')

    if now_time >= today_not_keep_wait_implement_time:
        return True
    else:
        return False


def check_resource_by_time_config(check_time_config):
    now_date = datetime.datetime.now().strftime('%Y-%m-%d')
    logger.info("now_date is %s" % now_date)
    # 获取现在时间
    now_time = datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S')
    # 判断当前时间是否在设置的时间范围内
    today_check_time_start = now_date + " " + check_time_config[0]
    logger.info("today_check_time_start is %s" % today_check_time_start)
    today_check_time_end = now_date + " " + check_time_config[1]
    logger.info("today_check_time_end is %s" % today_check_time_end)
    if now_time >= today_check_time_start and now_time <= today_check_time_end:
        return True
    return False


# 计算当前资源可以跑多少个任务
def reckon_task_count():
    '''

    :return:
    '''
    task_count = 0

    while True:
        # 查看资源是否超过设定的阈值
        get_resource_url_list = get_new_config_content("get_resource_url")
        threshold_ladder = get_new_config_content("threshold_ladder")
        for get_resource_url in get_resource_url_list:
            try:
                logger.info("get_resource_url is %s" % get_resource_url)
                resource_info = requests.get(get_resource_url, timeout=3)
                status_code = resource_info.status_code
                logger.info("获取资源使用情况状态码为 %d" % status_code)
                if status_code == 200:
                    resource_infox = json.loads(resource_info.text)

                    # 总内存
                    totalMB = resource_infox["clusterMetrics"]["totalMB"]
                    logger.info("totalMB is %d" % totalMB)
                    # 已用的内存
                    allocatedMB = resource_infox["clusterMetrics"]["allocatedMB"]
                    logger.info("allocatedMB is %d" % allocatedMB)

                    # 总核数
                    totalVirtualCores = resource_infox["clusterMetrics"]["totalVirtualCores"]
                    logger.info("totalVirtualCores is %d" % totalVirtualCores)
                    # 已用的核数
                    allocatedVirtualCores = resource_infox["clusterMetrics"]["allocatedVirtualCores"]
                    logger.info("allocatedVirtualCores is %d" % allocatedVirtualCores)

                    if totalMB != 0 and totalVirtualCores != 0:
                        # 内存 占用百分比
                        memory_usage = allocatedMB / totalMB * 100
                        logger.info("已用的内存百分比 is %f" % float(memory_usage))
                        # CPU 占用百分比
                        virtual_cores_usage = allocatedVirtualCores / totalVirtualCores * 100
                        logger.info("已用的cpu百分比 is %f" % float(virtual_cores_usage))

                        if memory_usage >= virtual_cores_usage:
                            basic_usage = memory_usage
                        else:
                            basic_usage = virtual_cores_usage
                        logger.info("basic_usage is %f" % basic_usage)

                        # 计算可以添加任务的个数
                        # 取出当前时间的资源配置情况
                        for threshold_ladder_config in threshold_ladder:
                            # 取出配置的时间段
                            threshold_ladder_time_config = threshold_ladder_config['time_config']
                            logger.info("threshold_ladder_time_config is %s" % threshold_ladder_time_config)
                            # 判断当前时间是否在所属的时间段内
                            check_time_scope_flag = check_resource_by_time_config(threshold_ladder_time_config)
                            logger.info("check_time_scope_flag is %s" % check_time_scope_flag)
                            if check_time_scope_flag:
                                # 取出配置的资源
                                threshold_ladder_resource_config = threshold_ladder_config['resouce_config']
                                logger.info("threshold_ladder_resource_config is %s" % threshold_ladder_resource_config)
                                for config_key in threshold_ladder_resource_config.keys():
                                    logger.info("config_key is %s" % config_key)
                                    if basic_usage < int(config_key):
                                        task_count = threshold_ladder_resource_config[config_key]
                                        logger.info("task_count is %s" % task_count)
                                        break
                                if task_count != 0:
                                    break
                    break
                # else:
                #     logger.info("获取资源使用情况状态码为 %d ,continue" % status_code)
                # loop_executable_document_second = get_new_config_content("loop_executable_document_second")
                # logger.info("状态码不为200 ,休息 %d 秒" % loop_executable_document_second)
                # time.sleep(loop_executable_document_second)
            except Exception as e:
                logger.info("获取资源使用情况异常为 %s,continue" % str(e))
                loop_executable_document_second = get_new_config_content("loop_executable_document_second")
                logger.info("获取yarn资源使用情况异常 ,休息 %d 秒" % loop_executable_document_second)
                time.sleep(loop_executable_document_second)
                continue
        if task_count != 0:
            break
        else:
            loop_executable_document_second = get_new_config_content("loop_executable_document_second")
            logger.info("获取资源情况时 ,休息 %d 秒" % loop_executable_document_second)
            time.sleep(loop_executable_document_second)

    logger.info("获取资源情况时 ,可加资源数 %d 个" % task_count)
    return task_count


# 判断此脚本是否需要在当前日期跑
def check_need_run(now_date, execution_schedule):
    '''

    :param now_date:
    :param execution_schedule: [1][2]
    :return:
    '''
    is_need_run_status = True
    execution_scheduleq = execution_schedule.split("]")
    execution_schedulex = execution_scheduleq[0].replace("[", "")

    # 1:天,2:星期,3:旬,4:月,5:季,6:半年,7:年，00:其他
    # 按周跑
    if execution_schedulex == "2":
        if len(execution_scheduleq) == 3:
            week_day = execution_scheduleq[1].replace("[", "")
        else:
            week_day = 1
        start_date = datetime.datetime.strptime(now_date, '%Y-%m-%d')
        week_dayx = start_date.weekday()
        if week_dayx + 1 != int(week_day):
            is_need_run_status = False
    elif execution_schedulex == "4":
        start_date_dict = now_date.split("-")
        day = start_date_dict[2]

        if len(execution_scheduleq) == 3:
            month_day = execution_scheduleq[1].replace("[", "")
        else:
            month_day = 1

        if int(day) != int(month_day):
            is_need_run_status = False

    return is_need_run_status


# 按顺序执行目录下的脚本
def handle_need_handle_directory_file(all_document_info_list, need_add_task_count, now_date, yesterday_date,
                                      ArangodbConnect, filter_hql_str):
    need_handle_directory_list = get_new_config_content("need_handle_directory_list")
    client = get_pyhdfs()
    for need_handle_directory in need_handle_directory_list:
        if client.exists(need_handle_directory):
            hdfs_path_type = client.get_file_status(need_handle_directory).type
            # 判断是文件还是目录
            # 如果是文件则直接加入流  DIRECTORY  FILE
            if hdfs_path_type == "DIRECTORY":
                # 目录，遍历下面的所有文件执行
                for root, dir, files in client.walk(need_handle_directory):
                    # root 根路径
                    # dir 下面的目录
                    # files 下面的所有文件

                    # 逻辑是如果下面还有文件夹，则继续循环文件里面的内容，
                    for file in files:
                        if root[len(root) - 1] == "/":
                            root = root[:-1]
                        need_handle_file_path = root + "/" + file
                        all_document_info_list.append(need_handle_file_path)

                        # 判断是否可以加任务
                        while need_add_task_count <= 0:
                            loop_executable_document_second = get_new_config_content(
                                "loop_executable_document_second")
                            logger.info("需要加的流个数为0 ,休息 %d 秒" % loop_executable_document_second)
                            time.sleep(loop_executable_document_second)
                            need_add_task_count = reckon_task_count()

                        check_is_suspend(ArangodbConnect, "按顺序执行目录下的脚本-文件夹")
                        p = Process(target=add_workflow,
                                    args=(need_handle_file_path, now_date, yesterday_date, ArangodbConnect,
                                          filter_hql_str, "[1]"))
                        # p = Process(target=implement_sqoop_sh_file,
                        #             args=(need_handle_file_path, ArangodbConnect, now_date, "load"))
                        p.start()
                        need_add_task_count -= 1

            elif hdfs_path_type == "FILE":
                all_document_info_list.append(need_handle_directory)

                # 判断是否可以加任务
                while need_add_task_count <= 0:
                    loop_executable_document_second = get_new_config_content(
                        "loop_executable_document_second")
                    logger.info("需要加的流个数为0 ,休息 %d 秒" % loop_executable_document_second)
                    time.sleep(loop_executable_document_second)
                    need_add_task_count = reckon_task_count()

                check_is_suspend(ArangodbConnect, "按顺序执行目录下的脚本-文件")
                p = Process(target=add_workflow,
                            args=(need_handle_directory, now_date, yesterday_date, ArangodbConnect,
                                  filter_hql_str, "[1]"))
                # p = Process(target=implement_sqoop_sh_file,
                #             args=(need_handle_directory, ArangodbConnect, now_date, "load"))
                p.start()
                need_add_task_count -= 1

    return all_document_info_list, need_add_task_count


# 记录满足条件后需要按顺序执行的目录或者文件到总的脚本记录列表
def record_directory_of_file_list_with_condition(all_document_info_list):
    directory_of_file_list_with_condition = get_new_config_content("directory_of_file_list_with_condition")
    # [{"path1": {"run_type": ["time", "19:00:00"], "hql_list": ["hql1", "hql2"]},
    #        "path2": {"run_type": ["time", "19:00:00"], "hql_list": ["hql1", "hql2"]}
    #        }]
    client_sqoop = get_pyhdfs()
    not_run_directory_of_file_list_with_condition_list = []
    all_not_run_directory_of_file_list_with_condition_list = []
    for directory_of_file_list_with_conditionx in directory_of_file_list_with_condition:
        dict1 = {}
        directory_of_file_list = directory_of_file_list_with_conditionx["directory_of_file_list"]
        condition = directory_of_file_list_with_conditionx["condition"]
        for directory_of_file_listx in directory_of_file_list:
            # 如果路径不存在，则跳过
            if client_sqoop.exists(directory_of_file_listx):
                dict2 = {}
                hql_list = []
                hdfs_path_type = client_sqoop.get_file_status(directory_of_file_listx).type
                # 判断是文件还是目录
                # 如果是文件则直接加入流  DIRECTORY  FILE
                if hdfs_path_type == "DIRECTORY":
                    # 目录，遍历下面的所有文件执行
                    for root, dir, files in client_sqoop.walk(directory_of_file_listx):
                        # root 根路径
                        # dir 下面的目录
                        # files 下面的所有文件

                        # 逻辑是如果下面还有文件夹，则继续循环文件里面的内容，
                        for file in files:
                            if root[len(root) - 1] == "/":
                                root = root[:-1]
                            need_handle_file_path = root + "/" + file
                            all_document_info_list.append(need_handle_file_path)
                            hql_list.append(need_handle_file_path)
                            all_not_run_directory_of_file_list_with_condition_list.append(need_handle_file_path)
                elif hdfs_path_type == "FILE":
                    all_document_info_list.append(directory_of_file_listx)
                    hql_list.append(directory_of_file_listx)
                    all_not_run_directory_of_file_list_with_condition_list.append(directory_of_file_listx)
                dict2["condition"] = condition
                dict2["hql_list"] = hql_list
                dict1[directory_of_file_listx] = dict2
            else:
                logger.info("路径 %s 不存在" % directory_of_file_listx)
        not_run_directory_of_file_list_with_condition_list.append(dict1)
    return not_run_directory_of_file_list_with_condition_list, all_not_run_directory_of_file_list_with_condition_list, all_document_info_list


# 加流满足条件后需要按顺序执行的目录或者文件
def add_directory_of_file_list_with_condition(not_run_directory_of_file_list_with_condition_list,
                                              all_not_run_directory_of_file_list_with_condition_list,
                                              yesterday_date, now_date, hql_workflow_collection_name,
                                              ArangodbConnect, need_add_task_count):
    client_sqoop = get_pyhdfs()

    for not_run_directory_of_file_list_with_condition in not_run_directory_of_file_list_with_condition_list:
        for not_run_directory_of_file in not_run_directory_of_file_list_with_condition.items():
            not_run_directory_of_file_key = not_run_directory_of_file[0]
            logger.info("not_run_directory_of_file_key is %s" % not_run_directory_of_file_key)
            not_run_directory_of_file_value = not_run_directory_of_file[1]
            run_type = not_run_directory_of_file_value["condition"][0]
            logger.info("run_type is %s" % run_type)
            hql_list = not_run_directory_of_file_value["hql_list"]

            # 跑批条件
            run_condition = not_run_directory_of_file_value["condition"][1]
            is_can_run_status = False

            if run_type == "OK":
                if "$data_date" in run_condition:
                    run_condition = run_condition.replace("$data_date", yesterday_date)
                if "$data_today" in run_condition:
                    run_condition = run_condition.replace("$data_today", now_date)
                if client_sqoop.exists(run_condition):
                    is_can_run_status = True
            else:
                can_run_time = now_date + " " + run_condition
                logger.info("can_run_time is %s" % can_run_time)
                if datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S') >= can_run_time:
                    is_can_run_status = True
            # 如果不满足条件，则循环下一个
            if not is_can_run_status:
                break

            # 判断当前目录是否跑完
            is_this_complete_status = True

            for hql_path in hql_list:
                if hql_path not in all_not_run_directory_of_file_list_with_condition_list:
                    continue

                is_this_complete_status = False

                # 先查找是否已经加入过流了，若已加入过，则判断其状态，为成功则从未完成列表中删掉。
                select_hql_path_hql_workflow_aql = """
                    FOR result IN %s
                        FILTER result.hql_name == "%s" && result.run_date == "%s"
                        && result.run_status != "not_run"
                        return result
                    """ % (hql_workflow_collection_name, hql_path, now_date)

                logger.info("select_hql_path_hql_workflow_aql is %s" % select_hql_path_hql_workflow_aql)

                hql_workflow_info = ArangodbConnect.execute_all(select_hql_path_hql_workflow_aql)

                if len(hql_workflow_info) != 0:
                    all_not_run_directory_of_file_list_with_condition_list.remove(hql_path)
                else:
                    # 新增进流
                    # 判断是否可以加任务
                    while need_add_task_count <= 0:
                        loop_executable_document_second = get_new_config_content(
                            "loop_executable_document_second")
                        logger.info("需要加的流个数为0 ,休息 %d 秒" % loop_executable_document_second)
                        time.sleep(loop_executable_document_second)
                        need_add_task_count = reckon_task_count()

                    check_is_suspend(ArangodbConnect, "满足条件后需要按顺序执行的目录或者文件")

                    # sh 脚本
                    if ".sh" in hql_path:
                        p = Process(target=implement_sqoop_sh_file,
                                    args=(hql_path, ArangodbConnect, now_date, "sqoop", 0, "condition"))
                    else:
                        p = Process(target=implement_sqoop_sh_file,
                                    args=(hql_path, ArangodbConnect, now_date, "hql"))
                    p.start()
                    need_add_task_count -= 1

            if not is_this_complete_status:
                break
    return all_not_run_directory_of_file_list_with_condition_list, need_add_task_count


# 新增 xml 文件
def add_run_xml_directory(not_run_xml_directory_list, need_handle_xml_directory_list, yesterday_date, now_date,
                          hql_workflow_collection_name, ArangodbConnect, need_add_task_count):
    client_sqoop = get_pyhdfs()
    xml_need_del_item_list = []
    for xml_directory in not_run_xml_directory_list:
        logger.info("xml_directory is %s" % xml_directory)
        xml_directory_parm = need_handle_xml_directory_list[xml_directory]
        # 判断是否满足跑批条件
        # 跑批方式
        run_type = xml_directory_parm[0]
        logger.info("run_type is %s" % run_type)
        # 跑批条件
        run_condition = xml_directory_parm[1]
        is_xml_can_run_status = False

        if run_type == "OK":
            if "$data_date" in run_condition:
                run_condition = run_condition.replace("$data_date", yesterday_date)
            if "$data_today" in run_condition:
                run_condition = run_condition.replace("$data_today", now_date)
            if client_sqoop.exists(run_condition):
                is_xml_can_run_status = True
        else:
            xml_directory_can_run_time = now_date + " " + run_condition
            logger.info("xml_directory_can_run_time is %s" % xml_directory_can_run_time)
            if datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S') >= xml_directory_can_run_time:
                is_xml_can_run_status = True
        # 如果不满足条件，则循环下一个
        if not is_xml_can_run_status:
            continue

        # 如果路径不存在，则跳过
        if client_sqoop.exists(xml_directory):
            # 如果已经加入了流，则无需再添加了,
            select_xml_file_path_hql_workflow_aql = """
                FOR result IN %s
                    FILTER result.hql_name == "%s" && result.run_date == "%s"
                    return result
                """ % (hql_workflow_collection_name, xml_directory, now_date)

            logger.info(
                "select_xml_file_path_hql_workflow_aql is %s" % select_xml_file_path_hql_workflow_aql)

            hql_workflow_info = ArangodbConnect.execute_all(select_xml_file_path_hql_workflow_aql)

            if len(hql_workflow_info) != 0:
                xml_need_del_item_list.append(xml_directory)
                continue

            # 执行之前需要把hdfs上此文件该执行的日期改成昨天
            job_properties_path = xml_directory + "/job.properties"
            workflow_xml_path = xml_directory + "/workflow.xml"

            if not client_sqoop.exists(job_properties_path) or not client_sqoop.exists(
                    workflow_xml_path):
                continue

            # load_dat=2020-03-15
            with contextlib.closing(client_sqoop.open(job_properties_path)) as f:
                job_properties_content = f.read().decode()
            pattern = re.compile(r'load_dat=(.*)')
            load_dat_result_list = pattern.findall(job_properties_content)
            job_properties_contentx = job_properties_content
            for load_dat_result_listx in load_dat_result_list:
                job_properties_contentx = job_properties_content.replace(load_dat_result_listx,
                                                                         yesterday_date)
                break
            client_sqoop.delete(job_properties_path)
            client_sqoop.create(job_properties_path, job_properties_contentx)

            # <param>load_dat=2020-03-15</param>
            with contextlib.closing(client_sqoop.open(workflow_xml_path)) as f:
                workflow_xml_content = f.read().decode()
            pattern = re.compile(r'<param>load_dat=(.*)</param>')
            load_dat_result_list = pattern.findall(workflow_xml_content)
            workflow_xml_contentx = workflow_xml_content
            for load_dat_result_listx in load_dat_result_list:
                workflow_xml_contentx = workflow_xml_content.replace(load_dat_result_listx,
                                                                     yesterday_date)
                break
            client_sqoop.delete(workflow_xml_path)
            client_sqoop.create(workflow_xml_path, workflow_xml_contentx)

            # 判断是否可以加任务
            while need_add_task_count <= 0:
                loop_executable_document_second = get_new_config_content(
                    "loop_executable_document_second")
                logger.info("需要加的流个数为0 ,休息 %d 秒" % loop_executable_document_second)
                time.sleep(loop_executable_document_second)
                need_add_task_count = reckon_task_count()

            check_is_suspend(ArangodbConnect, "xml 文件")
            p = Process(target=add_workflow_with_xml, args=(xml_directory, now_date, ArangodbConnect))
            p.start()
            need_add_task_count -= 1
        else:
            logger.info("xml 路径 %s 不存在" % xml_directory)
        # 从未跑的包里面把其去掉
        xml_need_del_item_list.append(xml_directory)

    for xml_need_del_item_listx in xml_need_del_item_list:
        not_run_xml_directory_list.remove(xml_need_del_item_listx)
    return not_run_xml_directory_list, need_add_task_count


# 循环跑 sqoop 的子进程函数
def loop_run_sqoop(not_run_sqoop_package_list, client_sqoop, yesterday_date, now_date,
                   hql_workflow_collection_name, ArangodbConnect, not_run_sqoop_package_list_num):
    """

    :param not_run_sqoop_package_list:
    :param client_sqoop:
    :param yesterday_date:
    :param now_date:
    :param hql_workflow_collection_name:
    :param ArangodbConnect:
    :param not_run_sqoop_package_list_num:
    :return:
    """
    package_implement_method = get_new_config_content("package_implement_method")
    need_add_task_count = reckon_task_count()

    while True:
        # 循环sqoop的
        sqoop_need_del_item_list = []
        for sqoop_package_path in not_run_sqoop_package_list:
            # 判断是否到达今日不再等待执行的时间
            is_need_keep_wait_implement_status = is_need_keep_wait_implement(now_date)
            if is_need_keep_wait_implement_status:
                logger.info("循环sqoop超过今日不再继续等待时间，break")
                break
            logger.info("sqoop_package_path is %s" % sqoop_package_path)
            sqoop_package_parm = package_implement_method[sqoop_package_path]
            # 判断是否满足跑批条件
            # 跑批方式
            run_type = sqoop_package_parm[0]
            logger.info("run_type is %s" % run_type)
            # 跑批条件
            run_condition = sqoop_package_parm[1]
            is_sqoop_sh_can_run_status = False

            if run_type == "OK":
                run_condition = run_condition.replace("$data_date", now_date)
                if client_sqoop.exists(run_condition):
                    is_sqoop_sh_can_run_status = True
            else:
                sqoop_sh_can_run_time = now_date + " " + run_condition
                logger.info("sqoop_sh_can_run_time is %s" % sqoop_sh_can_run_time)
                if datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S') >= sqoop_sh_can_run_time:
                    is_sqoop_sh_can_run_status = True
            # 如果不满足条件，则循环下一个
            if not is_sqoop_sh_can_run_status:
                continue

            # 如果路径不存在，则跳过
            if client_sqoop.exists(sqoop_package_path):
                # 循环此路径下面的所有 sh 脚本
                for sh_file in client_sqoop.walk(sqoop_package_path):
                    # 判断是否到达今日不再等待执行的时间
                    is_need_keep_wait_implement_status = is_need_keep_wait_implement(now_date)
                    if is_need_keep_wait_implement_status:
                        logger.info("循环sqoop超过今日不再继续等待时间，break")
                        break
                    for sh_file_name in sh_file[2]:
                        # 判断是否到达今日不再等待执行的时间
                        is_need_keep_wait_implement_status = is_need_keep_wait_implement(now_date)
                        if is_need_keep_wait_implement_status:
                            logger.info("循环sqoop超过今日不再继续等待时间，break")
                            break
                        sh_file_path = sh_file[0] + "/" + sh_file_name
                        logger.info("sh_file_path is %s" % sh_file_path)

                        # 如果已经加入了流，则无需再添加了,
                        select_sh_file_path_hql_workflow_aql = """
                        FOR result IN %s
                            FILTER result.hql_name == "%s" && result.run_date == "%s"
                            return result
                        """ % (hql_workflow_collection_name, sh_file_path, now_date)

                        logger.info("select_sh_file_path_hql_workflow_aql is %s" % select_sh_file_path_hql_workflow_aql)

                        hql_workflow_info = ArangodbConnect.execute_all(select_sh_file_path_hql_workflow_aql)

                        if len(hql_workflow_info) != 0:
                            continue

                        # 判断是否可以加任务
                        while need_add_task_count <= 0:
                            # 判断是否到达今日不再等待执行的时间
                            is_need_keep_wait_implement_status = is_need_keep_wait_implement(now_date)
                            if is_need_keep_wait_implement_status:
                                logger.info("循环sqoop超过今日不再继续等待时间，break")
                                break
                            loop_executable_document_second = get_new_config_content("loop_executable_document_second")
                            logger.info("需要加的流个数为0 ,休息 %d 秒" % loop_executable_document_second)
                            time.sleep(loop_executable_document_second)
                            need_add_task_count = reckon_task_count()

                        check_is_suspend(ArangodbConnect, "sqoop脚本")
                        p = Process(target=implement_sqoop_sh_file,
                                    args=(sh_file_path, ArangodbConnect, now_date, "sqoop"))
                        p.start()
                        need_add_task_count -= 1
            else:
                logger.info("sqoop 路径 %s 不存在" % sqoop_package_path)
            # 从未跑的包里面把其去掉
            sqoop_need_del_item_list.append(sqoop_package_path)

        for sqoop_need_del_item_listx in sqoop_need_del_item_list:
            not_run_sqoop_package_list.remove(sqoop_need_del_item_listx)

        not_run_sqoop_package_list_num.value = len(not_run_sqoop_package_list)
        logger.info("not_run_sqoop_package_list_num.value is %d" % not_run_sqoop_package_list_num.value)
        if not_run_sqoop_package_list_num.value == 0:
            break

        # 判断是否到达今日不再等待执行的时间
        is_need_keep_wait_implement_status = is_need_keep_wait_implement(now_date)
        if is_need_keep_wait_implement_status:
            logger.info("循环sqoop超过今日不再继续等待时间，break")
            if not_run_sqoop_package_list_num.value > 0:
                echo_log("循环sqoop超过今日不再继续等待时间，任务未跑完, 请查看")
            break

        loop_executable_document_second = get_new_config_content("loop_executable_document_second")
        logger.info("循环完一次 sqoop ,休息 %d 秒" % loop_executable_document_second)
        time.sleep(loop_executable_document_second)


def output_dwis_not_complete(notrun_list, type):
    # 先输出到本地linux服务器
    current_time = datetime.datetime.strftime(datetime.datetime.now(), '%Y%m%d%H%M%S')
    file_name = type + '_' + current_time + '_notrun.txt'
    logger.info("当天任务未跑完,保存文件名称: %s" % file_name)
    # 判断上传目标目录是否存在,不存在就创建
    dir_path = get_new_config_content("dwis_not_complete_linux")
    if not os.path.exists(dir_path):
        os.makedirs(dir_path)
    post_file_path = dir_path + '/' + file_name
    logger.info("当天任务未跑完,保存文件地址: %s" % post_file_path)
    hdfs_upload_dir = get_new_config_content("dwis_not_complete_hdfs")
    logger.info("当天任务未跑完,保存hdfs文件地址: %s" % hdfs_upload_dir)
    f = open(post_file_path, "w+", encoding="utf-8")
    # 写入文件 写入hql内容
    format_content = '\n'.join(notrun_list).encode().decode('utf-8')
    f.write(format_content)
    f.close()
    hdfs_file_dir = hdfs_upload_dir + '/' + file_name
    hdfs_client = get_pyhdfs()
    hdfs_client.copy_from_local(post_file_path, hdfs_file_dir)


# 循环跑 unexecuted 的
def loop_run_unexecuted(document_collection_name, edge_collection_name, ArangodbConnect,
                        now_date, yesterday_date, client_sqoop, hql_workflow_collection_name,
                        filter_hql_str, all_smart_level_order_asc_list, python_script_not_complete_alarm_time_dict):
    """

    :param document_collection_name:
    :param edge_collection_name:
    :param ArangodbConnect:
    :param now_date:
    :param yesterday_date:
    :param client_sqoop:
    :param hql_workflow_collection_name:
    :param filter_hql_str:
    :param all_smart_level_order_asc_list :
    :return:
    """
    while True:
        # 判断是否到达今日不再等待执行的时间
        is_need_keep_wait_implement_status = is_need_keep_wait_implement(now_date)
        if is_need_keep_wait_implement_status:
            logger.info("循环 unexecuted loop 超过今日不再继续等待时间，break")
            break
        loop_executable_document_second = get_new_config_content(
            "loop_executable_document_second")
        logger.info("loop_run_unexecuted休息 %d 秒, 获取可以加流的个数" % loop_executable_document_second)
        time.sleep(loop_executable_document_second)
        need_add_task_count = reckon_task_count()
        need_execute_task_clear = False
        add_workflow_num = 0
        while True:
            # 判断是否到达今日不再等待执行的时间
            is_need_keep_wait_implement_status = is_need_keep_wait_implement(now_date)
            if is_need_keep_wait_implement_status:
                logger.info("循环 unexecuted loop 超过今日不再继续等待时间，break")
                break
            need_add_task_count_break_flag = False
            logger.info("loop_run_unexecuted可加流 %d 个" % need_add_task_count)
            # 查找状态为 not_complete 的记录
            select_not_complete_aql = """
                    FOR result IN %s
                        FILTER result.status == "not_complete"
                        return result
                    """ % (document_collection_name)

            logger.info("select_not_complete_aql is %s" % select_not_complete_aql)

            not_complete_info = ArangodbConnect.execute_all(select_not_complete_aql)

            # 查找状态为 execution_failure 的记录。
            select_execution_failure_aql = """
                    FOR result IN %s
                        FILTER result.status == "execution_failure"
                        return result
                    """ % (document_collection_name)

            logger.info("select_execution_failure_aql is %s" % select_execution_failure_aql)

            execution_failure_info = ArangodbConnect.execute_all(select_execution_failure_aql)

            # 查找状态为 unexecuted 的记录 按照优先级排序
            select_unexecuted_aql = """
                    FOR result IN %s
                        SORT result.level ASC
                        FILTER result.status == "unexecuted"
                        return result
                    """ % (document_collection_name)

            logger.info("select_unexecuted_aql is %s" % select_unexecuted_aql)
            unexecuted_info = ArangodbConnect.execute_all(select_unexecuted_aql)
            logger.info("select_unexecuted_aql_len is %d" % len(unexecuted_info))

            if len(unexecuted_info) == 0 and len(not_complete_info) == 0 and len(execution_failure_info) == 0:
                need_execute_task_clear = True
                break

            # 循环可以跑的，找到其 outbound 指向的 document ，看是否能跑。
            for unexecuted_infox in unexecuted_info:
                # 判断是否到达今日不再等待执行的时间
                is_need_keep_wait_implement_status = is_need_keep_wait_implement(now_date)
                if is_need_keep_wait_implement_status:
                    logger.info("循环 unexecuted loop 超过今日不再继续等待时间，break")
                    break

                _idq = unexecuted_infox["_id"]
                _keyq = unexecuted_infox["_key"]

                # 标记是否需要把此 document 改为执行成功。
                is_change_document_status = True

                select_document_outbound_aql = """
                        with %s for c in 1..1 outbound '%s' %s
                            filter c._key != "%s"
                            return c
                        """ % (document_collection_name, _idq, edge_collection_name, _keyq)

                logger.info("select_document_outbound_aql is %s" % select_document_outbound_aql)

                document_outbound_info = ArangodbConnect.execute_all(select_document_outbound_aql)

                # 查看此 document 的所有 outbound 是否都处理完，若处理完，则修改其状态为 execution_success
                # 20211201 新增  为了避免这个document的状态改了之后，后面无法继续执行，在修改的时候把 outbound 状态置为 unexecuted

                for document_outbound_infox in document_outbound_info:
                    # 判断是否到达今日不再等待执行的时间
                    is_need_keep_wait_implement_status = is_need_keep_wait_implement(now_date)
                    if is_need_keep_wait_implement_status:
                        logger.info("循环 unexecuted loop 超过今日不再继续等待时间，break")
                        break

                    _idw = document_outbound_infox["_id"]
                    to_hqls = document_outbound_infox["to_hql"]
                    table_namew = document_outbound_infox["table_name"]
                    run_identificationw = document_outbound_infox["run_identification"]

                    logger.info("table_namew is %s" % table_namew)

                    is_hql_can_run_status = False

                    if run_identificationw == "":
                        is_hql_can_run_status = True
                    else:
                        # 判断是否该执行
                        run_identificationw_list = ast.literal_eval(run_identificationw)
                        run_identification_type = run_identificationw_list[0]
                        logger.info("run_identification_type is %s" % run_identification_type)
                        # 跑批条件
                        run_identification_condition = run_identificationw_list[1]
                        logger.info("run_identification_condition is %s" % run_identification_condition)
                        if run_identification_type == "OK":
                            if "$data_date" in run_identification_condition:
                                run_condition = run_identification_condition.replace("$data_date", yesterday_date)
                            if "$data_today" in run_identification_condition:
                                run_condition = run_identification_condition.replace("$data_today", now_date)
                            logger.info("loop_run_unexecuted run_condition is %s" % run_identification_condition)
                            if client_sqoop.exists(run_condition):
                                is_hql_can_run_status = True
                        else:
                            hql_can_run_time = now_date + " " + run_identification_condition
                            logger.info("hql_can_run_time is %s" % hql_can_run_time)
                            if datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S') >= hql_can_run_time:
                                is_hql_can_run_status = True
                    # 如果不满足条件，则循环下一个
                    if not is_hql_can_run_status:
                        is_change_document_status = False
                        break

                    if "execution_schedule" in document_outbound_infox:
                        execution_schedulew = document_outbound_infox["execution_schedule"]
                    else:
                        execution_schedulew = ""

                    to_hql_dict = to_hqls.split(",")
                    execution_schedulew_list = execution_schedulew.split("|")

                    tohql_index = 0

                    for to_hqle in to_hql_dict:
                        if len(execution_schedulew_list) >= tohql_index + 1:
                            execution_scheduleq = execution_schedulew_list[tohql_index]
                        else:
                            execution_scheduleq = "[1]"
                        if execution_scheduleq == "[]":
                            execution_scheduleq = "[1]"
                        logger.info("execution_scheduleq is %s" % execution_scheduleq)
                        tohql_index += 1
                        # 直到 need_add_task_count 小于等于0的时候，跳出这层循环，重新获取流的个数
                        if need_add_task_count <= 0:
                            need_add_task_count_break_flag = True
                            logger.info("获取资源情况时 ,可加资源数 %d 个,跳出for1循环" % need_add_task_count)
                            logger.info("加流个数add_workflow_num is %d" % add_workflow_num)
                            break

                        # 判断此 to_hqle 是否加入流
                        select_hql_workflow_aql = """
                                FOR result IN %s
                                    FILTER result.hql_name == "%s" && result.run_date == "%s"
                                    return result
                                """ % (hql_workflow_collection_name, to_hqle, now_date)

                        logger.info("select_hql_workflow_aql is %s" % select_hql_workflow_aql)

                        hql_workflow_info = ArangodbConnect.execute_all(select_hql_workflow_aql)

                        if len(hql_workflow_info) != 0:
                            for hql_workflow_infox in hql_workflow_info:
                                if hql_workflow_infox["run_status"] == "not_run":
                                    is_change_document_status = False
                                    break
                            continue

                        # 寻找所有 from_hql 为此 to_hql 的 document,只要其中有一个状态不是 unexecuted，则循环下一个 document
                        select_from_hql_aql = """
                                FOR result IN %s
                                    FILTER result.from_hql like "%%%s%%" && result.status != "unexecuted"
                                    && result._id != "%s" && result.to_hql !~ "%s"
                                    return result
                                """ % (document_collection_name, to_hqle, _idw, to_hqle)

                        logger.info("select_from_hql_aql is %s" % select_from_hql_aql)

                        from_hql_info = ArangodbConnect.execute_all(select_from_hql_aql)

                        if len(from_hql_info) != 0:
                            is_change_document_status = False
                            continue

                        # 判断此hql是否已经有OK文件，如果有则不等待
                        is_ok_file_have_status = check_ok_file_is_have_by_hql_path(to_hqle)

                        check_is_suspend(ArangodbConnect, "unexecuted状态的脚本")
                        p = Process(target=add_workflow, args=(to_hqle, now_date, yesterday_date, ArangodbConnect,
                                                               filter_hql_str, execution_scheduleq))
                        p.start()

                        # 判断此脚本是否在此 start_time 应该跑（日，月，周）
                        is_need_run_status = check_need_run(now_date, execution_scheduleq)

                        # 有OK文件 和 脚本需要过滤 和 当前日期不需要跑，加流数都不减1
                        if not is_ok_file_have_status and filter_hql_str not in to_hqle and is_need_run_status:
                            need_add_task_count -= 1
                            logger.info("add_workflow_success %d" % need_add_task_count)
                            logger.info("add_workflow_success tohql %s" % to_hqle)
                            add_workflow_num += 1

                        is_change_document_status = False
                    if need_add_task_count_break_flag:
                        logger.info("获取资源情况时 ,可加资源数 %d 个,跳出for2循环" % need_add_task_count)
                        break

                if is_change_document_status and not need_add_task_count_break_flag:
                    update_status_to_execution_success_aql = """
                            UPDATE { _key: "%s" }
                              WITH { status: "execution_success" }
                              IN %s
                            """ % (_keyq, document_collection_name)

                    logger.info(
                        "update_status_to_execution_success_aql is %s" % update_status_to_execution_success_aql)

                    ArangodbConnect.execute_all(update_status_to_execution_success_aql)

                if need_add_task_count_break_flag:
                    logger.info("获取资源情况时 ,可加资源数 %d 个,跳出for3循环" % need_add_task_count)
                    break

            if need_add_task_count_break_flag:
                logger.info("获取资源情况时 ,可加资源数 %d 个,跳出while循环" % need_add_task_count)
                break

        # 如果已经跑完，就退出最外层循环
        if need_execute_task_clear:
            logger.info("任务已经跑完 跳出最外层while循环")
            break

        # 判断是否到达今日不再等待执行的时间
        is_need_keep_wait_implement_status = is_need_keep_wait_implement(now_date)
        if is_need_keep_wait_implement_status:
            logger.info("循环 unexecuted 超过今日不再继续等待时间，break")
            # 如果未跑完，就打印钉钉消息提醒
            if not need_execute_task_clear:
                logger.info("循环 unexecuted 超过今日不再继续等待时间，任务未跑完 跳出最外层while循环")
                echo_log("循环 unexecuted 超过今日不再继续等待时间，任务未跑完, 请立即处理")
            break
        loop_executable_document_second = get_new_config_content("loop_executable_document_second")
        logger.info("循环完一次 unexecuted ,休息 %d 秒" % loop_executable_document_second)
        time.sleep(loop_executable_document_second)


def update_smart_table_level():
    # document_collection 名字
    document_collection_name = get_new_config_content("document_collection_name")
    # document_collection 名字
    document_level_table_set = get_new_config_content("document_level_table_set")
    # edge_collection 名字
    edge_collection_name = get_new_config_content("edge_collection_name")
    # 用标识判断是否加载完并且是否更新优先级当天的关系
    java_collection_name = get_new_config_content("java_collection_name")
    # 今天日期
    current_date = datetime.datetime.strftime(datetime.datetime.now(), '%Y%m%d')
    current_time = datetime.datetime.strftime(datetime.datetime.now(), '%Y%m%d%H%M%S')
    logger.info("current_date is %s" % current_date)
    logger.info("current_time is %s" % current_time)
    select_update_level_parse_status = """
                    FOR v IN %s
                        FILTER v.parse_time like "%%%s%%"
                        SORT v.parse_time 
                            RETURN {status:v.status,parse_time:v.parse_time}
                    """ % (java_collection_name, str(current_date))

    logger.info("select_update_level_parse_status is %s" % select_update_level_parse_status)

    select_update_level_parse_info = ArangodbConnect.execute_all(select_update_level_parse_status)

    # 新增一条存储优先级是否更新的状态
    if len(select_update_level_parse_info) == 0:
        # 将进入扫描出的血缘中数据表的信息更新到arangodb的level_table_set表中，设置优先级
        insert_table_level_update_status = """
                                INSERT {'parse_time': "%s", 'status':'running'}
                                INTO %s
                            """ % (str(current_date), java_collection_name)
        logger.info("insert_table_level_update_status is %s" % insert_table_level_update_status)
        ArangodbConnect.execute_all(insert_table_level_update_status)
    else:
        for select_update_level_parse_info_status in select_update_level_parse_info:
            update_level_parse_info_status = select_update_level_parse_info_status['status']
            if update_level_parse_info_status == 'success':
                return True
            else:
                return False

    # 查询如果优先级表中没有数据，那么设置smart表中数据为默认值999
    select_table_level_set_count = """
                                FOR u IN %s   
                                    COLLECT WITH COUNT INTO length
                                RETURN length
                                        """ % document_level_table_set
    logger.info("select_table_level_set_count is %s" % select_table_level_set_count)
    all_select_table_level_set_count = ArangodbConnect.execute_all(select_table_level_set_count)
    logger.info("all_smart_level_order_desc_list is %s" % all_select_table_level_set_count)

    for all_table_level_set_count in all_select_table_level_set_count:
        if all_table_level_set_count == 0:
            # 设置smart表中数据为默认值999
            update_smart_level_set_defualt = """
                                       FOR c IN %s
                                           UPDATE c
                                             WITH { level: 999 }
                                             IN %s
                                           """ % (document_collection_name, document_collection_name)
            logger.info("update_smart_level_set_defualt is %s" % update_smart_level_set_defualt)
            ArangodbConnect.execute_all(update_smart_level_set_defualt)
        else:
            # 将设置的优先级更新到血缘表中
            insert_table_level_to_smart_update = """
                                            FOR res_sma IN %s
                                                FOR res_level IN %s
                                                FILTER res_sma.table_name==res_level.table_name
                                                    UPDATE res_sma
                                                        WITH {'level':res_level.level_num}
                                                            in %s 
                                                            """ % (
                document_collection_name, document_level_table_set, document_collection_name)

            logger.info("insert_table_level_to_smart_update is %s" % insert_table_level_to_smart_update)

            ArangodbConnect.execute_all(insert_table_level_to_smart_update)

    # 将进入扫描出的血缘中数据表的信息更新到arangodb的level_table_set表中，设置优先级
    insert_table_level_to_update = """
                        FOR result IN %s
                            LET res_exsit=(FOR res_sma IN %s
                                           FOR res_level IN %s
                                                FILTER res_sma.table_name==res_level.table_name
                                                RETURN res_sma.table_name)
                            FILTER result.table_name not in res_exsit
                        INSERT {'_key': result.table_name, 'table_name': result.table_name, 'level_num':999} INTO %s
                    """ % (
            document_collection_name, document_collection_name, document_level_table_set, document_level_table_set)
    logger.info("insert_table_level_to_update is %s" % insert_table_level_to_update)

    ArangodbConnect.execute_all(insert_table_level_to_update)

    # 查询所有的优先级，按照从大到小排序
    select_smart_level_order_desc = """
                        FOR res_levels IN %s 
                            SORT res_levels.level DESC
                                RETURN DISTINCT res_levels.level
                                """ % document_collection_name
    logger.info("select_smart_level_order_desc is %s" % select_smart_level_order_desc)

    all_smart_level_order_desc_list = ArangodbConnect.execute_all(select_smart_level_order_desc)
    logger.info("all_smart_level_order_desc_list is %s" % all_smart_level_order_desc_list)

    # 遍历所有优先级，从大到小（从优先级低到高），将所有顶点都设置成关联的优先级
    for smart_level_order_desc_info in all_smart_level_order_desc_list:
        if smart_level_order_desc_info and isinstance(smart_level_order_desc_info,
                                                      int) and smart_level_order_desc_info < 999:
            update_level_order_by_collection = """
                                                    FOR res_sma IN %s
                                                        FILTER res_sma.level == %d
                                                        FOR V IN 1..99999 INBOUND res_sma %s
                                                            FILTER V.level > %d
                                                            UPDATE V 
                                                            WITH {'level':res_sma.level}
                                                            IN  %s
                                                            """ % (
                document_collection_name, smart_level_order_desc_info, edge_collection_name, smart_level_order_desc_info,
                document_collection_name)
            logger.info("update_level_order_by_collection is %s" % update_level_order_by_collection)
            ArangodbConnect.execute_all(update_level_order_by_collection)

    # 更新解析状态表的数据，将running状态改为success状态
    update_parse_update_level_stauts = """
                                FOR result IN %s
                                   FILTER result.parse_time == "%s" && result.status == "running"
                                   UPDATE result
                                     WITH { status: "success" }
                                     IN %s
                                """ % (java_collection_name, current_date, java_collection_name)
    logger.info("update_parse_update_level_stauts is %s" % update_parse_update_level_stauts)
    ArangodbConnect.execute_all(update_parse_update_level_stauts)

    return True


# 修改流状态
def execute_not_run_status_workflow(hql_workflow_not_runx, process_id, workflow_name_list, hql_workflow_collection_name,
                                    now_date, yesterday_date, filter_hql_str, document_collection_name, need_add_task_count,
                                    edge_collection_name, ArangodbConnect):
    # 判断是否到达今日不再等待执行的时间
    is_need_keep_wait_implement_status = is_need_keep_wait_implement(now_date)
    if is_need_keep_wait_implement_status:
        logger.info("超过今日不再继续等待时间，break 循环")
        return
    logger.info("execute_not_run_status_workflow is %d" % process_id)
    _keyh = hql_workflow_not_runx["_key"]
    workflow_nameh = hql_workflow_not_runx["workflow_name"]
    workflow_idh = hql_workflow_not_runx["workflow_id"]
    typeh = hql_workflow_not_runx["type"]
    hql_nameh = hql_workflow_not_runx["hql_name"]
    execution_scheduleh = hql_workflow_not_runx["execution_schedule"]
    workflow_add_time = hql_workflow_not_runx["add_time"]
    retry_count = hql_workflow_not_runx["retry_count"]
    logging.info("execute_not_run_status_workflow workflow_idh is %s" % workflow_idh)
    conditionh = ""
    if "condition" in hql_workflow_not_runx:
        conditionh = hql_workflow_not_runx["condition"]

    logging.info("execute_not_run_status_workflow hql_nameh is %s" % hql_nameh)

    # 如果 workflow_id 为空，判断是否在未调度的记录里面
    if workflow_idh == "" or workflow_idh is None:
        logging.info("workflow_name_list is %s" % workflow_name_list)
        # 比较是否已经超过了半个小时
        now_time_pool = datetime.datetime.now()
        now_add_time = datetime.datetime.strptime(workflow_add_time, '%Y-%m-%d %H:%M:%S')
        timedelta_pool = now_time_pool - now_add_time
        if timedelta_pool.seconds > 1800 and timedelta_pool.seconds < 3000:
            # 删掉此条记录 重新加流
            delete_this_hql_workflow_record_aql = """
                                                    FOR result IN %s
                                                        FILTER result._key == "%s"
                                                        FILTER result.workflow_id == ""
                                                        REMOVE { _key:result._key }
                                                        IN %s
                                                        """ % (
            hql_workflow_collection_name, _keyh, hql_workflow_collection_name)

            logger.info(
                "delete_this_hql_workflow_record_aql is %s" % delete_this_hql_workflow_record_aql)

            ArangodbConnect.execute_all(delete_this_hql_workflow_record_aql)

            # 判断是否可以加任务
            while need_add_task_count <= 0:
                loop_executable_document_second = get_new_config_content(
                    "loop_executable_document_second")
                logger.info("需要加的流个数为0 ,休息 %d 秒" % loop_executable_document_second)
                time.sleep(loop_executable_document_second)
                need_add_task_count = reckon_task_count()
            check_is_suspend(ArangodbConnect, "修改流状态后跟着加任务")
            if typeh == "sqoop":
                condition = hql_workflow_not_runx["condition"]
                implement_sqoop_sh_file(hql_nameh, ArangodbConnect, now_date, "sqoop", 0, condition)
            elif typeh == "load":
                implement_sqoop_sh_file(hql_nameh, ArangodbConnect, now_date, "load")
            elif typeh == "xml":
                add_workflow_with_xml(hql_nameh, now_date, ArangodbConnect)
            else:
                add_workflow(hql_nameh, now_date, yesterday_date, ArangodbConnect,
                                  filter_hql_str, execution_scheduleh)
            need_add_task_count -= 1

        return

    # 查找 hql_workflow 里面
    select_hql_workflow_status_aql = """
                                FOR result IN %s
                                    FILTER result.run_status == "not_run" && result._key == "%s"
                                    return result
                                """ % (hql_workflow_collection_name, _keyh)

    logger.info("select_hql_workflow_status_aql is %s" % select_hql_workflow_status_aql)

    hql_workflow_status_info = ArangodbConnect.execute_all(select_hql_workflow_status_aql)

    if len(hql_workflow_status_info) == 0:
        return

    # 获取流状态
    get_job_status_url = configs["get_job_status_url"]
    get_job_status_url += "?jobId=" + workflow_idh

    headers = {'Content-Type': 'application/x-www-form-urlencoded'}

    try:
        get_job_status_result = requests.post(get_job_status_url, headers=headers, timeout=15)
    except Exception as e:
        logger.error("修改流状态发生异常 %s" % workflow_idh)
        echo_log("修改流状态http请求抛出异常 %s" % e)
        return

    workflow_status = get_job_status_result.text
    logger.info("execute_not_run_status_workflow workflow_status is %s" % workflow_status)
    if "Action does not exist" in workflow_status:
        workflow_status = "RUNNING"

    if workflow_status == "RUNNING" or workflow_status == "PREP":
        return

    if workflow_status == "SUCCEEDED":
        workflow_statusx = "SUCCEEDED"
        status = "execution_success"
        content = "%s 执行成功;" % (hql_nameh.replace("hdfs://nameservice1", ""))
    else:
        workflow_statusx = "FAILED"
        status = "execution_failure"
        content = "%s 执行失败;" % (hql_nameh.replace("hdfs://nameservice1", ""))

        if typeh == "load":
            retry_count_config = get_new_config_content("retry_count")
            logger.info("execute_not_run_status_workflow retry_count_config is %s" % retry_count_config)
            if int(retry_count) < int(retry_count_config):
                # 增加重试机制
                # 1、删掉流记录，重新加入流
                delete_this_hql_workflow_record_aql = """
                                                                FOR result IN %s
                                                                    FILTER result._key == "%s"
                                                                    REMOVE { _key:result._key }
                                                                    IN %s
                                                                    """ % (
                    hql_workflow_collection_name, _keyh, hql_workflow_collection_name)

                logger.info("delete_this_hql_workflow_record_aql is %s" % delete_this_hql_workflow_record_aql)

                ArangodbConnect.execute_all(delete_this_hql_workflow_record_aql)

                # 反向推出sqoop路径
                delete_sqoop_path = hql_nameh.replace("stage", "sqoop", 1).replace("load_stage", "sqoop", 1).replace(
                    ".hql", ".sh", 1)
                logger.info("delete_sqoop_path is %s" % delete_sqoop_path)
                # 删除sqoop的流记录
                delete_this_sqoop_workflow_record_aql = """
                                                                            FOR result IN %s
                                                                                FILTER result.hql_name == "%s"
                                                                                FILTER result.run_date == "%s" 
                                                                                REMOVE { _key:result._key }
                                                                                IN %s
                                                                                """ % (
                    hql_workflow_collection_name, delete_sqoop_path, now_date, hql_workflow_collection_name)

                logger.info("delete_this_sqoop_workflow_record_aql is %s" % delete_this_sqoop_workflow_record_aql)
                ArangodbConnect.execute_all(delete_this_sqoop_workflow_record_aql)

                # 判断是否可以加任务
                while need_add_task_count <= 0:
                    loop_executable_document_second = get_new_config_content(
                        "loop_executable_document_second")
                    logger.info("需要加的流个数为0 ,休息 %d 秒" % loop_executable_document_second)
                    time.sleep(loop_executable_document_second)
                    need_add_task_count = reckon_task_count()
                logger.info("delete_this_sqoop retry_count %s" % retry_count)
                retry_count_int = int(retry_count) + 1
                logger.info("delete_this_sqoop retry_count_int %s" % retry_count_int)
                implement_sqoop_sh_file(delete_sqoop_path, ArangodbConnect, now_date, "sqoop", retry_count_int)
                need_add_task_count -= 1
                return

    # 修改流的状态
    # 获取现在时间 存入arango流记录-结束时间
    now_time = datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S')
    update_workflow_status_aql = """
                            FOR result IN %s
                                FILTER result.workflow_name == "%s" && result.run_status == "not_run" && result.run_date == "%s"
                                UPDATE result
                                  WITH { run_status: "%s", end_time: "%s" }
                                  IN %s
                                """ % (hql_workflow_collection_name, change_path(hql_nameh), now_date, workflow_statusx, now_time,
                                       hql_workflow_collection_name)

    logger.info("update_workflow_status_aql is %s" % update_workflow_status_aql)

    ArangodbConnect.execute_all(update_workflow_status_aql)
    content = reckon_script_result(content)
    write_hdfs_log(content)

    # 判断是什么类型， sqoop 还是 load 还是 hql
    if typeh == "sqoop":
        # 如果是 sqoop 完成之后需要加load
        # 判断是否需要继续调用自己，如load层
        if workflow_statusx == "SUCCEEDED" and conditionh != "condition":
            # 获取 load 的 path。
            load_path = hql_nameh.replace("sqoop", "stage", 1).replace("sqoop", "load_stage", 1) \
                .replace(".sh", ".hql", 1)
            logger.info("load_path is %s" % load_path)
            retry_count_load = int(retry_count)
            implement_sqoop_sh_file(load_path, ArangodbConnect, now_date, "load", retry_count_load)
    elif typeh == "load":
        # 如果是 laod 完成之后则就需要卸数
        if workflow_statusx == "SUCCEEDED":
            # 读取 load 脚本的内容
            with contextlib.closing(
                    client_sqoop.open(hql_nameh.replace("hdfs://nameservice1", ""))) as reader:
                load_file_content = reader.read().decode()

            load_table_name_list = re.findall("table (.*);", load_file_content)
            if len(load_table_name_list) != 0:
                load_table_name = load_table_name_list[0].replace(" ", "")
                logger.info("load_table_name is %s" % load_table_name)
                if load_table_name in unloading_script_dict.keys() or "dv." + load_table_name in unloading_script_dict.keys():
                    if load_table_name in unloading_script_dict.keys():
                        unloading_file_pathx = unloading_script_dict[load_table_name]
                    else:
                        unloading_file_pathx = unloading_script_dict["dv." + load_table_name]

                    # 判断是否可以加任务
                    while need_add_task_count <= 0:
                        loop_executable_document_second = get_new_config_content(
                            "loop_executable_document_second")
                        logger.info("需要加的流个数为0 ,休息 %d 秒" % loop_executable_document_second)
                        time.sleep(loop_executable_document_second)
                        need_add_task_count = reckon_task_count()

                    check_is_suspend(ArangodbConnect, "load完卸数")
                    add_workflow("hdfs://nameservice1" + unloading_file_pathx, now_date,
                                      yesterday_date, ArangodbConnect, filter_hql_str,
                                      execution_scheduleh)
                    need_add_task_count -= 1
    elif typeh == "xml":
        pass
    else:
        # 如果是 hql 则需要修改相关状态
        # 查找 from_hql 含有 to_hql 的 document,循环其 from_hql, 如果都执行过，则修改状态为  execution_success
        select_from_hql_to_change_status_aql = """
                                    FOR result IN %s
                                        FILTER result.from_hql like "%%%s%%" && result.status == "unexecuted"
                                        return result
                                    """ % (document_collection_name, hql_nameh)

        logger.info("select_from_hql_to_change_status_aql is %s" % select_from_hql_to_change_status_aql)

        from_hql_to_change_status_info = ArangodbConnect.execute_all(
            select_from_hql_to_change_status_aql)

        for from_hql_to_change_status_infox in from_hql_to_change_status_info:
            _keye = from_hql_to_change_status_infox["_key"]
            from_hql = from_hql_to_change_status_infox["from_hql"]
            from_hql_dict = from_hql.split(",")

            is_change_status = True

            for from_hql in from_hql_dict:

                if filter_hql_str in from_hql:
                    continue

                # 查找此 from_hql 是否有流，且是否跑成功。
                select_hql_workflow_by_from_hql_aql = """
                                            FOR result IN %s
                                                FILTER result.hql_name == "%s" && result.run_date == "%s"
                                                && (result.run_status == "SUCCEEDED" || result.run_status == "FAILED")
                                                return result
                                            """ % (hql_workflow_collection_name, from_hql, now_date)

                logger.info(
                    "select_hql_workflow_by_from_hql_aql is %s" % select_hql_workflow_by_from_hql_aql)

                hql_workflow_by_from_hql_info = ArangodbConnect.execute_all(
                    select_hql_workflow_by_from_hql_aql)

                if len(hql_workflow_by_from_hql_info) == 0:
                    is_change_status = False
                    break

            if is_change_status:
                # 修改 document 的状态为 execution_success。
                update_status_to_execution_success_aql = """
                                            UPDATE { _key: "%s" }
                                              WITH { status: "execution_success" }
                                              IN %s
                                            """ % (_keye, document_collection_name)

                logger.info(
                    "update_status_to_execution_success_aql is %s" % update_status_to_execution_success_aql)

                ArangodbConnect.execute_all(update_status_to_execution_success_aql)

        # 查找 to_hql 包含 to_hql 的，查看其 to_hql 的流是否都跑完，
        # 如果有outbound，修改其状态为 unexecuted,如果没有则修改为 execution_success 或 execution_failure
        select_to_hql_to_change_status_aql = """
                                    FOR result IN %s
                                        FILTER result.to_hql like "%%%s%%"
                                        return result
                                    """ % (document_collection_name, hql_nameh)

        logger.info("select_to_hql_to_change_status_aql is %s" % select_to_hql_to_change_status_aql)

        to_hql_to_change_status_info = ArangodbConnect.execute_all(select_to_hql_to_change_status_aql)

        for to_hql_to_change_status_infox in to_hql_to_change_status_info:
            _idr = to_hql_to_change_status_infox["_id"]
            _keyr = to_hql_to_change_status_infox["_key"]
            to_hqlr = to_hql_to_change_status_infox["to_hql"]
            to_hql_dict = to_hqlr.split(",")

            is_change_status = True

            # 判断是否有  outbound 且 outbound 的 to_hql 不包含 for_init .
            select_document_outbound_status_aql = """
                                        with %s for c in 1..1 outbound '%s' %s
                                            filter c._key != "%s"
                                            return c
                                        """ % (document_collection_name, _idr, edge_collection_name, _keyr)

            document_outbound_status_info = ArangodbConnect.execute_all(
                select_document_outbound_status_aql)
            if len(document_outbound_status_info) != 0:
                status = "unexecuted"

            logger.info("status is %s" % status)

            for to_hqlt in to_hql_dict:
                if filter_hql_str in to_hqlt:
                    continue

                # 查找此 to_hql 是否有流，且是否跑成功。
                select_hql_workflow_by_to_hql_aql = """
                                            FOR result IN %s
                                                FILTER result.workflow_name == "%s" && result.run_date == "%s"
                                                return result
                                            """ % (hql_workflow_collection_name, change_path(to_hqlt), now_date)

                logger.info(
                    "select_hql_workflow_by_to_hql_aql is %s" % select_hql_workflow_by_to_hql_aql)

                hql_workflow_by_to_hql_info = ArangodbConnect.execute_all(
                    select_hql_workflow_by_to_hql_aql)

                if len(hql_workflow_by_to_hql_info) == 0:
                    is_change_status = False
                    break
                else:
                    for hql_workflow_by_to_hql_infox in hql_workflow_by_to_hql_info:
                        run_status = hql_workflow_by_to_hql_infox["run_status"]
                        if run_status == "FAILED":
                            status = "execution_failure"
                        elif run_status == "not_run":
                            is_change_status = False
                        break

            if is_change_status:
                # 修改 document 的状态。
                update_status_aql = """
                                            UPDATE { _key: "%s" }
                                              WITH { status: "%s" }
                                              IN %s
                                            """ % (_keyr, status, document_collection_name)

                logger.info("update_status_aql is %s" % update_status_aql)

                ArangodbConnect.execute_all(update_status_aql)


def output_not_run_task_to_hdfs(not_run_sqoop_package_list_num, document_collection_name, ArangodbConnect, now_date, hql_workflow_collection_name):
    # 需要判断任务是否全部跑完，若没有跑完，需要输出钉钉消息，并且输出未跑完的表信息
    if not_run_sqoop_package_list_num.value > 0:
        # 需要判断任务是否全部跑完，若没有跑完，需要输出钉钉消息，并且输出未跑完的表信息
        log_content = "%s,智能调度工具已结束，sqoop任务未跑完，请立即处理。" % str(now_time)
        # 输出文件到hdfs
        output_dwis_not_complete(not_run_sqoop_package_list, "sqoop")
        echo_log(log_content)

    # 查找状态为 not_executed 的记录 按照优先级排序
    select_not_executed_aql = """
                                                            FOR result IN %s
                                                                SORT result.level ASC
                                                                FILTER result.status == "not_executed"
                                                                return result
                                                            """ % document_collection_name
    logger.info("select_not_executed_aql is %s" % select_not_executed_aql)
    not_executed_info_result = ArangodbConnect.execute_all(select_not_executed_aql)
    not_executed_hql_list = []
    for not_executed_info in not_executed_info_result:
        # 去除重复
        if not_executed_hql_list.count(not_executed_info) == 0:
            not_executed_to_hql = not_executed_info["to_hql"]
            not_executed_to_hql_list = not_executed_to_hql.split(",")
            for not_executed_to_hql in not_executed_to_hql_list:
                # 查询是否在hql_workflow里面
                update_workflow_status_aql = """
                                        FOR result IN %s
                                            FILTER result.workflow_name == "%s" && result.run_date == "%s" 
                                            return result
                                            """ % (
                    hql_workflow_collection_name, change_path(not_executed_to_hql), now_date)
                logger.info("update_workflow_status_aql is %s" % update_workflow_status_aql)
                not_executed_to_hql_result = ArangodbConnect.execute_all(update_workflow_status_aql)
                if len(not_executed_to_hql_result) <= 0:
                    # 今日未加入hql_workflow,需要输出
                    hql_path_split = os.path.split(not_executed_to_hql)
                    hql_path1 = hql_path_split[0]
                    # 文件名
                    hql_name = hql_path_split[1]
                    # 库名
                    hql_db = hql_path1.split("/")[-1]
                    # 路径名
                    hql_path = hql_path1.replace(hql_db, "")
                    # 表名
                    hql_table_name = hql_name.replace(".hql", "")
                    list = []
                    list.append(hql_db)
                    list.append(hql_table_name)
                    list.append(hql_name)
                    list.append(hql_path)
                    hql_not_run = "  ".join(list)
                    if not_executed_hql_list.count(hql_not_run) == 0:
                        not_executed_hql_list.append(hql_not_run)

    if len(not_executed_hql_list) > 0:
        logger.info("not_executed_hql_list is %s" % len(not_executed_hql_list))
        output_dwis_not_complete(not_executed_hql_list, "hql")
        log_content = "%s,智能调度工具已结束，hql任务未跑完，请立即处理。" % str(now_time)
        echo_log(log_content)


def loop_not_run_workflow_udpate_status(hql_workflow_collection_name, now_date, workflow_name_list, yesterday_date, filter_hql_str, document_collection_name,
                                        need_add_task_count, edge_collection_name, ArangodbConnect):
    # 查找hql_workflow 里面所有状态为 not_run 的记录
    select_hql_workflow_not_run_aql = """
                                                                                        FOR result IN %s
                                                                                            FILTER result.run_status == "not_run" && result.run_date == "%s"
                                                                                            return result
                                                                                        """ % (
        hql_workflow_collection_name, now_date)

    logger.info("loop_not_run_workflow_udpate_status aql_not_run is %s" % select_hql_workflow_not_run_aql)

    hql_workflow_not_run = ArangodbConnect.execute_all(select_hql_workflow_not_run_aql)

    # 开启多进程处理hql_workflow的状态
    hql_workflow_not_run_count = len(hql_workflow_not_run)
    # 从配置文件中获取最大进程数量
    process_count_execute_flow = get_new_config_content("process_count_execute_flow")
    logger.info("process_count_execute_flow is %s" % process_count_execute_flow)
    po = Pool(process_count_execute_flow)  # 定义一个进程池，最大进程数3
    for hql_workflow_not_run_num in range(0, hql_workflow_not_run_count):
        logger.info("loop_hql_workflow_not_run_count is %s" % hql_workflow_not_run_count)
        # Pool.apply_async(要调用的目标,(传递给目标的参数元祖,))
        # 每次循环将会用空闲出来的子进程去调用目标
        hql_workflow_not_runx = hql_workflow_not_run[hql_workflow_not_run_num]

        po.apply_async(execute_not_run_status_workflow,
                       (hql_workflow_not_runx, hql_workflow_not_run_num, workflow_name_list,
                        hql_workflow_collection_name, now_date, yesterday_date,
                        filter_hql_str, document_collection_name, need_add_task_count,
                        edge_collection_name, ArangodbConnect))

    po.close()  # 关闭进程池，关闭后po不再接收新的请求
    po.join()  # 等待po中所有子进程执行完成，必须放在close语句之后


if __name__ == "__main__":
    try:
        # 连接 arangodb
        ArangodbConnect = ArangodbConnectx.ArangodbConnect()

        # 需要过滤的脚本字符串
        filter_hql_str = get_new_config_content("filter_hql_str")

        java_script_not_complete_alarm_status = False

        # 按每天的执行时间循环
        while True:

            # python 程序未跑完告警记录 初始化
            python_script_not_complete_alarm_time = get_new_config_content("python_script_not_complete_alarm_time")
            python_script_not_complete_alarm_time_dict = {}
            for python_script_not_complete_alarm_timex in python_script_not_complete_alarm_time:
                python_script_not_complete_alarm_time_dict[python_script_not_complete_alarm_timex] = False

            now_date = datetime.datetime.now().strftime('%Y-%m-%d')
            logger.info("now_date is %s" % now_date)

            yesterday_date = (datetime.date.today() + datetime.timedelta(days=-1)).strftime('%Y-%m-%d')
            logger.info("yesterday_date is %s" % yesterday_date)

            # 判断是否需要告警
            python_script_not_complete_alarm(python_script_not_complete_alarm_time_dict, now_date)

            java_script_not_complete_alarm_status = False

            # document_collection 名字
            document_collection_name = get_new_config_content("document_collection_name")
            # edge_collection 名字
            edge_collection_name = get_new_config_content("edge_collection_name")
            # document_collection 名字
            document_level_table_set = get_new_config_content("document_level_table_set")
            # 记录加入流的 collection 名字
            hql_workflow_collection_name = get_new_config_content("hql_workflow_collection_name")

            # 记录所有要跑的脚本
            all_document_info_list = []

            # 计算需要加的任务个数
            need_add_task_count = reckon_task_count()

            # 执行按目录执行的脚本。
            all_document_info_list, need_add_task_count = handle_need_handle_directory_file(all_document_info_list,
                                                                                            need_add_task_count,
                                                                                            now_date, yesterday_date,
                                                                                            ArangodbConnect,
                                                                                            filter_hql_str)

            # 跑 sqoop 的 sh 文件 和 load 的 hql 文件
            package_implement_method = get_new_config_content("package_implement_method")
            # 获取 pyhdfs 连接
            client_sqoop = get_pyhdfs()
            # 记录没跑过的 sqoop 包
            not_run_sqoop_package_list = []
            for sqoop_package_path in package_implement_method.keys():
                not_run_sqoop_package_list.append(sqoop_package_path)

            # 用来记录剩余 sqoop 的数量
            not_run_sqoop_package_list_num = multiprocessing.Value("d", len(not_run_sqoop_package_list))
            # d表示数值,主进程与子进程共享这个value。（主进程与子进程都是用的同一个value）

            # 循环没跑过的包
            for sqoop_package_path in not_run_sqoop_package_list:
                logger.info("sqoop_package_path is %s" % sqoop_package_path)
                # 如果路径不存在，则跳过
                if client_sqoop.exists(sqoop_package_path):
                    # 循环此路径下面的所有 sh 脚本
                    for sh_file in client_sqoop.walk(sqoop_package_path):
                        for sh_file_name in sh_file[2]:
                            sh_file_path = sh_file[0] + "/" + sh_file_name
                            logger.info("sh_file_path is %s" % sh_file_path)

                            # 获取 load 的 path。
                            load_path = sh_file_path.replace("sqoop", "stage", 1).replace("sqoop", "load_stage", 1) \
                                .replace(".sh", ".hql", 1)
                            logger.info("load_path is %s" % load_path)

                            # 加入总的脚本记录列表
                            all_document_info_list.append(sh_file_path)
                            all_document_info_list.append(load_path)
                else:
                    logger.info("sqoop 路径 %s 不存在" % sqoop_package_path)

            # 记录满足条件后需要按顺序执行的目录或者文件到总的脚本记录列表
            not_run_directory_of_file_list_with_condition_list, all_not_run_directory_of_file_list_with_condition_list, all_document_info_list = record_directory_of_file_list_with_condition(
                all_document_info_list)

            # 跑 xml 目录
            need_handle_xml_directory_list = get_new_config_content("need_handle_xml_directory_list")
            # 记录没跑过的 xml 路径
            not_run_xml_directory_list = []
            for need_handle_xml_directory in need_handle_xml_directory_list.keys():

                if need_handle_xml_directory[-1] == "/":
                    need_handle_xml_directory = need_handle_xml_directory[:-1]
                all_document_info_list.append(need_handle_xml_directory)
                not_run_xml_directory_list.append(need_handle_xml_directory)

            while True:
                # 判断是否需要告警
                python_script_not_complete_alarm(python_script_not_complete_alarm_time_dict, now_date)
                # 用标识判断是否加载完当天的关系
                java_collection_name = get_new_config_content("java_collection_name")

                select_java_script_running_status_aql = """
                FOR v IN %s
                    FILTER v.parse_time like "%%%s%%"
                    SORT v.parse_time
                        RETURN v.status
                """ % (java_collection_name, str(now_date))

                logger.info("select_java_script_running_status_aql is %s" % select_java_script_running_status_aql)

                java_script_running_status_info = ArangodbConnect.execute_all(select_java_script_running_status_aql)

                # failure complete

                java_script_running_status = "not_run"
                for status in java_script_running_status_info:
                    java_script_running_status = status
                    break

                logger.info("java_script_running_status is %s" % java_script_running_status)

                now_time = datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S')
                # 如果是完成或者失败，都会跑一次。如果是进行中，则停留60秒进行下次判断。
                if java_script_running_status == "not_run":
                    if now_time >= str(now_date) + " 00:03:00":
                        # 如果到规定时间java程序未跑完则告警
                        log_content = "%s,智能调度工具 java 程序血缘关系 00:03:00 未更新，请检查。" % (str(now_date))
                        logger.info(log_content)
                        echo_log(log_content)
                        break
                    else:
                        java_script_not_complete_alarm_time = get_new_config_content(
                            "java_script_not_complete_alarm_time")
                        # 今天告警时间
                        today_alarm_time = now_date + " " + java_script_not_complete_alarm_time

                        if not java_script_not_complete_alarm_status and now_time >= today_alarm_time:
                            log_content = "%s,智能调度工具 java 程序未跑完血缘关系，时间已超过告警时间 %s，请检查。" % (
                                str(now_date), java_script_not_complete_alarm_time)
                            echo_log(log_content)
                            java_script_not_complete_alarm_status = True

                        loop_java_result_second = get_new_config_content("loop_java_result_second")
                        logger.info("休息 %d 秒，再进行下次循环" % loop_java_result_second)
                        time.sleep(loop_java_result_second)
                        continue
                elif java_script_running_status == "failure":
                    # 如果失败则告警
                    log_content = "%s,智能调度工具 java 程序血缘关系更新失败，请检查。" % (str(now_date))
                    logger.info(log_content)
                    echo_log(log_content)
                    break
                else:
                    break

            # 查看是否更新血缘优先级，更新血缘优先级之后再跑
            # if not update_smart_table_level():
            #     break
            # 查询所有的优先级，按照从小排序
            select_smart_level_order_asc = """
                FOR res_levels IN %s 
                    SORT res_levels.level 
                        RETURN DISTINCT res_levels.level
                        """ % document_collection_name
            logger.info("select_smart_level_order_asc is %s" % select_smart_level_order_asc)

            all_smart_level_order_asc_list = ArangodbConnect.execute_all(select_smart_level_order_asc)
            logger.info("all_smart_level_order_asc_list is %s" % all_smart_level_order_asc_list)

            # 修改血缘关系里面节点的跑批标识为空
            update_run_identification_to_null_aql = """
                FOR c IN %s
                    UPDATE c
                      WITH { run_identification: "" }
                      IN %s
                    """ % (document_collection_name, document_collection_name)

            logger.info("update_run_identification_to_null_aql is %s" % update_run_identification_to_null_aql)

            ArangodbConnect.execute_all(update_run_identification_to_null_aql)

            # 修改血缘关系里面的跑批标识
            run_identification_configuration = get_new_config_content("run_identification_configuration")
            for run_identification_configurationx in run_identification_configuration.items():
                run_identification_configuration_path = run_identification_configurationx[0]
                run_identification_configuration_value = run_identification_configurationx[1]
                if not client_sqoop.exists(run_identification_configuration_path):
                    continue
                # 判断是文件还是目录
                run_identification_configuration_path_type = client_sqoop.get_file_status(
                    run_identification_configuration_path).type

                if run_identification_configuration_path_type == "DIRECTORY":
                    # 目录，遍历下面的所有文件执行
                    for root, dir, files in client_sqoop.walk(run_identification_configuration_path):
                        # root 根路径
                        # dir 下面的目录
                        # files 下面的所有文件

                        for file in files:
                            if root[len(root) - 1] == "/":
                                root = root[:-1]
                            finally_file_path = "hdfs://nameservice1" + root + "/" + file

                            # 修改此节点的 跑批标识
                            uupdate_run_identification_aql = """
                                   FOR result IN %s
                                       FILTER result.to_hql like "%%%s%%"
                                       UPDATE result
                                         WITH { run_identification: "%s" }
                                         IN %s
                               """ % (
                                document_collection_name, finally_file_path, run_identification_configuration_value,
                                document_collection_name)

                            logger.info("uupdate_run_identification_aql is %s" % uupdate_run_identification_aql)

                            ArangodbConnect.execute_all(uupdate_run_identification_aql)

                elif run_identification_configuration_path_type == "FILE":
                    finally_file_path = "hdfs://nameservice1" + run_identification_configuration_path

                    # 修改此节点的 跑批标识
                    uupdate_run_identification_aql = """
                           FOR result IN %s
                               FILTER result.to_hql like "%%%s%%"
                               UPDATE result
                                 WITH { run_identification: %s }
                                 IN %s
                       """ % (
                        document_collection_name, finally_file_path, run_identification_configuration_value,
                        document_collection_name)

                    logger.info("uupdate_run_identification_aql is %s" % uupdate_run_identification_aql)

                    ArangodbConnect.execute_all(uupdate_run_identification_aql)

            for smart_level_order_asc in all_smart_level_order_asc_list:
                # 找到所有 document status 为 not_executed 的
                # FILTER result.status == "not_executed"
                if smart_level_order_asc and isinstance(smart_level_order_asc, int):
                    select_all_document_aql = """
                                                FOR result IN %s
                                                    FILTER result.level == %d
                                                    RETURN result
                                                """ % (document_collection_name, smart_level_order_asc)
                else:
                    select_all_document_aql = """
                                                FOR result IN %s
                                                    RETURN result
                                                """ % document_collection_name

                logger.info("select_all_document_aql is %s" % select_all_document_aql)

                all_document_info = ArangodbConnect.execute_all(select_all_document_aql)

                for all_document_infox in all_document_info:

                    # 判断是否需要告警
                    python_script_not_complete_alarm(python_script_not_complete_alarm_time_dict, now_date)

                    _id = all_document_infox["_id"]
                    _key = all_document_infox["_key"]
                    table_name = all_document_infox["table_name"]
                    from_hql = ""
                    if "from_hql" in all_document_infox:
                        from_hqll = all_document_infox["from_hql"]

                        if "dv/sat/" in from_hqll:
                            filter_str = "dv/sat/"
                        else:
                            filter_str = "std/sp/"

                        from_hqll_list = from_hqll.split(",")
                        for from_hqll_listx in from_hqll_list:
                            if filter_str in from_hqll_listx:
                                from_hql = from_hqll_listx
                                break

                    logger.info("_key is %s" % _key)
                    logger.info("from_hql is %s" % from_hql)

                    is_ok_file_have_status = check_ok_file_is_have(_key, ArangodbConnect, yesterday_date, from_hql)

                    # 查找此 document_id 是否有 inbound。
                    select_is_have_inbound_aql = """
                                with %s for c in 1..1 inbound '%s' %s
                                    filter c._key != "%s"
                                    return c
                                """ % (document_collection_name, _id, edge_collection_name, _key)

                    logger.info("select_is_have_inbound_aql is %s" % select_is_have_inbound_aql)

                    is_have_inbound_document_info = ArangodbConnect.execute_all(select_is_have_inbound_aql)

                    # 没有inbound 且 有 OK 文件
                    if len(is_have_inbound_document_info) == 0:
                        logger.info("没有INBOUND")
                        if is_ok_file_have_status:
                            init_status = "unexecuted"
                        else:
                            init_status = "not_complete"
                        update_status_to_unexecuted_aql = """
                                            FOR result IN %s
                                               FILTER result._key == "%s" && result.status == "not_executed"
                                               UPDATE result
                                                 WITH { status: "%s" }
                                                 IN %s
                                            """ % (
                        document_collection_name, _key, init_status, document_collection_name)

                        logger.info("update_status_to_unexecuted_aql is %s" % update_status_to_unexecuted_aql)

                        ArangodbConnect.execute_all(update_status_to_unexecuted_aql)
                    else:
                        if "to_hql" in all_document_infox.keys():
                            to_hql_dictx = all_document_infox["to_hql"].split(",")
                            for to_hql_dictxx in to_hql_dictx:
                                # 记录所有脚本
                                if filter_hql_str not in to_hql_dictxx:
                                    all_document_info_list.append(to_hql_dictxx)

            # 卸数路径
            unloading_path = get_new_config_content("unloading_path")
            unloading_script_dict = {}
            # 读取卸数路径下的所有文件，存为 key ：value 的形式
            # 如果路径不存在，则跳过
            for unloading_pathx in unloading_path:
                if client_sqoop.exists(unloading_pathx):
                    for unloading_file in client_sqoop.walk(unloading_pathx):
                        for unloading_file_name in unloading_file[2]:
                            unloading_file_path = unloading_file[0] + "/" + unloading_file_name
                            logger.info("unloading_file_path is %s" % unloading_file_path)

                            # 如果已经加入了流，则无需再添加了
                            select_unloading_file_path_hql_workflow_aql = """
                            FOR result IN %s
                                FILTER result.hql_name == "%s" && result.run_date == "%s"
                                return result
                            """ % (hql_workflow_collection_name, unloading_file_path, now_date)

                            logger.info(
                                "select_unloading_file_path_hql_workflow_aql is %s" % select_unloading_file_path_hql_workflow_aql)

                            unloading_file_hql_workflow_info = ArangodbConnect.execute_all(
                                select_unloading_file_path_hql_workflow_aql)

                            if len(unloading_file_hql_workflow_info) != 0:
                                continue

                            # 加入总的脚本记录列表
                            all_document_info_list.append(unloading_file_path)

                            try:
                                # 读取 卸数脚本的内容
                                with contextlib.closing(client_sqoop.open(unloading_file_path)) as reader:
                                    unloading_file_content = reader.read().decode().replace("from ", "FROM ") \
                                        .replace(" where ", " WHERE ")

                                dv_stage_table_name_list = re.findall("FROM (.*)", unloading_file_content)
                                if len(dv_stage_table_name_list) == 0:
                                    continue
                                else:
                                    dv_stage_table_name = dv_stage_table_name_list[
                                        len(dv_stage_table_name_list) - 1].replace(" ", "").replace("\r", "")
                                    unloading_script_dict[dv_stage_table_name] = unloading_file_path
                            except Exception as e:
                                logger.error("抛出异常 unloading_file_path 为 %s 卸数文件读取失败" % unloading_file_path)
                                echo_log("抛出异常 unloading_file_path 为 %s 卸数文件读取失败" % unloading_file_path)
                                continue
            logger.info("unloading_script_dict is %s" % unloading_script_dict)
            total_need_run_script_count = 0
            all_document_info_content = ""

            for all_document_info_listx in set(all_document_info_list):
                # 记录所有脚本
                all_document_info_content += all_document_info_listx.replace("hdfs://nameservice1", "") + "\n"
                total_need_run_script_count += 1
                logger.info("total_need_run_script_count is %d" % total_need_run_script_count)

            # 记录总共多少个 hql 脚本
            content = "总共 %d 个脚本" % (total_need_run_script_count)
            logger.info("content is %s" % content)
            write_hdfs_log(all_document_info_content + content)

            # 把跑 sqoop 的用子进程的方式去循环
            p_sqoop = Process(target=loop_run_sqoop,
                              args=(not_run_sqoop_package_list, client_sqoop, yesterday_date, now_date,
                                    hql_workflow_collection_name, ArangodbConnect, not_run_sqoop_package_list_num))
            p_sqoop.start()

            # 把跑 unexecuted 的用子进程的方式去循环
            p_unexecuted = Process(target=loop_run_unexecuted,
                                   args=(document_collection_name, edge_collection_name, ArangodbConnect,
                                         now_date, yesterday_date, client_sqoop, hql_workflow_collection_name,
                                         filter_hql_str, all_smart_level_order_asc_list, python_script_not_complete_alarm_time_dict))
            p_unexecuted.start()

            # 流名称字典，用以记录没有work_flow_id的轮数
            workflow_name_list = {}

            # 循环 sqoop 和 xml 和 unexecuted  和  not_complete 和 execution_failure 状态的 document 以及获取流状态。
            # 加上循环 满足条件后需要按顺序执行的目录或者文件
            # 一直循环，直到不存在且流状态都完成则当天的跑完了。
            while True:
                logger.info("一直循环，直到不存在且流状态都完成则当天的跑完了")

                # 判断是否需要告警
                python_script_not_complete_alarm(python_script_not_complete_alarm_time_dict, now_date)

                # 循环 xml 的
                if len(not_run_xml_directory_list) != 0:
                    not_run_xml_directory_list, need_add_task_count = add_run_xml_directory(
                        not_run_xml_directory_list, need_handle_xml_directory_list, yesterday_date, now_date,
                        hql_workflow_collection_name, ArangodbConnect, need_add_task_count)

                # 循环满足条件后需要按顺序执行的目录或者文件
                if len(all_not_run_directory_of_file_list_with_condition_list) != 0:
                    all_not_run_directory_of_file_list_with_condition_list, need_add_task_count = add_directory_of_file_list_with_condition(
                        not_run_directory_of_file_list_with_condition_list,
                        all_not_run_directory_of_file_list_with_condition_list, yesterday_date, now_date,
                        hql_workflow_collection_name, ArangodbConnect, need_add_task_count)

                # 查找状态为 execution_failure 的记录 如果手动跑完之后，则把状态置为 unexecuted。
                select_execution_failure_aql = """
                    FOR result IN %s
                        FILTER result.status == "execution_failure"
                        return result
                    """ % (document_collection_name)

                logger.info("select_execution_failure_aql is %s" % select_execution_failure_aql)

                execution_failure_info = ArangodbConnect.execute_all(select_execution_failure_aql)

                for execution_failure_infox in execution_failure_info:
                    _keyt = execution_failure_infox["_key"]
                    to_hqlt = execution_failure_infox["to_hql"]

                    logger.info("_keyt is %s" % _keyt)

                    to_hqlt_dict = to_hqlt.split(",")
                    is_complete_status = True
                    for to_hqlt_dictx in to_hqlt_dict:
                        logger.info("to_hqlt_dictx is %s" % to_hqlt_dictx)
                        is_completett = check_ok_file_is_have_by_hql_path(to_hqlt_dictx)
                        logger.info("is_completett is %s" % is_completett)
                        if not is_completett:
                            is_complete_status = False
                            break

                    if is_complete_status:
                        update_status_to_unexecuted_aql = """
                            FOR result IN %s
                               FILTER result._key == "%s" && result.status == "execution_failure"
                               UPDATE result
                                 WITH { status: "unexecuted" }
                                 IN %s
                            """ % (document_collection_name, _keyt, document_collection_name)

                        logger.info("update_status_to_unexecuted_aql is %s" % update_status_to_unexecuted_aql)

                        ArangodbConnect.execute_all(update_status_to_unexecuted_aql)

                # 查找状态为 not_complete 的记录
                select_not_complete_aql = """
                FOR result IN %s
                    FILTER result.status == "not_complete"
                    return result
                """ % (document_collection_name)

                logger.info("select_not_complete_aql is %s" % select_not_complete_aql)

                not_complete_info = ArangodbConnect.execute_all(select_not_complete_aql)

                for not_complete_infox in not_complete_info:
                    _keyx = not_complete_infox["_key"]
                    table_namex = not_complete_infox["table_name"]

                    from_hqlx = ""
                    if "from_hql" in not_complete_infox:
                        from_hqll = not_complete_infox["from_hql"]

                        if "dv/sat/" in from_hqll:
                            filter_str = "dv/sat/"
                        else:
                            filter_str = "std/sp/"

                        from_hqll_list = from_hqll.split(",")
                        for from_hqll_listx in from_hqll_list:
                            if filter_str in from_hqll_listx:
                                from_hqlx = from_hqll_listx
                                break

                    # 判断是否是DV层的表，然后判断是否跑流成功，如果跑完则修改状态为 unexecuted。
                    logger.info("_keyx is %s" % _keyx)
                    logger.info("from_hqlx is %s" % from_hqlx)

                    is_dv_completex = check_ok_file_is_have(_keyx, ArangodbConnect, yesterday_date, from_hqlx)
                    logger.info("is_dv_completex is %s" % is_dv_completex)

                    if is_dv_completex:
                        update_status_to_unexecuted_aql = """
                        FOR result IN %s
                           FILTER result._key == "%s" && result.status == "not_complete"
                           UPDATE result
                             WITH { status: "unexecuted" }
                             IN %s
                        """ % (document_collection_name, _keyx, document_collection_name)

                        logger.info("update_status_to_unexecuted_aql is %s" % update_status_to_unexecuted_aql)

                        ArangodbConnect.execute_all(update_status_to_unexecuted_aql)

                # 查找状态为 unexecuted 的记录
                select_unexecuted_aql = """
                FOR result IN %s
                    FILTER result.status == "unexecuted"
                    return result
                """ % (document_collection_name)

                logger.info("select_unexecuted_aql is %s" % select_unexecuted_aql)

                unexecuted_info = ArangodbConnect.execute_all(select_unexecuted_aql)

                logger.info("not_run_sqoop_package_list_num.value is %s" % not_run_sqoop_package_list_num.value)

                # 查找hql_workflow 里面所有状态为 not_run 的记录
                select_hql_workflow_not_run_aql = """
                                                                        FOR result IN %s
                                                                            FILTER result.run_status == "not_run" && result.run_date == "%s"
                                                                            return result
                                                                        """ % (hql_workflow_collection_name, now_date)

                logger.info("select_hql_workflow_not_run_aql is %s" % select_hql_workflow_not_run_aql)

                hql_workflow_not_run = ArangodbConnect.execute_all(select_hql_workflow_not_run_aql)

                if len(not_complete_info) == 0 and len(unexecuted_info) == 0 \
                        and len(execution_failure_info) == 0 and len(hql_workflow_not_run) == 0 \
                        and len(all_not_run_directory_of_file_list_with_condition_list) == 0 \
                        and not_run_sqoop_package_list_num.value == 0 and len(not_run_xml_directory_list) == 0:
                    break

                # 判断是否需要告警
                python_script_not_complete_alarm(python_script_not_complete_alarm_time_dict, now_date)

                # 更新流状态的代码-使用子进程的方式去循环更新
                loop_not_run_workflow_udpate_status(hql_workflow_collection_name, now_date, workflow_name_list,
                                                    yesterday_date, filter_hql_str, document_collection_name,
                                                    need_add_task_count, edge_collection_name, ArangodbConnect)

                # 把日志文件内容读取推送到hdfs
                # 写入 hdfs 的日志文件名字
                hdfs_log_name = "data_warehouse_intelligent_scheduling_hdfs_%s.log" % (
                    str(datetime.datetime.now().strftime('%Y-%m-%d')))
                with open(hdfs_log_name, "r") as f:
                    hdfs_log_content = f.read()
                    try:
                        write_hdfs(hdfs_log_content.lstrip())
                    except Exception as e:
                        logger.error("把日志文件内容读取推送到hdfs发生异常 %s" % e)
                        echo_log("把日志文件内容读取推送到hdfs抛出异常 %s" % e)

                # 判断是否到达今日不再等待执行的时间
                is_need_keep_wait_implement_status = is_need_keep_wait_implement(now_date)
                if is_need_keep_wait_implement_status:
                    logger.info("超过今日不再继续等待时间，break 循环")
                    break

                loop_executable_document_second = get_new_config_content("loop_executable_document_second")
                logger.info("循环完一次 document ,休息 %d 秒" % loop_executable_document_second)
                time.sleep(loop_executable_document_second)
                need_add_task_count = reckon_task_count()
                # while 循环走完

            # 判断是否到达今日不再等待执行的时间
            is_need_keep_wait_implement_status = is_need_keep_wait_implement(now_date)
            if is_need_keep_wait_implement_status:
                logger.info("超过今日不再继续等待时间，输出文件")
                # 需要判断任务是否全部跑完，若没有跑完，需要输出钉钉消息，并且输出未跑完的表信息
                p_out_notrun = Process(target=output_not_run_task_to_hdfs,
                                       args=(not_run_sqoop_package_list_num, document_collection_name, ArangodbConnect,
                                            now_date, hql_workflow_collection_name))
                p_out_notrun.start()

            # 算出当前时间离第二天跑脚本时有多少秒，则睡眠多少秒
            now_time = int(time.time())

            reset_status_to_not_executed_time = get_new_config_content("reset_status_to_not_executed_time")
            today_reset_status_to_not_executed_time = datetime.datetime.now().strftime("%Y-%m-%d") + " " \
                                                      + reset_status_to_not_executed_time
            today_reset_status_to_not_executed_timestamp = int(
                time.mktime(time.strptime(today_reset_status_to_not_executed_time, '%Y-%m-%d %H:%M:%S')))
            today_reset_status_to_not_executed_sleep_time = today_reset_status_to_not_executed_timestamp - now_time
            logger.info("today_reset_status_to_not_executed_sleep_time is %d" % int(
                today_reset_status_to_not_executed_sleep_time))
            if today_reset_status_to_not_executed_sleep_time >= 0:
                time.sleep(today_reset_status_to_not_executed_sleep_time)

            # 固定每日23:59来修改血缘关系里面节点的初始化状态为  not_executed
            update_status_to_not_executed_aql = """
            FOR c IN %s
                UPDATE c
                  WITH { status: "not_executed" }
                  IN %s
                """ % (document_collection_name, document_collection_name)

            logger.info("update_status_to_not_executed_aql is %s" % update_status_to_not_executed_aql)

            ArangodbConnect.execute_all(update_status_to_not_executed_aql)

            basic_config_collection_name = get_new_config_content("basic_config_collection_name")
            # 修改执行状态为run
            update_status_to_run_aql = """
            FOR result IN %s
            UPDATE result
              WITH { status: "run" }
              IN %s
            """ % (basic_config_collection_name, basic_config_collection_name)
            logger.info("update_status_to_run_aql is %s" % update_status_to_run_aql)
            ArangodbConnect.execute_all(update_status_to_run_aql)

            now_time = int(time.time())
            tomorrow_0_time = (datetime.datetime.now() + datetime.timedelta(days=1)).strftime("%Y-%m-%d") + " " + \
                              get_new_config_content("script_run_time")
            tomorrow_0_timestamp = int(time.mktime(time.strptime(tomorrow_0_time, '%Y-%m-%d %H:%M:%S')))
            sleep_time = tomorrow_0_timestamp - now_time
            logger.info("sleep_time is %d" % int(sleep_time))
            time.sleep(sleep_time)

    except Exception as e:
        echo_log("抛出异常，错误信息为: %s" % str(e))
        logger.info("抛出异常，错误信息为: %s" % str(e))
        logger.info(traceback.format_exc())
