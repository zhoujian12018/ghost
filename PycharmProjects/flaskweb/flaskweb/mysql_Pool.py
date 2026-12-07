import pymysql
import mysql.connector
from dbutils.pooled_db import PooledDB
import threading
import logging

import configparser
from _log.log import logger

# 读取数据库配置信息
lock = threading.Lock()
config = configparser.ConfigParser()

config.read('./db.conf', encoding='UTF-8')

sections = config.sections()



class MySQLConnection(object):
    """

    数据库连接池代理对象

    查询参数主要有两种类型

    第一种：传入元祖类型,例如(,),这种方式主要是替代SQL语句中的%s展位符号

    第二种: 传入字典类型,例如{"id":},此时我们的SQL语句需要使用键来代替展位符,例如：%(name)s

    """

    def __init__(self,sesion):
        maxconnections = config.get(sesion, "maxconnections")

        mincached = config.get(sesion, "mincached")

        maxcached = config.get(sesion, "maxcached")

        host = config.get(sesion, "host")

        port = config.get(sesion, "port")

        user = config.get(sesion, "user")

        password = config.get(sesion, "password")

        database = config.get(sesion, "database")
        databasePooled = PooledDB(creator=mysql.connector,

                                  maxconnections=int(maxconnections),

                                  mincached=int(mincached),

                                  maxcached=int(maxcached),

                                  blocking=True,

                                  # cursorclass=pymysql.cursors.DictCursor,

                                  host=host,

                                  port=int(port),

                                  user=user,

                                  password=password,

                                  database=database)
        self.connect = databasePooled.connection()

        self.cursor = self.connect.cursor()

        logging.debug("获取数据库连接对象成功,连接池对象:{}".format(str(self.connect)))

    def get_one(self, sql):  # 返回一条符合条件的查询结果
        result = 0
        try:
            lock.acquire()
            self.cursor.execute(sql)
            result = self.cursor.fetchone()
            lock.release()
        except Exception as e:
            logger.error('error : %s' % e)
        return result

    def get_all(self, sql):  # 返回全部符合条件的查询结果
        result = 1
        try:
            lock.acquire()
            self.cursor.execute(sql)
            result = self.cursor.fetchall()
            lock.release()
        except Exception as e:
            logger.error('error : %s' % e)
        return result

    def execute_many(self, sql,param):  # 返回全部符合条件的查询结果
        result = 1
        error = ''
        try:
            lock.acquire()
            self.cursor.executemany(sql,param)
            self.connect.commit()
            lock.release()
        except Exception as e:  # 如果操作失败，报出操作异常，且游标进行回滚
            logger.error('error : %s' % e)
            result = 0
            error = e
            self.connect.rollback()
            lock.release()
        return result, error

    def __edit(self, sql):  # 创建主函数
        result = 1  # 设置结果集，用于调用的时候做判断
        error = ''
        try:  # 这里是使用的try语句来尝试进行操作
            lock.acquire()
            self.cursor.execute(sql)
            self.connect.commit()  # 注意的是，如果是对数据库做了修改、删除、增加的操作，那么一定要commit提交，查询和创建表不需要提交
            lock.release()
        except Exception as e:  # 如果操作失败，报出操作异常，且游标进行回滚
            logger.error('error : %s' % e)
            result = 0
            error = e
            self.connect.rollback()
            lock.release()
        return result, error

    def insert(self, sql):
        return self.__edit(sql)  # 通过主函数的处理，来去执行sql语句

    def delete(self, sql):  # 删除语句
        return self.__edit(sql)

    def update(self, sql):  # 修改语句
        return self.__edit(sql)

    def truncate(self, sql):  # 清除语句
        return self.__edit(sql)

    def commit(self, param=None):

        """

        提交数据库

        :param param:

        :return:

        """

        if param == None:

            self.connect.commit()

        else:

            self.connect.rollback()

    def close(self):

        """

        关闭数据库连接

        :return:

        """

        if self.cursor:
            self.cursor.close()

        if self.connect:
            self.connect.close()

        logging.debug("释放数据库连接")

        return None
