from flask import Flask,render_template,request
from mock_refresh import postrequests
import pymysql,time,datetime
refresh = postrequests()

app = Flask(__name__)

@app.route('/',methods=['POST','GET'])
def index():
    conn = pymysql.connect(
        host='10.1.48.203',
        port=3306,
        user='root',
        password='Jtv4NE1l',
        db='datagateway',
        charset='utf8'
    )
    cur = conn.cursor()
    sql_datagateway = "SELECT distinct ds_code FROM `datagateway`.`dy_data_node`"
    cur.execute(sql_datagateway)
    datagateway_info = cur.fetchall()
    data = []
    for code in datagateway_info:
        data_temp = {}
        data_temp["ds_code"] = code[0]
        data.append(data_temp)
    if request.method == 'GET':
        return render_template('contact.html', data=data)

@app.route('/addinfo/mock',methods=['POST','GET'])
def addinfo():
    # 游标对象：用于执行查询和获取结果
    # 连接数据库
    conn = pymysql.connect(
        host='10.1.48.203',
        port=3306,
        user='root',
        password='Jtv4NE1l',
        db='datagateway',
        charset='utf8'
    )
    conn1 = pymysql.connect(
        host='10.1.48.203',
        port=3306,
        user='root',
        password='Jtv4NE1l',
        db='datarunner',
        charset='utf8'
    )
    cur = conn.cursor()
    # 游标对象：用于执行查询和获取结果
    cur1 = conn1.cursor()
    print(request.form)
    ds_code = request.form.get("group")
    node_en_name = request.form.get("interfaceId")
    # 从网关表获取字段值
    sql_datagateway = "SELECT ds_code,cache_table_name,node_code,node_en_name,node_ch_name,cache_day,is_login,is_callback,state,subscribe_time,datanode_type,time_out,is_remote,is_turn_syn,version,data_source_id,node_version,data_version,current_status,daily_visits,res_store_tablename FROM `datagateway`.`dy_data_node` WHERE `ds_code` = '%s' AND `node_en_name`= '%s' ORDER BY `create_date` DESC " % (
    ds_code, node_en_name)
    cur.execute(sql_datagateway)
    datagateway_info = cur.fetchall()

    # 判断datarunner库的表是否已存在接口信息
    sql_data = "select ds_code,node_en_name from `datarunner`.`dy_data_node` where `ds_code` = '%s' AND `node_en_name`= '%s'" % (
    ds_code, node_en_name)
    cur1.execute(sql_data)
    data = cur1.fetchall()
    do_encrypt = request.form.get("do_encript")
    if do_encrypt == '0' or do_encrypt == '':
        if len(datagateway_info) < 1:
            response_code = 300000
            er_msg = '网关表无此接口信息，请检查后再执行！！！'
            return {"code": response_code, "message": er_msg}
        else:
            if len(data) > 0:
                response_code = 300000
                er_msg = '`datarunner`.`dy_data_node` 表中已存在该接口信息，请先删除！！！'
                return {"code":response_code,"message":er_msg}
            else:
                sql_datarunner = "INSERT INTO `datarunner`.`dy_data_node`(`ds_code`, `cache_table_name`, `node_code`, `node_en_name`, `node_ch_name`, `is_cache`, `cache_day`, `is_login`, `is_callback`, `find_cache_script`, `state`, `kafka_topic`, `subscribe_time`, `server_address`, `datanode_type`, `remarks`, `time_out`, `db_group`, `is_remote`, `is_turn_syn`, `version`, `application`, `address`, `data_source_id`, `is_connect_rules`, `old_method`, `res_sample`, `max_concurrent`, `node_version`, `data_version`, `current_status`, `daily_visits`, `cache_type`, `encrypt_script`, `res_store_tablename`, `connect_proxy`, `max_flow`, `query_more_ds`, `outside_push`, `query_cache`, `do_encrypt`, `account`, `secret_key`, `username`, `password`, `sample`, `subsequent_call`, `pre_call`, `is_product_daily_visits_effective`, `node_type`) VALUES ('%s', '%s', '%s', '%s', '%s', 1, %s, %s, %s, null, '%s', null, %s, null, '%s', '',%s, '', %s, %s, '%s', null, null, %s, b'1', NULL, NULL, 0, '%s', %s, '%s', %s, 'HBASE', NULL, '%s', 0, 500, 0, NULL, NULL, %s, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);" % (
                    datagateway_info[0][0], datagateway_info[0][1], datagateway_info[0][2], datagateway_info[0][3],
                    datagateway_info[0][4], datagateway_info[0][5], datagateway_info[0][6], datagateway_info[0][7],
                    datagateway_info[0][8], datagateway_info[0][9], datagateway_info[0][10],
                    datagateway_info[0][11],
                    datagateway_info[0][12], datagateway_info[0][13], datagateway_info[0][14],
                    datagateway_info[0][15],
                    datagateway_info[0][16], datagateway_info[0][17], datagateway_info[0][18],
                    datagateway_info[0][19],
                    datagateway_info[0][20], do_encrypt)
                cur1.execute(sql_datarunner)
                response_code = 200
                er_msg = '节点数据添加成功！！mock节点已刷新！！'
                conn1.commit()
                conn.close()
                conn1.close()
                refresh.post()
                print(er_msg)
                return {"code":response_code,"message":er_msg}


    elif do_encrypt == '1':
        if len(datagateway_info) < 1:
            response_code = 300000
            er_msg = '网关表无此接口信息，请检查后再执行！！！'
            return {"code": response_code, "message": er_msg}
        else:
            if len(data) > 0:
                response_code = 300000
                er_msg = '`datarunner`.`dy_data_node` 表中已存在该接口信息，请先删除！！！'
                return {"code":response_code,"message":er_msg}

            else:
                    sql_datarunner = "INSERT INTO `datarunner`.`dy_data_node`(`ds_code`, `cache_table_name`, `node_code`, `node_en_name`, `node_ch_name`, `is_cache`, `cache_day`, `is_login`, `is_callback`, `find_cache_script`, `state`, `kafka_topic`, `subscribe_time`, `server_address`, `datanode_type`, `remarks`, `time_out`, `db_group`, `is_remote`, `is_turn_syn`, `version`, `application`, `address`, `data_source_id`, `is_connect_rules`, `old_method`, `res_sample`, `max_concurrent`, `node_version`, `data_version`, `current_status`, `daily_visits`, `cache_type`, `encrypt_script`, `res_store_tablename`, `connect_proxy`, `max_flow`, `query_more_ds`, `outside_push`, `query_cache`, `do_encrypt`, `account`, `secret_key`, `username`, `password`, `sample`, `subsequent_call`, `pre_call`, `is_product_daily_visits_effective`, `node_type`) VALUES ('%s', '%s', '%s', '%s', '%s', 1, %s, %s, %s, null, '%s', null, %s, null, '%s', '',%s, '', %s, %s, '%s', null, null, %s, b'1', NULL, NULL, 0, '%s', %s, '%s', %s, 'HBASE', NULL, '%s', 0, 500, 0, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);" % (
                    datagateway_info[0][0], datagateway_info[0][1], datagateway_info[0][2], datagateway_info[0][3],
                    datagateway_info[0][4], datagateway_info[0][5], datagateway_info[0][6], datagateway_info[0][7],
                    datagateway_info[0][8], datagateway_info[0][9], datagateway_info[0][10],
                    datagateway_info[0][11], datagateway_info[0][12], datagateway_info[0][13],
                    datagateway_info[0][14], datagateway_info[0][15], datagateway_info[0][16],
                    datagateway_info[0][17], datagateway_info[0][18], datagateway_info[0][19],
                    datagateway_info[0][20])
                    cur1.execute(sql_datarunner)
                    response_code = 200
                    er_msg = "节点数据添加成功！！mock节点已刷新！！"
                    conn1.commit()
                    conn.close()
                    conn1.close()
                    refresh.post()
                    return {"code": response_code, "message": er_msg}
    else:
        response_code = 300000
        er_msg = "加密字段输入错误，请重新输入(0：否，1：是)"
        return {"code": response_code, "message": er_msg}


@app.route('/delinfo/mock', methods=['POST', 'GET'])
def delinfo():
    # 游标对象：用于执行查询和获取结果
    conn1 = pymysql.connect(
        host='10.1.48.203',
        port=3306,
        user='root',
        password='Jtv4NE1l',
        db='datarunner',
        charset='utf8'
    )
    cur1 = conn1.cursor()    # 判断datarunner库的表是否已存在接口信息
    ds_code = request.form.get("group_rm")
    node_en_name = request.form.get("interfaceId_rm")
    sql_data = "select ds_code,node_en_name from `datarunner`.`dy_data_node` where `ds_code` = '%s' AND `node_en_name`= '%s'" % (
    ds_code, node_en_name)
    cur1.execute(sql_data)
    data = cur1.fetchall()
    if len(data) > 0:
        del_sql = "delete from `datarunner`.`dy_data_node` where `ds_code` = '%s' AND `node_en_name`= '%s'" % (
        ds_code, node_en_name)
        cur1.execute(del_sql)
        conn1.commit()
        conn1.close()
        response_code = 200 #数据删除成功
        er_msg = '`datarunner`.`dy_data_node` 表中数据删除成功！！！'
        return {"code": response_code, "message": er_msg}
    else:
        response_code = 300000 #datarunner表无数据
        er_msg = '`datarunner`.`dy_data_node` 表中不存在节点数据，请检查！！！'
        return {"code": response_code, "message": er_msg}


if __name__ == '__main__':
    app.run(host="192.168.30.43")