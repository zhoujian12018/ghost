import base64
import logging
import time
from typing import List, Dict, Tuple
from dbutils.pooled_db import PooledDB
import pymysql


class MySQLBulkInserter:
    def __init__(self,
                 host: str,
                 user: str,
                 password: str,
                 database: str,
                 port: int = 3306,
                 batch_size: int = 5000,
                 max_retries: int = 3):
        """
        高效批量插入器
        :param batch_size: 每批插入记录数（建议500-5000）
        :param max_retries: 最大重试次数
        """
        self.batch_size = batch_size
        self.max_retries = max_retries

        # 初始化连接池
        self.pool = PooledDB(
            creator=pymysql,
            host=host,
            port=port,
            user=user,
            password=password,
            database=database,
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

    def _generate_batch_sql(self, table: str, columns: List[str], data: List[Tuple]) -> str:
        """生成原生批量插入SQL"""
        values = ','.join([str(tuple(row)) for row in data])
        return f"INSERT INTO {table} ({','.join(columns)}) VALUES {values}"

    def _execute_batch(self, conn, sql: str) -> bool:
        """执行单批插入（带重试机制）"""
        for attempt in range(self.max_retries):
            try:
                with conn.cursor() as cursor:
                    cursor.execute(sql)
                    conn.commit()
                    return True
            except pymysql.Error as e:
                conn.rollback()
                if attempt == self.max_retries - 1:
                    raise
                logging.warning(f"插入失败，正在重试... ({str(e)})")
                time.sleep(2 ** attempt)
        return False

    def bulk_insert(self, table: str, columns: List[str], data: List[Tuple]) -> Tuple[int, int]:
        """
        执行批量插入
        :return: (成功数量, 失败数量)
        """
        total = len(data)
        success = 0
        failures = 0

        conn = self.pool.connection()
        try:
            # 禁用自动提交
            conn.autocommit(False)

            # 分批次处理
            for i in range(0, total, self.batch_size):
                batch = data[i:i + self.batch_size]
                sql = self._generate_batch_sql(table, columns, batch)

                if self._execute_batch(conn, sql):
                    success += len(batch)
                    logging.info(f"已插入批次 {i // self.batch_size + 1}, 累计 {success} 条")
                else:
                    failures += len(batch)

        finally:
            conn.close()

        return success, failures

    @staticmethod
    def generate_test_data(num: int) -> List[Tuple]:
        """生成测试数据（姓名，年龄，邮箱）"""
        return [
            (f"user_{i}", i % 90 + 10, f"user_{i}@test.com")
            for i in range(num)
        ]


if __name__ == "__main__":
    # # 配置参数
    # config = {
    #     "host": "10.1.48.203",
    #     "user": "root",
    #     "password": "Jtv4NE1l",
    #     "database": "test_db",
    #     "port": 3306,
    #     "batch_size": 10000  # 根据服务器性能调整
    # }
    #
    # # 初始化插入器
    # inserter = MySQLBulkInserter(**config)
    #
    # # 生成测试数据（50万条）
    # test_data = MySQLBulkInserter.generate_test_data(500000)
    #
    # # 执行批量插入
    # start_time = time.time()
    # success, failures = inserter.bulk_insert(
    #     table="users",
    #     columns=["name", "age", "email"],
    #     data=test_data
    # )
    #
    # # 输出结果
    # elapsed = time.time() - start_time
    # logging.info(f"插入完成 | 成功: {success} 失败: {failures}")
    # logging.info(f"总耗时: {elapsed:.2f}s | 吞吐量: {success / elapsed:.0f}条/秒")
    passwd = base64.b64encode('Fmyh@123'.encode('utf-8')).decode()
    print(passwd)