import pymysql
import yaml
import logging
import os
from typing import List, Dict, Any, Tuple

# 配置日志
logging.basicConfig(level=logging.INFO, format='%(asctime)s - %(levelname)s - %(message)s')
logger = logging.getLogger(__name__)


class ConfigLoader:
    """加载配置文件"""

    def __init__(self, config_path: str = 'config.yaml'):
        self.config_path = config_path
        self.config = self._load_config()

    def _load_config(self) -> Dict:
        if not os.path.exists(self.config_path):
            raise FileNotFoundError(f"配置文件 {self.config_path} 不存在")
        with open(self.config_path, 'r', encoding='utf-8') as f:
            return yaml.safe_load(f)

    def get_databases(self) -> List[Dict]:
        return self.config.get('databases', [])

    def get_target_store(self) -> Dict:
        return self.config.get('target_store', {})


class DatabaseExtractor:
    """数据库元数据抽取器"""

    def __init__(self, config: Dict):
        self.config = config
        self.target_store_config = config.get('target_store', {})
        self.target_conn = None
        self.target_cursor = None

    def connect_target_db(self):
        """连接目标存储数据库"""
        try:
            self.target_conn = pymysql.connect(
                host=self.target_store_config['host'],
                port=self.target_store_config.get('port', 3306),
                user=self.target_store_config['user'],
                password=self.target_store_config['password'],
                database=self.target_store_config['database'],
                charset='utf8mb4'
            )
            self.target_cursor = self.target_conn.cursor()
            logger.info("成功连接到目标存储数据库")
        except Exception as e:
            logger.error(f"连接目标存储数据库失败: {e}")
            raise

    def close_target_db(self):
        """关闭目标存储数据库连接"""
        if self.target_cursor:
            self.target_cursor.close()
        if self.target_conn:
            self.target_conn.close()
        logger.info("目标存储数据库连接已关闭")

    def _clear_target_tables(self):
        """清空目标表"""
        try:
            self.target_cursor.execute(f"TRUNCATE TABLE `{self.target_store_config['table_db_info']}`")
            self.target_cursor.execute(f"TRUNCATE TABLE `{self.target_store_config['table_column_info']}`")
            self.target_conn.commit()
            logger.info("已清空目标表")
        except Exception as e:
            logger.error(f"清空目标表失败: {e}")
            raise

    def _get_all_dbs(self, source_conn, source_cursor) -> List[str]:
        """获取所有非系统数据库"""
        source_cursor.execute("SHOW DATABASES")
        all_dbs = [row[0] for row in source_cursor.fetchall()]
        system_dbs = {'mysql', 'performance_schema', 'information_schema', 'sys'}
        return [db for db in all_dbs if db not in system_dbs]

    def _get_tables(self, source_conn, source_cursor, db_name: str) -> List[str]:
        """获取指定数据库下的所有表"""
        # 使用反引号包裹数据库名，防止特殊字符问题
        sql = f"SHOW TABLES FROM `{db_name}`"
        source_cursor.execute(sql)
        tables = [row[0] for row in source_cursor.fetchall()]
        return tables

    def _get_columns(self, source_conn, source_cursor, table_name: str, db_name: str) -> List[Tuple]:
        """获取表的字段信息"""
        sql = """
            SELECT 
                COLUMN_NAME, 
                COLUMN_COMMENT, 
                COLUMN_TYPE, 
                COLUMN_KEY 
            FROM information_schema.COLUMNS 
            WHERE table_name = %s 
              AND table_schema = %s
        """
        source_cursor.execute(sql, (table_name, db_name))
        return source_cursor.fetchall()

    def _insert_db_info(self, db_id: int, db_name: str, tb_id: int, tb_name: str):
        """插入数据库和表的基本信息"""
        sql = f"""
            INSERT INTO `{self.target_store_config['table_db_info']}` 
            (db_id, db_name, tb_id, tb_name) 
            VALUES (%s, %s, %s, %s)
        """
        self.target_cursor.execute(sql, (db_id, db_name, tb_id, tb_name))
        self.target_conn.commit()

    def _insert_column_info(self, tb_id: int, column_name: str, remark: str, type_name: str, column_key: str):
        """插入字段信息"""
        # 清理特殊字符，防止 SQL 注入或格式错误
        clean_remark = remark.replace("'", '"').replace("\\", "\\\\") if remark else ""
        clean_type = type_name.replace("'", "") if type_name else ""

        sql = f"""
            INSERT INTO `{self.target_store_config['table_column_info']}` 
            (tb_id, COLUMN_NAME, type_name, COLUMN_KEY, remark) 
            VALUES (%s, %s, %s, %s, %s)
        """
        self.target_cursor.execute(sql, (tb_id, column_name, clean_type, column_key, clean_remark))
        self.target_conn.commit()

    def extract_metadata(self):
        """主抽取逻辑"""
        self.connect_target_db()
        self._clear_target_tables()

        databases_config = self.config.get('databases', [])

        for db_config in databases_config:
            db_name_alias = db_config.get('name')
            host = db_config.get('host')
            port = db_config.get('port', 3306)
            user = db_config.get('user')
            password = db_config.get('password')
            target_dbs_filter = db_config.get('target_dbs', [])

            logger.info(f"开始处理数据库实例: {host}:{port}")

            try:
                # 连接源数据库
                source_conn = pymysql.connect(
                    host=host,
                    port=port,
                    user=user,
                    password=password,
                    charset='utf8mb4'
                )
                source_cursor = source_conn.cursor()

                # 获取要抽取的数据库列表
                if target_dbs_filter:
                    dbs_to_process = [db for db in target_dbs_filter if db]
                else:
                    dbs_to_process = self._get_all_dbs(source_conn, source_cursor)

                db_id = 9001
                for db_name in dbs_to_process:
                    try:
                        # 检查数据库是否存在于源实例中
                        source_cursor.execute(
                            f"SELECT SCHEMA_NAME FROM information_schema.SCHEMATA WHERE SCHEMA_NAME = %s", (db_name,))
                        if not source_cursor.fetchone():
                            logger.warning(f"数据库 {db_name} 在实例 {host} 中不存在，跳过")
                            continue

                        tables = self._get_tables(source_conn, source_cursor, db_name)
                        logger.info(f"数据库 {db_name} 包含 {len(tables)} 个表")

                        tb_id = 1001
                        for tb_name in tables:
                            try:
                                # 插入表信息
                                self._insert_db_info(db_id, db_name, tb_id, tb_name)

                                # 获取字段信息
                                columns = self._get_columns(source_conn, source_cursor, tb_name, db_name)

                                for col in columns:
                                    col_name, remark, type_name, col_key = col
                                    self._insert_column_info(tb_id, col_name, remark, type_name, col_key)

                                tb_id += 1
                                logger.debug(f"成功抽取表: {db_name}.{tb_name}")

                            except Exception as e:
                                logger.error(f"抽取表 {db_name}.{tb_name} 失败: {e}")
                                continue

                        db_id += 1

                    except Exception as e:
                        logger.error(f"处理数据库 {db_name} 失败: {e}")
                        continue

                source_cursor.close()
                source_conn.close()
                logger.info(f"数据库实例 {host}:{port} 处理完成")

            except Exception as e:
                logger.error(f"连接数据库实例 {host}:{port} 失败: {e}")
                continue

        self.close_target_db()
        logger.info("所有数据库实例处理完毕")


if __name__ == '__main__':
    try:
        loader = ConfigLoader('config.yaml')
        extractor = DatabaseExtractor(loader.config)
        extractor.extract_metadata()
    except Exception as e:
        logger.error(f"程序执行出错: {e}")