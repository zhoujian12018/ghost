import pymysql
from _log.log import logger
from utils.mysql_Pool import MySQLConnection
from services.data_constructor import DataConstructor


def getParam(id, num, db_name, tb_name, data_column, id_max):
    """数据构造入口 - MySQL 模式"""
    conn = MySQLConnection('master')
    conn1 = MySQLConnection('testdb')
    
    constructor = DataConstructor({
        'conn': conn,
        'conn1': conn1,
        'update_table': 'data_menu',
        'db_name': db_name,
        'tb_name': tb_name,
    })
    
    flag, err_msg = constructor.execute(id, num, data_column)
    
    if flag == 1:
        msg = "执行成功！！共向mysql表%s.%s构造%s条数据" % (db_name, tb_name, num)
        logger.info("执行结束：%s" % msg)
        sql = "update mongqi.data_menu set status=1,msg='%s' where id=%d " % (msg, id)
        sql_exec_logs = "update mongqi.exec_logs set status=1,msg='%s' where id=%d " % (msg, id_max)
    else:
        logger.error("失败原因：%s" % err_msg)
        sql = "update mongqi.data_menu set status=0,msg='%s' where id=%d " % (str(err_msg).replace("'", '"'), id)
        sql_exec_logs = "update mongqi.exec_logs set status=0,msg='%s' where id=%d " % (str(err_msg).replace("'", '"'), id_max)
    
    cur = conn.cursor()
    cur.execute(sql)
    cur.execute(sql_exec_logs)
    conn.commit()
    conn.close()
    conn1.close()
    
    return flag, err_msg
