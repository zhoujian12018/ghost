#! /usr/bin/env python
#coding=utf-8
import configparser
import os

def read_init_config():
    init_list ={}
    #print(os.path.abspath('./config/'))
    configpath = os.path.join(os.path.abspath('./config/'), 'config.ini')
    cf = configparser.ConfigParser()
    cf.read(configpath)  # 读取配置文件，如果写文件的绝对路径，就可以不用os模块
    secs = cf.sections()
    if 'hive-connect' in secs:
        init_list["hdfs_url"] = cf.get("hive-connect", "hdfs_url")
        #port = int(cf.get("hive-connect", "port"))
        user = cf.get("hive-connect", "user")
        init_list["TestStrS"] = cf.get("hive-connect","TestStrS")
        init_list["startime"] = cf.get("hive-connect","startime")
        init_list["agr_path"] = cf.get("hive-connect","agr_path")
        init_list["initpath"] = cf.get("hive-connect", "initpath")
        if user == 'None':
            user = 'etl'
        init_list["user"] = user
        #password = cf.get("hive-connect", "password")
        #if password == 'None':
         #   password = None
        #kerberos_service_name = cf.get("hive-connect", "kerberos_service_name")
        #auth_mechanism = cf.get("hive-connect", "auth_mechanism")
    else:
        exit('配置文件-无数据库连接信息-程序异常终止')
    return init_list
