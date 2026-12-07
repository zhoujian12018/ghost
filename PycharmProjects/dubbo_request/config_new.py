#node01!/usr/bin/env python
# encoding: utf-8,
configs = {
    # arangodb
    "arangodb": {
        "protocol": "http",
        "host": "arangodbvip.bigdata.i.fbank.com",
        "port": 8529,
        "name": "tables_blood",
        "username": "root",
        "password": "UaTRoot*%@^&*9"
    },
    # 全量document_collection 名字
	# 全量document_collection 名字
    "full_document_collection_name": "full_table_collection",
    # document_collection 名字
    # "document_collection_name": "table_collection_cc",
    "document_collection_name": "smart_table_collection",
    # "document_collection_name": "full_table_collection",
    # 全量edge_collection 名字
    "full_edge_collection_name": "full_table_relation",
    # edge_collection 名字
    # "edge_collection_name": "table_relation_cc",
    "edge_collection_name": "smart_table_relation",
    # "edge_collection_name": "full_table_relation",
    # basic_config 名字
    "basic_config_collection_name": "basic_config",
    # 同时处理的进程数量
    "processes_count": 3,
    # 脚本执行时间
    "script_run_time": "00:30:00",
    # 判断java整理的血缘关系是否跑完 collection 名字
    "java_collection_name": "parse_task_status",
    # 记录加入流的 collection 名字
    "hql_workflow_collection_name": "hql_workflow",
    # kerberos 用户名
    "kerberos_user": "etl",
    # kerberos 密码
    "kerberos_password": "admin@EXAMPLE.COM",
    # hdfs地址 "http://cdhmaster01:50070",PUB-DEV-CDHMASTER-002
    #"hdfs_url": ["http://etl01:50070"],
    "hdfs_url": ["http://PUB-DEV-DATANODE-003:50070", "http://PUB-DEV-DATANODE-001:50070"],
    # dv层的ok文件目录
    "dv_ok_file_path": "/user/etl/ctl/dv/",
    # jvm.dll
    "jvm_path": "/home/dwis/dwis_online_pre/jre1.8.0_211/lib/amd64/server/libjvm.so",
    # jar包地址
    "jar_path": "/home/dwis/dwis_online_pre/oozietool-http-1.1.2.jar",
    # 循环java 程序处理结果睡眠秒数
    "loop_java_result_second": 15,
    # 获取流状态等待秒数
    "get_workflow_status_second": 15,
    # 循环可执行的 document 等待秒数
    "loop_executable_document_second": 17,
    # 循环 是否暂停任务 等待秒数
    "loop_is_suspend_second": 15,
    # 除 dv 层外其他层OK文件路径
    # "ok_file_path": "/user/etl/ctl/%s/OK/%s/%s",
    "ok_file_path": "/%s/OK/%s/%s",
    # 内存阈值 百分比
    "memory_threshold": 70,
    # CPU 阈值 百分比
    "vcores_threshold": 70,
    # 获取 yarn 资源使用情况的 url
    #"get_resource_url": "http://172.16.55.37:8088/ws/v1/cluster/metrics",
    "get_resource_url": ["http://PUB-DEV-CDHMASTER-002:8088/ws/v1/cluster/metrics","http://PUB-DEV-CDHMASTER-001:8088/ws/v1/cluster/metrics"],
    # 调用 oozie 需要的参数
    "properties": {
        "isKrb": "false",
        "oozieUrl": "http://PUB-DEV-CDHMASTER-002:11000/oozie",
        "krbConfPath": "/home/dwis/dwis_online_pre/hadoop-conf/krb5.conf",
        "useSubjectCredsOnly": "false",
        "debugModel": "false",
        "loginConfPath": "/home/dwis/dwis_online_pre/hadoop-conf/oozie-login.conf",
        "userHome": "/home/dwis/dwis_online_pre/hadoop-conf/home",
        "hdfsSitPath": "/home/dwis/dwis_online_pre/hadoop-conf/hdfs-site.xml",
        "coreSitePath": "/home/dwis/dwis_online_pre/hadoop-conf/core-site.xml",
        "kertabPath": "/home/dwis/dwis_online_pre/hadoop-conf/etl.keytab",
        "principal": "etl/admin@EXAMPLE.COM",
        "wfRootPath": "/user/etl/auto_sch/",
        "deleteWfAfterSubmit": "false",
        "hadoopUsername": "etl"
    },
    # 新增流的时候需要用到的参数
    "workflow_params": {
        "appName": "",
        "wfPad": {
            "type": "hive2",
            "des": {
                "script": "",
                "actionName": "",
                "retryMax": "1",
                "retryInterval": "3",
                "isCred": "false",
                "principal": "hive/cdhmaster01@EXAMPLE.COM",
                "hiveUrl": "jdbc:hive2://PUB-DEV-CDHMASTER-002:10000/default",
                "params": ["load_dat=2019-04-16"],
                "properties": {
                    "jobTracker": "PUB-DEV-CDHMASTER-001:8032",
                    "nameNode": "hdfs://nameservice1",
                    "oozie.use.system.libpath": "true"
                }
            }
        }
    },
    "sqoop_workflow_params": {
        "appName": "",
        "wfPad": {
            "type": "sqoop",
            "des": {
                "actionName": "sqoop_get_dev",
                "retryMax": "1",
                "retryInterval": "2",
                "nextActionName": "End",
                "command": "",
                "properties": {
                    "oozie.use.system.libpath": "True",
                    "jobTracker": "PUB-DEV-CDHMASTER-001:8032",
                    "nameNode": "hdfs://nameservice1",
                    "data_date": ""
                }
            }
        }
    },
    # hdfs 写日志路径
    "hdfs_log_path": "/user/etl/script/sql/smart/log/data_warehouse_intelligent_scheduling_24.log",
    # java 程序未跑完告警时间
    "java_script_not_complete_alarm_time": "09:00:00",
    # python 程序未跑完告警时间
    "python_script_not_complete_alarm_time": ["14:17:00", "10:00:00"],
    # 主进程完了循环流状态等待时间
    "loop_hql_workflow_is_all_complete_time": 15,
    # 阈值阶梯
    #"threshold_ladder": {"1": 1, "70": 1},
    "threshold_ladder": [{"resouce_config": {"20": 40, "30": 30, "40": 20, "50": 10}, "time_config": ["00:01:00", "23:59:59"]}],
    # 过滤掉的 hql，以下为脚本名中包含的部分字符串
    "filter_hql_str": "for_init.hql",
    # 过了这个点就不在继续等待执行的时间
    "not_keep_wait_implement_time": "23:25:00",
    # sqoop 包的执行方式 ,OK：OK文件的方式，第二个参数为OK文件路径；time:时间的方式，第二个参数为每天跑批的时间点。
    #"package_implement_method": {},
    "package_implement_method":{"/user/etl/script/sql/smart/dv/sqoop/cbsdb/ensemble":["time", "00:30:00"],"/user/etl/script/sql/smart/dv/sqoop/bill/fill_market":["time", "00:30:00"]},
    #"package_implement_method":{"/user/etl/script/sql/smart/dv/sqoop/bill/bs_middle_factor":["time", "00:10:00"]},
    #"package_implement_method": {},
    #,"/user/etl/script/sql/smart/dv/sqoop/fmbank": ["time", "09:00:00"]},
    # 循环完一次 sqoop 需要等待的时间
    "loop_sqoop_is_all_complete_time": 10,
    # 提交任务的url
    "submit_job_url": "http://localhost:9088/autosch/submit",
    # 获取状态的url
    "get_job_status_url": "http://localhost:9088/autosch/statu",
    # 每日重置血缘关系里面节点状态为 not_executed 时间点
    "reset_status_to_not_executed_time": "23:35:00",
    # load完后卸数路径
    #"unloading_path": ["/user/etl/script/sql/smart/iel/merge"],
    "unloading_path": [],
    # 时间或OK文件标识有了再跑的目录或文件
    "run_identification_configuration": {"/user/etl/script/sql/smart/std/sp/support/pbsa": ["OK", "/user/etl/ctl/std/st/sd/hblh/OK/$data_date/st_loan_cus_quota_inf"]},
    #"run_identification_configuration": {},
    # 需要执行的目录
    #"need_handle_directory_list": ["/user/etl/script/sql/dv/stage/hbase","/user/etl/script/sql/std/st/sd/bd","/user/etl/script/sql/std/sp/sd/jd"],
    "need_handle_directory_list": [],
    # 需要执行的 xml 文件路径
    #"need_handle_xml_directory_list": {"/user/etl/auto_sch/user_etl_script_sql_std_sp_sd_bd_sp_bd_lhdk_repay_sch_faa": ["time", "08:40:00"], "/user/etl/auto_sch/user_etl_script_sql_std_sp_sd_bd_sp_bd_lhdk_duebill_f": ["time", "08:45:00"]},
    "need_handle_xml_directory_list": {},
    # 满足条件后需要按顺序执行的目录或者文件
    "directory_of_file_list_with_condition":[{"directory_of_file_list":["/user/etl/script/sql/dv/stage/hbase_auto_03"],"condition":["OK","/dw/dv/stage/hbase/hbase_start_$data_today.ok"]}],
    # "directory_of_file_list_with_condition": []
    # 加任务时，workflow 里面正在跑的任务个数阈值。达到这个阈值就先不加任务了
    "task_num_threshold": 40,
    # 智能调度表的优先级设置记录表
    "document_level_table_set": "level_table_set",
    # 定义处理hql_workflow状态的进程个数
    "process_count_execute_flow": 3,
    # 失败重试次数
    "retry_count": 1,
    # 任务未跑完，上传未跑完记录至于hdfs地址
    "dwis_not_complete_hdfs": "/user/etl/notrunlist",
    # 任务未跑完，暂时存于linux服务器地址
    "dwis_not_complete_linux": "/home/dwis/notrun"
}
