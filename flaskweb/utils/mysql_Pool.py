import pymysql
import mysql.connector
from dbutils.pooled_db import PooledDB
import threading
import logging

import configparser
from _log.log import logger

# 读取数据库配置信息
config = configparser.ConfigParser()
config.read('./db.conf', encoding='UTF-8')

# 全局连接池缓存：{config_name: PooledDB}
_pool_cache = {}
_pool_lock = threading.Lock()


def get_pool(session):
    """获取或创建连接池（单例模式）"""
    if session not in _pool_cache:
        with _pool_lock:
            if session not in _pool_cache:
                _pool_cache[session] = _create_pool(session)
    return _pool_cache[session]


def _create_pool(session):
    """创建新的连接池"""
    cfg = config.get
    pool = PooledDB(
        creator=mysql.connector,
        maxconnections=int(cfg(session, "maxconnections")),
        mincached=int(cfg(session, "mincached")),
        maxcached=int(cfg(session, "maxcached")),
        blocking=False,  # 连接耗尽时直接报错，不阻塞等待
        ping=1,  # 检查连接是否可用
        host=cfg(session, "host"),
        port=int(cfg(session, "port")),
        user=cfg(session, "user"),
        password=cfg(session, "password"),
        database=cfg(session, "database"),
        charset='utf8mb4',
        connect_timeout=10,  # 连接超时 10 秒
        # read_timeout=30,  # 读超时 30 秒
        # write_timeout=30,  # 写超时 30 秒
    )
    logger.info(f"创建数据库连接池: {session}")
    return pool


class MySQLConnection(object):
    """
    数据库连接池代理对象
    
    使用方式：
    - 查询参数为元组：sql = "select * from t where id=%s", params=(1,)
    - 查询参数为字典：sql = "select * from t where id=%(id)s", params={"id": 1}
    """

    def __init__(self, session):
        self.pool = get_pool(session)
        self.session = session
        self._init_connection()

    def _init_connection(self):
        """从连接池获取连接"""
        try:
            self.connect = self.pool.connection()
            self.cursor = self.connect.cursor()
        except Exception as e:
            logger.error(f"获取数据库连接失败 [{self.session}]: {e}")
            raise

    def get_one(self, sql, params=None):
        """返回一条符合条件的查询结果"""
        try:
            self.cursor.execute(sql, params or ())
            result = self.cursor.fetchone()
            return result
        except Exception as e:
            logger.error(f'查询失败 [{self.session}]: {sql} - {e}')
            return None

    def get_all(self, sql, params=None):
        """返回全部符合条件的查询结果"""
        try:
            self.cursor.execute(sql, params or ())
            result = self.cursor.fetchall()
            return result
        except Exception as e:
            logger.error(f'查询失败 [{self.session}]: {sql} - {e}')
            return []

    def execute_many(self, sql, params):
        """批量执行"""
        result = 1
        error = ''
        try:
            self.cursor.executemany(sql, params)
            self.connect.commit()
        except Exception as e:
            logger.error(f'批量执行失败 [{self.session}]: {e}')
            result = 0
            error = e
            self.connect.rollback()
        return result, error

    def __edit(self, sql, params=None):
        """执行增删改操作"""
        result = 1
        error = ''
        try:
            self.cursor.execute(sql, params or ())
            self.connect.commit()
        except Exception as e:
            logger.error(f'执行失败 [{self.session}]: {sql} - {e}')
            result = 0
            error = e
            self.connect.rollback()
        return result, error

    def insert(self, sql, params=None):
        return self.__edit(sql, params)

    def delete(self, sql, params=None):
        return self.__edit(sql, params)

    def update(self, sql, params=None):
        return self.__edit(sql, params)

    def truncate(self, sql):
        return self.__edit(sql)

    def commit(self):
        self.connect.commit()

    def rollback(self):
        self.connect.rollback()

    def close(self):
        """释放连接回连接池"""
        try:
            if self.cursor:
                self.cursor.close()
            if self.connect:
                self.connect.close()
        except Exception as e:
            logger.error(f'关闭连接失败 [{self.session}]: {e}')
