#! /usr/bin/env python
#coding=utf-8
import time
import pandas as pd
from impala.dbapi import connect
#from pyhive import hive
#
hive_user ='user'
hive_host = '192.168.214.22'
hive_port=10001

####hive连接######
class HiveUtil(object):
    """
    封装python对Hive的常用操作
    """

    def __init__(self, host='192.168.214.22', port=10000, database=None,timeout=None,auth_mechanism='PLAIN', user='etl',is_check=True,use_ssl=False, ca_cert=None,):
        self.host = host
        self.port = port
        self.database = database
        self.user = user
        if is_check:
            self.conn = connect(host=host, port=port, database=database,timeout=None,auth_mechanism='PLAIN', user=user )
        else:
            self.conn = None
    def run_hive_query(self, sql):
        """
        执行单条hive sql
        :param sql:  hive sql 语句
        :return:
        """
        with self.conn.cursor() as cursor:
            cursor.execute(sql)
            return cursor.fetchall()

    def run_hive_insert(self, sql):
        """
        执行单条hive sql
        :param sql:  hive sql 语句
        :return:
        """
        with self.conn.cursor() as cursor:
            cursor.execute(sql)

    def close(self):
        if self.conn is not None:
            self.conn.close()
        self.conn = None

    def __del__(self):
        if self.conn is not None:
            self.conn.close()

#连接默认库获取全部数据库
def select_dataBase():
    dataBase =[]
    hive = HiveUtil(host=hive_host,port=hive_port,user=hive_user,database='default')
    dataBases =  hive.run_hive_query( 'show databases')
    dataBases=pd.DataFrame(dataBases)[0]
    for database in dataBases:
        dataBase.append(database)
    hive.close()
    return dataBase

#根据数据库名称获取该库下所有表
#hive_dateBase  api_pry
def select_tables(hive_dateBase):
    #print(hive_dateBase)
    dataTable =[]
    hive = HiveUtil(host=hive_host, port=hive_port, user=hive_user, database=hive_dateBase)
    sql_table =  'show tables in ' + hive_dateBase
    print(sql_table)
    datatables = hive.run_hive_query(sql_table)
    if len(datatables) !=0:
        datatables = pd.DataFrame(datatables)[0]
        for datatable in datatables:
            dataTable.append(datatable)
    else:
        print(hive_dateBase+"数据库为空")
    hive.close()
    return dataTable

#根据时间删除制定库，表的数据
#hive_dateBase  api_pry
#table  user_onloan_detail_d
#data_date  2021-11-25
def check_delete_data(hive_dateBase,table,data_date):
    dataisexist = True
    hive = HiveUtil(host=hive_host, port=hive_port, user=hive_user, database=hive_dateBase)
    sql_model = ""
    sql_time_model =""
    showdate = show_time(hive_dateBase,table)
    if len(showdate) == 0:
        print("#全量表或者hbase表，暂时不清数！")
        #hive.run_hive_query("TRUNCATE TABLE "+hive_dateBase+"."+table)
        dataisexist = False
    elif "data_date" in showdate:
        sql_model = "ALTER TABLE " + hive_dateBase + "." + table + " DROP IF EXISTS PARTITION("+showdate+" = '" + data_date + "')"
        sql_time_model = "select * from "+hive_dateBase+"."+table+" t where t."+showdate+" = '"+data_date+"'"
    elif "load_time" in showdate:
        sql_model = "ALTER TABLE " + hive_dateBase + "." + table + " DROP IF EXISTS PARTITION(" + showdate + " = '" + data_date + "')"
        sql_time_model = "select * from "+hive_dateBase+"."+table+" t where t."+showdate+" = '"+data_date+"'"
    if sql_model.strip()!='':
        print(sql_model)
        #hive.run_hive_query(sql_model)
    if sql_time_model.strip() !='':
        print(sql_time_model)
        isok = hive.run_hive_query(sql_time_model)
        if len(isok) == 0:
            dataisexist = False
        else:
            dataisexist = True
    hive.close()
    return dataisexist

#根据时间，库，表判断数据加载时间字段
#hive_dateBase  api_pry
#table  user_onloan_detail_d
#data_date  2021-11-25
def show_time(hive_dateBase,table):
    dateisok = ""
    hive = HiveUtil(host=hive_host, port=hive_port, user=hive_user, database=hive_dateBase)
    sql_show_time ="show create table "+hive_dateBase+"."+table
    print(sql_show_time)
    table_script = hive.run_hive_query(sql_show_time)
    if "data_date" in str(table_script):
        dateisok = "data_date"
    elif "load_time" in str(table_script) :
        dateisok = "load_time"
    else:
        dateisok = ""
    hive.close()
    return dateisok


if __name__ == "__main__":

    allDataBase = select_dataBase()
    print(allDataBase)
    for indexDataBase in allDataBase:
        print(indexDataBase)
        #time.sleep(3)
        if len(indexDataBase) !=0:
            allTbable = select_tables(indexDataBase)
            print(allTbable)
            for indexTable in allTbable:
                print(indexTable)
                #time.sleep(3)
                if "_hbase"  in indexTable:
                    print("hbase表不操作！")
                else:
                    ss = check_delete_data(indexDataBase, indexTable, "2021-10-25")
                print(ss)
        #hive_dateBase = "api_pry"
        #table = "user_onloan_detail_d"
        #data_date ="2021-11-02"
        #ok = check_delete_data(hive_dateBase,table,data_date)
        #ok =  show_time(hive_dateBase,table)
        #print(ok)