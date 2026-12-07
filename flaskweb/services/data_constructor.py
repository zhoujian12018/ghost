import sys
import os
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

import json
import datetime
from utils.mysql_Pool import MySQLConnection
from _log.log import logger
from utils.data_generators import generate_value


class DataConstructor:
    """统一数据构造服务"""
    
    BATCH_SIZE = 5000
    LARGE_DATA_THRESHOLD = 10000
    
    def __init__(self, config):
        """
        初始化构造器
        config 包含:
        - conn: 日志数据库连接 (MySQLConnection)
        - conn1: 目标数据库连接 (MySQLConnection)
        - update_table: 状态更新表名 (data_menu/scene_menu)
        - db_name: 目标数据库名
        - tb_name: 目标表名
        """
        self.conn = config['conn']
        self.conn1 = config['conn1']
        self.update_table = config['update_table']
        self.db_name = config['db_name']
        self.tb_name = config['tb_name']
    
    def build_insert_params(self, data_column):
        """构建 INSERT 语句的列名和参数占位符"""
        colum_list = [col["COLUMN_NAME"] for col in data_column]
        colum_list_str = "(" + ','.join(colum_list) + ")"
        parm_list_str = "(" + ','.join(['%s'] * len(data_column)) + ")"
        return colum_list_str, parm_list_str
    
    def generate_batch_data(self, data_column, start_index, count):
        """生成一批数据"""
        param = []
        j = start_index
        for _ in range(count):
            data_list = []
            for column_info in data_column:
                method = int(column_info["method"])
                data_value = column_info.get("data_value")
                value = generate_value(method, data_value, j, column_info)
                data_list.append(value)
            param.append(tuple(data_list))
            j += 1
        return param
    
    def check_and_handle_primary_key(self, data_column):
        """检查并处理主键冲突（删除或清空表）"""
        for column_info in data_column:
            if column_info["COLUMN_KEY"] == 'PRI':
                query_sql = "select count(1) from {0}.{1} where {2} >={3}".format(
                    self.db_name, self.tb_name,
                    column_info["COLUMN_NAME"],
                    column_info["data_value"]
                )
                tar_num = self.conn1.get_one(query_sql)[0]
                if int(tar_num) <= 10000:
                    del_sql = "delete from {0}.{1} where {2} >={3}".format(
                        self.db_name, self.tb_name,
                        column_info["COLUMN_NAME"],
                        column_info["data_value"]
                    )
                    self.conn1.delete(del_sql)
                else:
                    truncate_sql = "truncate table {0}.{1}".format(self.db_name, self.tb_name)
                    self.conn1.truncate(truncate_sql)
    
    def insert_batch(self, colum_list, parm_list, param, batch_num, total_count):
        """批量插入数据"""
        sql_insert = "INSERT INTO %s.%s %s VALUES %s" % (self.db_name, self.tb_name, colum_list, parm_list)
        result = self.conn1.execute_many(sql_insert, param)
        if result[0] == 0:
            err_msg = "%s.%s 造数异常：%s" % (self.db_name, self.tb_name, str(result[1]))
            logger.error(err_msg)
            return 0, err_msg
        logger.info("插入第%s 批数据成功，条数：%s" % (batch_num, total_count))
        return 1, ''
    
    def insert_single(self, colum_list, data_list):
        """单条插入数据"""
        sql_insert = "INSERT INTO %s.%s %s VALUES %s" % (
            self.db_name, self.tb_name,
            colum_list,
            tuple(data_list)
        )
        result = self.conn1.insert(sql_insert)
        if result[0] == 0:
            err_msg = "%s.%s 造数异常：%s" % (self.db_name, self.tb_name, str(result[1]))
            logger.error(err_msg)
            return 0, err_msg
        return 1, ''
    
    def update_status(self, task_id, status, msg):
        """更新任务状态"""
        time_now = datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S')
        if status == 1:
            sql = "update mongqi.%s set status=1,msg='%s',update_time='%s' where id=%d" % (
                self.update_table, msg, time_now, task_id
            )
        else:
            sql = "update mongqi.%s set status=0,msg='%s',update_time='%s' where id=%d" % (
                self.update_table, str(msg).replace("'", '"'), time_now, task_id
            )
        self.conn.update(sql)
    
    def execute(self, task_id, num, data_column, do_truncate=0):
        """
        执行数据构造
        返回: (flag, err_msg)
        """
        logger.info("本轮构造数据条数:%d 条" % num)
        
        if num > self.LARGE_DATA_THRESHOLD:
            return self._execute_large(num, data_column, task_id)
        else:
            return self._execute_small(num, data_column, task_id)
    
    def _execute_large(self, num, data_column, task_id):
        """大数据量构造（分批插入）"""
        try:
            colum_list, parm_list = self.build_insert_params(data_column)
            count = self.BATCH_SIZE
            rec_num = int(num / count)
            j = 0
            
            for a in range(rec_num):
                start_time = datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S')
                logger.info('第%s 批开始时间：%s' % (a + 1, start_time))
                
                param = self.generate_batch_data(data_column, j, count)
                j += count
                
                success, err_msg = self.insert_batch(colum_list, parm_list, param, a + 1, count)
                if success == 0:
                    return 0, err_msg
                
                end_time = datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S')
                logger.info('第%s 批结束时间：%s' % (a + 1, end_time))
            
            msg = "执行成功！！共向 mysql 表%s.%s 构造%s 条数据" % (self.db_name, self.tb_name, num)
            logger.info("执行结束：%s" % msg)
            self.update_status(task_id, 1, msg)
            return 1, ''
            
        except Exception as e:
            logger.error(e)
            err_msg = str(e)
            self.update_status(task_id, 0, err_msg)
            return 0, err_msg
    
    def _execute_small(self, num, data_column, task_id):
        """小数据量构造（逐条插入）"""
        try:
            colum_list, _ = self.build_insert_params(data_column)
            start_time = datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S')
            logger.info('开始时间：%s' % start_time)
            
            j = 0
            result = 1
            
            for i in range(num):
                data_list = []
                for column_info in data_column:
                    method = int(column_info["method"])
                    data_value = column_info.get("data_value")
                    value = generate_value(method, data_value, j, column_info)
                    data_list.append(value)
                
                success, err_msg = self.insert_single(colum_list, data_list)
                if success == 0:
                    return 0, err_msg
                
                j += 1
            
            end_time = datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S')
            logger.info('结束时间：%s' % end_time)
            
            msg = "执行成功！！共向 mysql 表%s.%s 构造%s 条数据" % (self.db_name, self.tb_name, num)
            logger.info("执行结束：%s" % msg)
            self.update_status(task_id, 1, msg)
            return 1, ''
            
        except Exception as e:
            logger.error(e)
            err_msg = str(e)
            self.update_status(task_id, 0, err_msg)
            return 0, err_msg
