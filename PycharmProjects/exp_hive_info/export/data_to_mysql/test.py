import datetime
import logging
import time
from typing import List, Dict
import pymysql
from dbutils.pooled_db import PooledDB


class MySQLBatchInserter:
    def __init__(self, host: str, port: int, user: str, password: str, database: str):
        """
        初始化数据库连接池
        配置说明：
        - mincached: 启动时创建的空闲连接数
        - maxcached: 池中空闲连接的最大数量
        - maxconnections: 池的最大连接数
        - blocking: 超过最大连接数时阻塞等待
        - ping: 每次连接时检查服务可用性
        """
        self.pool = PooledDB(
            creator=pymysql,
            host=host,
            port=port,
            user=user,
            password=password,
            database=database,
            autocommit=False,
            mincached=3,
            maxcached=10,
            maxconnections=20,
            blocking=True,
            ping=1
        )

        # 配置日志
        logging.basicConfig(
            format='%(asctime)s - %(levelname)s - %(message)s',
            level=logging.INFO
        )

    def _get_connection(self):
        """获取数据库连接（带重试机制）"""
        retries = 3
        for i in range(retries):
            try:
                conn = self.pool.connection()
                conn.ping(reconnect=True)  # 检查连接有效性
                return conn
            except pymysql.Error as e:
                if i == retries - 1:
                    raise
                logging.warning(f"连接失败，正在重试... ({str(e)})")
                time.sleep(2 ** i)
        raise ConnectionError("无法获取数据库连接")

    def batch_insert(self, table: str, columns: List[str], data: List[Dict], batch_size: int = 1000):
        """
        执行批量插入
        :param table: 目标表名
        :param columns: 插入字段列表
        :param data: 数据字典列表
        :param batch_size: 每批插入数量
        """
        if not data:
            return

        # 构建SQL模板
        cols = ', '.join(columns)
        placeholders = ', '.join(['%s'] * len(columns))
        sql = f"INSERT INTO {table} ({cols}) VALUES ({placeholders})"

        total = 0
        conn = None
        try:
            conn = self._get_connection()
            cursor = conn.cursor()

            # 分批处理
            for i in range(0, len(data), batch_size):
                batch = data[i:i + batch_size]
                values = [
                    [item[col] for col in columns]
                    for item in batch
                ]

                try:
                    cursor.executemany(sql, values)
                    conn.commit()
                    total += len(batch)
                    logging.info(f"已插入批次 {i // batch_size + 1}, 累计 {total} 条")
                except pymysql.Error as e:
                    conn.rollback()
                    logging.error(f"插入失败: {str(e)}")
                    raise

        finally:
            if conn:
                conn.close()

    @staticmethod
    def generate_test_data(num: int) -> List[Dict]:
        """生成测试数据"""
        return [
            {
                "name": f"user_{i}",
                "age": i % 90 + 10,
                "email": f"user_{i}@test.com",
                "created_at": datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S")
            }
            for i in range(num)
        ]


if __name__ == "__main__":
    # 配置数据库参数
    config = {
        "host": "10.1.48.203",
        "port": 3306,
        "user": "root",
        "password": "Jtv4NE1l",
        "database": "test_db"
    }

    # 初始化插入器
    inserter = MySQLBatchInserter(**config)

    # 生成测试数据（10万条）
    test_data = MySQLBatchInserter.generate_test_data(100000)

    # 执行批量插入（每批5000条）
    inserter.batch_insert(
        table="users",
        columns=["name", "age", "email", "created_at"],
        data=test_data,
        batch_size=5000
    )
