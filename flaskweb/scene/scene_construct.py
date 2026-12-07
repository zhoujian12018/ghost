import json
import datetime
from _log.log import logger
from utils.mysql_Pool import MySQLConnection
from services.data_constructor import DataConstructor


conn = MySQLConnection('master')
conn1 = MySQLConnection('testdb')


def getscene_Param(id, num, db_name, tb_name, data_column, target_tb, task_id, do_truncate):
    """单场景数据构造"""
    constructor = DataConstructor({
        'conn': conn,
        'conn1': conn1,
        'update_table': 'scene_menu',
        'db_name': db_name,
        'tb_name': tb_name,
    })
    
    # 处理主键冲突
    constructor.check_and_handle_primary_key(data_column)
    
    flag, err_msg = constructor.execute(task_id, num, data_column, do_truncate)
    return flag, err_msg


def getbig_Param(subtask_id_list, task_id, target_tb, do_truncate):
    """批量场景数据构造"""
    global result, err_msg, flag, msg
    
    flag = 1
    err_msg = ''
    msg = ''
    
    if do_truncate == 1:
        truncate_table = "truncate table fmrealtimedb.{0}".format(target_tb)
        conn.truncate(truncate_table)
    
    sql_status = "update mongqi.scene_menu set status=2,msg='' where id={0} ".format(task_id)
    conn.update(sql_status)
    
    for id in subtask_id_list:
        sql_json = "select db_type,data_json from mongqi.data_menu  where id=%d " % id
        data = conn.get_all(sql_json)
        data_json = json.loads(data[0][1])
        num = data_json["num"]
        db_name = data_json["db_name"]
        tb_name = data_json["tb_name"]
        data_column = data_json["dataList"]
        
        constructor = DataConstructor({
            'conn': conn,
            'conn1': conn1,
            'update_table': 'scene_menu',
            'db_name': db_name,
            'tb_name': tb_name,
        })
        
        # 处理主键冲突
        constructor.check_and_handle_primary_key(data_column)
        
        logger.info("本轮构造数据条数:%d 条" % num)
        
        try:
            success, err_msg = constructor.execute(id, num, data_column)
            if success == 0:
                flag = 0
                end_time = datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S')
                sql = "update mongqi.scene_menu set status=0,msg='%s',update_time='%s' where id=%d " % (
                    str(err_msg).replace("'", '"'), end_time, task_id)
                conn.update(sql)
                return flag, err_msg
            
            reslt_msg = "执行成功！！共向mysql表%s.%s构造%s条数据;\n" % (db_name, tb_name, num)
            logger.info("执行结束：%s" % reslt_msg)
            msg += reslt_msg
            
        except Exception as e:
            logger.error(e)
            flag = 0
            err_msg = str(e)
            end_time = datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S')
            sql = "update mongqi.scene_menu set status=0,msg='%s',update_time='%s' where id=%d " % (
                str(err_msg).replace("'", '"'), end_time, task_id)
            conn.update(sql)
    
    if flag == 1:
        end_time = datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S')
        sql = "update mongqi.scene_menu set status=1,msg='%s',update_time='%s' where id=%d " % (
            msg, end_time, task_id)
        conn.update(sql)
    
    return flag, err_msg
