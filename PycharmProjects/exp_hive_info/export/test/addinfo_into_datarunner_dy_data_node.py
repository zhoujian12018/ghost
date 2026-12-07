# -*- coding: utf-8 -*-
from export.test.mock_refresh import postrequests
import pymysql

refresh = postrequests()
# 连接数据库
conn = pymysql.connect(
    host='10.1.48.203',
    port=3306,
    user='root',
    password='Jtv4NE1l',
    db='datagateway',
    charset='utf8'
)
# 游标对象：用于执行查询和获取结果
cur = conn.cursor()

conn = pymysql.connect(
    host='10.1.48.203',
    port=3306,
    user='root',
    password='Jtv4NE1l',
    db='datarunner',
    charset='utf8'
)
# 游标对象：用于执行查询和获取结果
cur1 = conn.cursor()

def getParam():
    ds_code = input("请输入group:")
    node_en_name = input("请输入interfaceId:")

    #从网关表获取字段值
    sql_datagateway = "SELECT ds_code,cache_table_name,node_code,node_en_name,node_ch_name,cache_day,is_login,is_callback,state,subscribe_time,datanode_type,time_out,is_remote,is_turn_syn,version,data_source_id,node_version,data_version,current_status,daily_visits,res_store_tablename FROM `datagateway`.`dy_data_node` WHERE `ds_code` = '%s' AND `node_en_name`= '%s' ORDER BY `create_date` DESC "%(ds_code,node_en_name)
    cur.execute(sql_datagateway)
    datagateway_info = cur.fetchall()

    #判断datarunner库的表是否已存在接口信息
    sql_data = "select ds_code,node_en_name from `datarunner`.`dy_data_node` where `ds_code` = '%s' AND `node_en_name`= '%s'"%(ds_code,node_en_name)
    cur1.execute(sql_data)
    data = cur1.fetchall()
    do_encrypt = input("造数请求字段是否加密（默认不加密,回车即可）？(加密：1，不加密：0):")
    if do_encrypt == '0' or do_encrypt == '':
        if len(datagateway_info) <1:
            print("网关表无此接口信息，请检查后再执行！！！")
        else:
            if len(data) > 0:
                print("`datarunner`.`dy_data_node` 表中已存在该接口信息，请先删除！！！")
                key = input("请确认是否删除重录（删除重建：1,不删除退出：0）")
                if key == '1':
                    del_sql = "delete from `datarunner`.`dy_data_node` where `ds_code` = '%s' AND `node_en_name`= '%s'"%(ds_code,node_en_name)
                    cur1.execute(del_sql)
                    print("数据删除成功!!!!")
                    if do_encrypt == '':
                        do_encrypt = 0
                    print("开始向`datarunner`.`dy_data_node`表新增网关节点数据信息. group: {0},  interfaceId:{1}".format(ds_code,node_en_name))
                    sql_datarunner = "INSERT INTO `datarunner`.`dy_data_node`(`ds_code`, `cache_table_name`, `node_code`, `node_en_name`, `node_ch_name`, `is_cache`, `cache_day`, `is_login`, `is_callback`, `find_cache_script`, `state`, `kafka_topic`, `subscribe_time`, `server_address`, `datanode_type`, `remarks`, `time_out`, `db_group`, `is_remote`, `is_turn_syn`, `version`, `application`, `address`, `data_source_id`, `is_connect_rules`, `old_method`, `res_sample`, `max_concurrent`, `node_version`, `data_version`, `current_status`, `daily_visits`, `cache_type`, `encrypt_script`, `res_store_tablename`, `connect_proxy`, `max_flow`, `query_more_ds`, `outside_push`, `query_cache`, `do_encrypt`, `account`, `secret_key`, `username`, `password`, `sample`, `subsequent_call`, `pre_call`, `is_product_daily_visits_effective`, `node_type`) VALUES ('%s', '%s', '%s', '%s', '%s', 1, %s, %s, %s, null, '%s', null, %s, null, '%s', '',%s, '', %s, %s, '%s', null, null, %s, b'1', NULL, NULL, 0, '%s', %s, '%s', %s, 'HBASE', NULL, '%s', 0, 500, 0, NULL, NULL, %s, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);"%(datagateway_info[0][0],datagateway_info[0][1],datagateway_info[0][2],datagateway_info[0][3],datagateway_info[0][4],datagateway_info[0][5],datagateway_info[0][6],datagateway_info[0][7],datagateway_info[0][8],datagateway_info[0][9],datagateway_info[0][10],datagateway_info[0][11],datagateway_info[0][12],datagateway_info[0][13],datagateway_info[0][14],datagateway_info[0][15],datagateway_info[0][16],datagateway_info[0][17],datagateway_info[0][18],datagateway_info[0][19],datagateway_info[0][20],do_encrypt)
                    cur1.execute(sql_datarunner)
                    print("数据插入完成，Success!!!")
                    conn.commit()
                    refresh.post()
                    print("mock节点刷新完成！！！")
            else:
                if do_encrypt == '':
                    do_encrypt = 0
                print("开始向`datarunner`.`dy_data_node`表新增网关节点数据信息. group: {0},  interfaceId:{1}".format(ds_code,
                                                                                                       node_en_name))
                sql_datarunner = "INSERT INTO `datarunner`.`dy_data_node`(`ds_code`, `cache_table_name`, `node_code`, `node_en_name`, `node_ch_name`, `is_cache`, `cache_day`, `is_login`, `is_callback`, `find_cache_script`, `state`, `kafka_topic`, `subscribe_time`, `server_address`, `datanode_type`, `remarks`, `time_out`, `db_group`, `is_remote`, `is_turn_syn`, `version`, `application`, `address`, `data_source_id`, `is_connect_rules`, `old_method`, `res_sample`, `max_concurrent`, `node_version`, `data_version`, `current_status`, `daily_visits`, `cache_type`, `encrypt_script`, `res_store_tablename`, `connect_proxy`, `max_flow`, `query_more_ds`, `outside_push`, `query_cache`, `do_encrypt`, `account`, `secret_key`, `username`, `password`, `sample`, `subsequent_call`, `pre_call`, `is_product_daily_visits_effective`, `node_type`) VALUES ('%s', '%s', '%s', '%s', '%s', 1, %s, %s, %s, null, '%s', null, %s, null, '%s', '',%s, '', %s, %s, '%s', null, null, %s, b'1', NULL, NULL, 0, '%s', %s, '%s', %s, 'HBASE', NULL, '%s', 0, 500, 0, NULL, NULL, %s, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);" % (
                datagateway_info[0][0], datagateway_info[0][1], datagateway_info[0][2], datagateway_info[0][3],
                datagateway_info[0][4], datagateway_info[0][5], datagateway_info[0][6], datagateway_info[0][7],
                datagateway_info[0][8], datagateway_info[0][9], datagateway_info[0][10], datagateway_info[0][11],
                datagateway_info[0][12], datagateway_info[0][13], datagateway_info[0][14], datagateway_info[0][15],
                datagateway_info[0][16], datagateway_info[0][17], datagateway_info[0][18], datagateway_info[0][19],
                datagateway_info[0][20], do_encrypt)
                cur1.execute(sql_datarunner)
                print("数据插入完成，Success!!!")
                conn.commit()
                refresh.post()
                print("mock节点刷新完成！！！")

    elif do_encrypt == '1':
        if len(datagateway_info) <1:
            print("网关表无此接口信息，请检查后再执行！！！")
        else:
            if len(data) > 0:
                print("`datarunner`.`dy_data_node` 表中已存在该接口信息，请先删除！！！")
                key = input("请确认是否删除重录（删除重建：1,不删除退出：0）")
                if key == '1':
                    del_sql = "delete from `datarunner`.`dy_data_node` where `ds_code` = '%s' AND `node_en_name`= '%s'" % (
                    ds_code, node_en_name)
                    cur1.execute(del_sql)
                    print("数据删除成功!!!")
                    print("开始向`datarunner`.`dy_data_node`表新增网关节点数据信息. group: {0},  interfaceId:{1}".format(ds_code,node_en_name))
                    sql_datarunner = "INSERT INTO `datarunner`.`dy_data_node`(`ds_code`, `cache_table_name`, `node_code`, `node_en_name`, `node_ch_name`, `is_cache`, `cache_day`, `is_login`, `is_callback`, `find_cache_script`, `state`, `kafka_topic`, `subscribe_time`, `server_address`, `datanode_type`, `remarks`, `time_out`, `db_group`, `is_remote`, `is_turn_syn`, `version`, `application`, `address`, `data_source_id`, `is_connect_rules`, `old_method`, `res_sample`, `max_concurrent`, `node_version`, `data_version`, `current_status`, `daily_visits`, `cache_type`, `encrypt_script`, `res_store_tablename`, `connect_proxy`, `max_flow`, `query_more_ds`, `outside_push`, `query_cache`, `do_encrypt`, `account`, `secret_key`, `username`, `password`, `sample`, `subsequent_call`, `pre_call`, `is_product_daily_visits_effective`, `node_type`) VALUES ('%s', '%s', '%s', '%s', '%s', 1, %s, %s, %s, null, '%s', null, %s, null, '%s', '',%s, '', %s, %s, '%s', null, null, %s, b'1', NULL, NULL, 0, '%s', %s, '%s', %s, 'HBASE', NULL, '%s', 0, 500, 0, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);"%(datagateway_info[0][0],datagateway_info[0][1],datagateway_info[0][2],datagateway_info[0][3],datagateway_info[0][4],datagateway_info[0][5],datagateway_info[0][6],datagateway_info[0][7],datagateway_info[0][8],datagateway_info[0][9],datagateway_info[0][10],datagateway_info[0][11],datagateway_info[0][12],datagateway_info[0][13],datagateway_info[0][14],datagateway_info[0][15],datagateway_info[0][16],datagateway_info[0][17],datagateway_info[0][18],datagateway_info[0][19],datagateway_info[0][20])
                    cur1.execute(sql_datarunner)
                    print("数据插入完成，Success!!!")
                    conn.commit()
                    refresh.post()
                    print("mock节点刷新完成！！！")
            else:
                print("开始向`datarunner`.`dy_data_node`表新增网关节点数据信息. group: {0},  interfaceId:{1}".format(ds_code,
                                                                                                       node_en_name))
                sql_datarunner = "INSERT INTO `datarunner`.`dy_data_node`(`ds_code`, `cache_table_name`, `node_code`, `node_en_name`, `node_ch_name`, `is_cache`, `cache_day`, `is_login`, `is_callback`, `find_cache_script`, `state`, `kafka_topic`, `subscribe_time`, `server_address`, `datanode_type`, `remarks`, `time_out`, `db_group`, `is_remote`, `is_turn_syn`, `version`, `application`, `address`, `data_source_id`, `is_connect_rules`, `old_method`, `res_sample`, `max_concurrent`, `node_version`, `data_version`, `current_status`, `daily_visits`, `cache_type`, `encrypt_script`, `res_store_tablename`, `connect_proxy`, `max_flow`, `query_more_ds`, `outside_push`, `query_cache`, `do_encrypt`, `account`, `secret_key`, `username`, `password`, `sample`, `subsequent_call`, `pre_call`, `is_product_daily_visits_effective`, `node_type`) VALUES ('%s', '%s', '%s', '%s', '%s', 1, %s, %s, %s, null, '%s', null, %s, null, '%s', '',%s, '', %s, %s, '%s', null, null, %s, b'1', NULL, NULL, 0, '%s', %s, '%s', %s, 'HBASE', NULL, '%s', 0, 500, 0, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);" % (
                datagateway_info[0][0], datagateway_info[0][1], datagateway_info[0][2], datagateway_info[0][3],
                datagateway_info[0][4], datagateway_info[0][5], datagateway_info[0][6], datagateway_info[0][7],
                datagateway_info[0][8], datagateway_info[0][9], datagateway_info[0][10], datagateway_info[0][11],
                datagateway_info[0][12], datagateway_info[0][13], datagateway_info[0][14], datagateway_info[0][15],
                datagateway_info[0][16], datagateway_info[0][17], datagateway_info[0][18], datagateway_info[0][19],
                datagateway_info[0][20])
                cur1.execute(sql_datarunner)
                print("数据插入完成，Success!!!")
                conn.commit()
                refresh.post()
                print("mock节点刷新完成！！！")
    else:
        print("do_encrypt 字段值输入错误,程序退出!!!!!")


if __name__=='__main__':

    getParam()



