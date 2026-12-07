"""
数据库工具模块

提供统一的数据库操作封装，支持：
1. 多数据库配置管理（从config.yaml或config/database_config.py读取）
2. 连接池管理（使用 pymysql 连接池）
3. 统一的 CRUD 操作接口
4. 事务支持
5. 日志记录和错误处理
"""

import os
import re
import ssl
from pathlib import Path
from typing import List, Dict, Any, Optional, Union, Tuple
from contextlib import contextmanager, ExitStack
from dataclasses import dataclass, field
from functools import wraps
from time import time
import pymysql
from pymysql.cursors import DictCursor
import yaml

from .logger import logger


@dataclass
class DBConfig:
    """数据库配置数据类"""
    host: str = "localhost"
    port: int = 3306
    user: str = "root"
    password: str = ""
    database: str = ""
    charset: str = "utf8mb4"
    connect_timeout: int = 10
    read_timeout: int = 30
    write_timeout: int = 30
    cursorclass: type = DictCursor
    autocommit: bool = True
    use_ssl: bool = False
    pool_name: Optional[str] = None
    pool_size: int = 5
    pool_reset_session: bool = True

    @classmethod
    def from_dict(cls, config_dict: Dict[str, Any]) -> 'DBConfig':
        """从字典创建配置"""
        valid_fields = {f.name for f in cls.__dataclass_fields__.values()}
        filtered = {k: v for k, v in config_dict.items() if k in valid_fields}
        return cls(**filtered)

    @classmethod
    def from_yaml(cls, yaml_file: str, environment: str = 'test', db_name: Optional[str] = None) -> 'DBConfig':
        """从 YAML 配置文件加载"""
        if not os.path.exists(yaml_file):
            raise FileNotFoundError(f"配置文件不存在: {yaml_file}")
        
        with open(yaml_file, 'r', encoding='utf-8') as f:
            config = yaml.safe_load(f)
        
        if db_name:
            # 从 database_config.py 风格的配置加载
            environments = config.get('database_configs', {})
            if db_name not in environments:
                raise ValueError(f"未找到数据库配置: {db_name}")
            return cls.from_dict(environments[db_name])
        else:
            # 从 environments 风格加载
            environments = config.get('environments', {})
            if environment not in environments:
                raise ValueError(f"未找到环境配置: {environment}")
            
            env_config = environments[environment]
            db_config = env_config.get('database', {})
            if not db_config:
                raise ValueError(f"环境中没有找到数据库配置: {environment}")
            
            return cls.from_dict(db_config)


class ConnectionPool:
    """简单的连接池实现"""
    
    def __init__(self, config: DBConfig):
        self.config = config
        self._pool = []
        self._creating = 0
        self._max_size = config.pool_size
        logger.info(f"初始化连接池: {config.host}:{config.port}/{config.database}, 最大连接数: {config.pool_size}")
    
    def _create_connection(self) -> pymysql.Connection:
        """创建新连接"""
        connect_args = {
            'host': self.config.host,
            'port': self.config.port,
            'user': self.config.user,
            'password': self.config.password,
            'database': self.config.database,
            'charset': self.config.charset,
            'cursorclass': self.config.cursorclass,
            'autocommit': self.config.autocommit,
            'connect_timeout': self.config.connect_timeout,
            'read_timeout': self.config.read_timeout,
            'write_timeout': self.config.write_timeout,
        }
        
        if self.config.use_ssl:
            connect_args['ssl'] = ssl.create_default_context()
        
        conn = pymysql.connect(**connect_args)
        logger.debug(f"创建新连接: {self.config.database}")
        return conn
    
    def get_connection(self) -> pymysql.Connection:
        """从连接池获取连接"""
        with ExitStack() as stack:
            stack.callback(lambda: self._check_pool_health())
            
            if self._pool:
                conn = self._pool.pop()
                if not self._ping_connection(conn):
                    conn = self._create_connection()
                logger.debug(f"从池获取连接: {self.config.database}")
                return conn
            
            if self._creating < 5:  # 限制同时创建连接数
                self._creating += 1
                try:
                    conn = self._create_connection()
                    return conn
                finally:
                    self._creating -= 1
            
            # 连接池满了，等待或创建新连接（简化版，实际应使用队列）
            logger.warning(f"连接池已满，直接创建新连接: {self.config.database}")
            return self._create_connection()
    
    def return_connection(self, conn: pymysql.Connection):
        """归还连接到连接池"""
        if len(self._pool) < self._max_size:
            try:
                self._pool.append(conn)
                logger.debug(f"连接归还池: {self.config.database}")
            except Exception as e:
                logger.error(f"连接归还失败: {e}")
                try:
                    conn.close()
                except:
                    pass
        else:
            try:
                conn.close()
            except:
                pass
    
    def _ping_connection(self, conn: pymysql.Connection) -> bool:
        """检查连接是否存活"""
        try:
            conn.ping(reconnect=True)
            return True
        except:
            return False
    
    def _check_pool_health(self):
        """检查并清理池中的死连接"""
        healthy_pool = []
        for conn in self._pool:
            if self._ping_connection(conn):
                healthy_pool.append(conn)
            else:
                try:
                    conn.close()
                except:
                    pass
        self._pool = healthy_pool
    
    @property
    def size(self) -> int:
        return len(self._pool)
    
    @property
    def active_count(self) -> int:
        return self._max_size - len(self._pool)

    def close_all(self):
        """关闭所有连接"""
        for conn in self._pool:
            try:
                conn.close()
            except:
                pass
        self._pool.clear()


class DatabaseManager:
    """
    数据库管理器 - 提供完整的数据库 CRUD 操作
    
    使用示例:
        # 1. 配置数据库
        db_mgr = DatabaseManager('dataquery')
        
        # 2. 查询
        results = db_mgr.select('users', columns='id, username', wher e='status = %s', params=('active',))
        
        # 3. 插入
        new_id = db_mgr.insert('users', {'username': 'test', 'email': 'test@example.com'})
        
        # 4. 更新
        db_mgr.update('users', {'status': 'inactive'}, 'username = %s', ('test',))
        
        # 5. 删除
        db_mgr.delete('users', 'username = %s', ('test',))
        
        # 6. 事务操作
        with db_mgr.transaction() as conn:
            db_mgr.update(conn, 'users', {'status': 'inactive'}, 'username = %s', ('test',))
    """
    
    _instances: Dict[str, 'DatabaseManager'] = {}
    
    def __new__(cls, config_id: str = 'default', **kwargs):
        if config_id not in cls._instances:
            cls._instances[config_id] = super().__new__(cls)
            cls._instances[config_id]._initialized = False
        return cls._instances[config_id]
    
    def __init__(self, config_id: str = 'default', **kwargs):
        if getattr(self, '_initialized', False):
            return
        
        self.config_id = config_id
        self._initialize_from_env(kwargs)
        self._pool = ConnectionPool(self.config)
        self._initialized = True
        logger.info(f"数据库管理器初始化完成 [{self.config_id}]: {self.config.host}:{self.config.port}/{self.config.database}")
    
    def _initialize_from_env(self, params: Dict[str, Any]):
        """初始化数据库配置"""
        # 优先级: params > os.environ > yaml文件 > 默认配置
        # 优先级: params > os.environ > yaml文件 > 默认配置
        if params:
            self.config = DBConfig.from_dict(params)
        else:
            # 从环境变量或 yaml 文件加载
            yaml_file = os.path.join(
                os.path.dirname(os.path.dirname(os.path.abspath(__file__))),
                'config', 'config.yaml'
            )

            # 尝试从 YAML 加载
            try:
                if os.path.exists(yaml_file):
                    # 如果有 db_name，使用 database_config 风格
                    db_name = os.getenv(f'{self.config_id}', f'{self.config_id}')
                    logger.info(f"db_name:{db_name}")
                    if db_name:
                        self.config = DBConfig.from_yaml(yaml_file, db_name=db_name)
                    else:
                        # 默认使用 test 环境
                        self.config = DBConfig.from_yaml(yaml_file, environment='test')
                else:
                    raise FileNotFoundError("config.yaml 不存在")
            except Exception as e:
                logger.warning(f"从 YAML 加载配置失败: {e}，使用默认配置或环境变量")
                # 从环境变量加载
                self.config = self._load_from_env()


    def _load_from_env(self) -> DBConfig:
        """从环境变量加载配置"""
        prefix = f'DB_{self.config_id.upper()}_'
        config_dict = {
            'host': os.getenv(f'{prefix}HOST', 'localhost'),
            'port': int(os.getenv(f'{prefix}PORT', '3306')),
            'user': os.getenv(f'{prefix}USER', 'root'),
            'password': os.getenv(f'{prefix}PASSWORD', ''),
            'database': os.getenv(f'{prefix}DATABASE', ''),
            'charset': os.getenv(f'{prefix}CHARSET', 'utf8mb4'),
        }
        return DBConfig.from_dict(config_dict)
    
    @contextmanager
    def connection(self):
        """获取数据库连接的上下文管理器（支持事务控制）"""
        conn = self._pool.get_connection()
        try:
            yield conn
            if not self.config.autocommit:
                conn.commit()
        except Exception as e:
            if not self.config.autocommit:
                conn.rollback()
            logger.error(f"数据库操作回滚: {e}")
            raise
        finally:
            self._pool.return_connection(conn)
    
    @contextmanager
    def transaction(self):
        """事务上下文管理器（手动控制事务）"""
        if self.config.autocommit:
            # 如果配置为自动提交，临时关闭
            old_autocommit = True
            with self.connection() as conn:
                try:
                    conn.autocommit(False)
                    yield conn
                    conn.commit()
                except Exception:
                    conn.rollback()
                    raise
                finally:
                    conn.autocommit(old_autocommit)
        else:
            with self.connection() as conn:
                yield conn
    
    def _execute(self, sql: str, params: Optional[tuple] = None, fetch: str = 'all', single: bool = False) -> Union[List[Dict], Dict, Tuple, None]:
        """
        执行 SQL 语句
        
        Args:
            sql: SQL 语句
            params: 参数元组
            fetch: 获取结果方式 ('all', 'one', 'count')
            single: 是否返回单值
            
        Returns:
            查询结果列表或元组
        """
        with self.connection() as conn:
            with conn.cursor() as cursor:
                try:
                    logger.debug(f"执行SQL: {sql}, 参数: {params}")
                    rows = cursor.execute(sql, params or ())
                    
                    if fetch == 'all':
                        result = cursor.fetchall()
                        logger.debug(f"查询返回 {len(result)} 条记录")
                        return result
                    elif fetch == 'one':
                        result = cursor.fetchone()
                        if single and result:
                            return result[0] if len(result) == 1 else result
                        return result
                    elif fetch == 'count':
                        return rows
                    else:
                        return rows
                except Exception as e:
                    logger.error(f"SQL执行失败: {sql} - {e}")
                    raise
    
    # ==================== CRUD 操作方法 ====================
    
    def select(
        self, 
        table_name: str, 
        columns: str = "*",
        where: Optional[str] = None,
        params: Optional[tuple] = None,
        order_by: Optional[str] = None,
        limit: Optional[int] = None,
        offset: int = 0
    ) -> List[Dict[str, Any]]:
        """
        查询数据
        
        Args:
            table_name: 表名
            columns: 查询字段，默认 SELECT *
            where: WHERE 条件（不含 WHERE 关键字）
            params: WHERE 参数
            order_by: ORDER BY 子句
            limit: 限制返回行数
            offset: 偏移量
            
        Returns:
            查询结果列表
        """
        # 安全处理 SQL 注入
        safe_columns = self._sanitize_sql_identifier(columns)
        safe_table = self._sanitize_sql_identifier(table_name)
        
        sql = f"SELECT {safe_columns} FROM {safe_table}"
        query_params = []
        
        if where:
            sql += f" WHERE {where}"
            query_params.extend(params or [])
        
        if order_by:
            safe_order = self._sanitize_sql_identifier(order_by)
            sql += f" ORDER BY {safe_order}"
        
        if limit is not None:
            sql += f" LIMIT %s"
            query_params.append(limit)
            if offset > 0:
                sql += f" OFFSET %s"
                query_params.append(offset)
        
        return self._execute(sql, params=tuple(query_params) if query_params else None)
    
    def select_by_ids(
        self, 
        table_name: str, 
        ids: List[Union[int, str]],
        columns: str = "*"
    ) -> List[Dict[str, Any]]:
        """根据 ID 列表查询"""
        if not ids:
            return []
        
        # 构造 IN 条件
        placeholders = ", ".join(["%s"] * len(ids))
        safe_table = self._sanitize_sql_identifier(table_name)
        sql = f"SELECT {self._sanitize_sql_identifier(columns)} FROM {safe_table} WHERE id IN ({placeholders})"
        
        return self._execute(sql, params=tuple(ids))
    
    def insert(
        self, 
        table_name: str, 
        data: Dict[str, Any]
    ) -> Union[int, Dict[str, Any]]:
        """
        插入单条数据
        
        Args:
            table_name: 表名
            data: 字段字典
            
        Returns:
            插入的 ID 或插入的行数据
        """
        if not data:
            raise ValueError("插入数据不能为空")
        
        # 安全处理 SQL 注入
        safe_table = self._sanitize_sql_identifier(table_name)
        columns = self._sanitize_sql_list(data.keys())
        placeholders = ", ".join(["%s"] * len(data))
        
        sql = f"INSERT INTO {safe_table} ({', '.join(columns)}) VALUES ({placeholders})"
        
        # 执行插入，获取自增 ID
        with self.connection() as conn:
            with conn.cursor() as cursor:
                try:
                    cursor.execute(sql, tuple(data.values()))
                    insert_id = cursor.lastrowid
                    logger.info(f"插入成功 [{table_name}], ID: {insert_id}")
                    
                    # 如果表有主键且想返回插入的完整行
                    if insert_id:
                        pk_column = self._get_primary_key(table_name)
                        if pk_column:
                            result = self.select(
                                table_name, 
                                params=(insert_id,), 
                                where=f"{pk_column} = %s"
                            )
                            return result[0] if result else insert_id
                    
                    return insert_id
                except Exception as e:
                    logger.error(f"插入失败 [{table_name}]: {e}")
                    raise
    
    def insert_batch(
        self, 
        table_name: str, 
        records: List[Dict[str, Any]]
    ) -> int:
        """
        批量插入数据
        
        Args:
            table_name: 表名
            records: 记录列表（字典列表）
            
        Returns:
            成功插入的记录数
        """
        if not records:
            return 0
        
        # 获取字段名（从第一条记录获取）
        columns = list(records[0].keys())
        safe_table = self._sanitize_sql_identifier(table_name)
        safe_columns = ", ".join(self._sanitize_sql_list(columns))
        placeholders = ", ".join(["%s"] * len(columns))
        
        # 构造批量 SQL
        values_str = ", ".join([f"({placeholders})"] * len(records))
        sql = f"INSERT INTO {safe_table} ({safe_columns}) VALUES {values_str}"
        
        # 展平参数
        flat_params = []
        for record in records:
            flat_params.extend([record[col] for col in columns])
        
        with self.connection() as conn:
            with conn.cursor() as cursor:
                try:
                    rows_affected = cursor.execute(sql, tuple(flat_params))
                    logger.info(f"批量插入成功 [{table_name}], 记录数: {rows_affected}")
                    return rows_affected
                except Exception as e:
                    logger.error(f"批量插入失败 [{table_name}]: {e}")
                    raise
    
    def update(
        self,
        table_name: str,
        data: Dict[str, Any],
        where: str,
        params: Optional[tuple] = None
    ) -> int:
        """
        更新数据
        
        Args:
            table_name: 表名
            data: 要更新的字段字典
            where: WHERE 条件（不含 WHERE 关键字）
            params: WHERE 参数
            
        Returns:
            影响的行数
        """
        if not data:
            raise ValueError("更新数据不能为空")
        
        safe_table = self._sanitize_sql_identifier(table_name)
        set_clause = ", ".join([f"{self._sanitize_sql_identifier(key)} = %s" for key in data.keys()])
        
        sql = f"UPDATE {safe_table} SET {set_clause} WHERE {where}"
        
        # 合并参数
        query_params = tuple(data.values()) + (params or ())
        
        with self.connection() as conn:
            with conn.cursor() as cursor:
                try:
                    rows_affected = cursor.execute(sql, query_params)
                    logger.info(f"更新成功 [{table_name}], 影响行数: {rows_affected}")
                    return rows_affected
                except Exception as e:
                    logger.error(f"更新失败 [{table_name}]: {e}")
                    raise
    
    def delete(
        self,
        table_name: str,
        where: str,
        params: Optional[tuple] = None
    ) -> int:
        """
        删除数据
        
        Args:
            table_name: 表名
            where: WHERE 条件（不含 WHERE 关键字）
            params: WHERE 参数
            
        Returns:
            影响的行数
        """
        safe_table = self._sanitize_sql_identifier(table_name)
        sql = f"DELETE FROM {safe_table} WHERE {where}"
        
        with self.connection() as conn:
            with conn.cursor() as cursor:
                try:
                    rows_affected = cursor.execute(sql, params or ())
                    logger.info(f"删除成功 [{table_name}], 影响行数: {rows_affected}")
                    return rows_affected
                except Exception as e:
                    logger.error(f"删除失败 [{table_name}]: {e}")
                    raise
    
    def count(
        self,
        table_name: str,
        where: Optional[str] = None,
        params: Optional[tuple] = None
    ) -> int:
        """统计记录数"""
        safe_table = self._sanitize_sql_identifier(table_name)
        sql = f"SELECT COUNT(*) as cnt FROM {safe_table}"
        query_params = []
        
        if where:
            sql += f" WHERE {where}"
            query_params.extend(params or [])
        
        result = self._execute(sql, params=tuple(query_params) if query_params else None)
        return result[0]['cnt'] if result else 0
    
    def exists(
        self,
        table_name: str,
        where: str,
        params: Optional[tuple] = None
    ) -> bool:
        """检查是否存在满足条件的记录"""
        safe_table = self._sanitize_sql_identifier(table_name)
        sql = f"SELECT EXISTS(SELECT 1 FROM {safe_table} WHERE {where}) as exists_flag"
        
        result = self._execute(sql, params=params or (), fetch='one')
        return bool(result[0]['exists_flag']) if result else False
    
    def execute_raw(
        self,
        sql: str,
        params: Optional[tuple] = None,
        fetch: str = 'count'
    ) -> Union[int, Tuple, None]:
        """
        执行原始 SQL
        
        Args:
            sql: 原始 SQL 语句
            params: SQL 参数
            fetch: 获取结果方式
            
        Returns:
            执行结果
        """
        # 注意：execute_raw 不自动转义，需要手动处理 SQL 注入！
        # 仅用于复杂 SQL 场景
        return self._execute(sql, params=params, fetch=fetch)
    
    # ==================== 辅助方法 ====================
    
    @staticmethod
    def _sanitize_sql_identifier(identifier: str) -> str:
        """
        转义 SQL 标识符（表名、字段名等），防止 SQL 注入
        
        只允许字母、数字、下划线、点和反引号
        """
        if not identifier:
            return identifier
        
        # 移除非法字符，只保留安全的标识符
        # 注意：这里使用白名单方式，非常严格
        if re.match(r'^[a-zA-Z0-9_.,`*]+$', identifier):
            return identifier
        
        raise ValueError(f"SQL 标识符不安全: {identifier}")
    
    @staticmethod
    def _sanitize_sql_list(identifiers: List[str]) -> List[str]:
        """转义标识符列表"""
        return [DatabaseManager._sanitize_sql_identifier(id) for id in identifiers]
    
    def _get_primary_key(self, table_name: str) -> Optional[str]:
        """获取表的主键列名"""
        safe_table = self._sanitize_sql_identifier(table_name)
        sql = f"SHOW KEYS FROM {safe_table} WHERE Key_name = 'PRIMARY'"
        
        try:
            result = self._execute(sql, fetch='one')
            if result:
                return result['Column_name']
        except Exception:
            pass
        
        return None
    
    def get_table_structure(self, table_name: str) -> List[Dict[str, Any]]:
        """获取表结构"""
        safe_table = self._sanitize_sql_identifier(table_name)
        return self._execute(f"DESCRIBE {safe_table}")
    
    def show_tables(self) -> List[Dict[str, Any]]:
        """获取所有表"""
        return self._execute("SHOW TABLES")
    
    def transaction_example(self):
        """
        事务示例 - 演示如何在事务中执行多个操作
        
        注意：实际使用中需要在调用代码中传递 self.connection()
        """
        logger.warning("请使用 with self.transaction() as conn: 语法替代此方法")
    
    def close(self):
        """关闭连接池"""
        self._pool.close_all()
        logger.info(f"连接池已关闭 [{self.config_id}]")


class DatabaseHelper:
    """
    数据库操作辅助类
    
    提供更高级的封装，包括：
    - 链式调用
    - 复杂查询构建
    - 数据验证
    - 缓存支持
    """
    
    def __init__(self, db_config: Union[str, Dict[str, Any], DBConfig, DatabaseManager]):
        if isinstance(db_config, DatabaseManager):
            self.db_mgr = db_config
        else:
            self.db_mgr = DatabaseManager(config_id='default', **db_config) if isinstance(db_config, dict) else DatabaseManager(config_id=db_config)
    
    # ==================== 链式查询构建器 ====================
    
    def select_builder(self):
        """返回新的查询构建器实例"""
        return QueryBuilder(self.db_mgr)
    
    def table(self, table_name: str):
        """快捷查询构建器"""
        return QueryBuilder(self.db_mgr, table_name)


class QueryBuilder:
    """
    链式查询构建器
    
    使用示例:
        results = (QueryBuilder(db_mgr)
            .select('users')
            .where('status = %s', ('active',))
            .where('age > %s', (18,))
            .order_by('created_at DESC')
            .limit(10)
            .execute())
    """
    
    def __init__(self, db_mgr: DatabaseManager, table_name: Optional[str] = None):
        self.db_mgr = db_mgr
        self._table = table_name
        self._columns = ["*"]
        self._wheres = []
        self._order_by = None
        self._limit = None
        self._offset = 0
        self._joins = []
        self._group_by = None
    
    def select(self, table_name: str, columns: str = "*") -> 'QueryBuilder':
        """指定表名和查询字段"""
        self._table = table_name
        self._columns = [columns] if columns else ["*"]
        return self
    
    def where(self, condition: str, params: Optional[tuple] = None) -> 'QueryBuilder':
        """添加 WHERE 条件"""
        self._wheres.append((condition, params or ()))
        return self
    
    def order_by(self, clause: str) -> 'QueryBuilder':
        """添加排序"""
        self._order_by = clause
        return self
    
    def limit(self, count: int, offset: int = 0) -> 'QueryBuilder':
        """添加分页"""
        self._limit = count
        self._offset = offset
        return self
    
    def group_by(self, column: str) -> 'QueryBuilder':
        """添加分组"""
        self._group_by = column
        return self
    
    def execute(self, fetch: str = 'all'):
        """执行查询"""
        where_clause = ""
        all_params = []
        
        if self._wheres:
            conditions = []
            for condition, params in self._wheres:
                conditions.append(condition)
                all_params.extend(params)
            where_clause = " WHERE " + " AND ".join(conditions)
        
        sql = f"SELECT {', '.join(self._columns)} FROM {self._table}{where_clause}"
        
        if self._group_by:
            sql += f" GROUP BY {self._group_by}"
        
        if self._order_by:
            sql += f" ORDER BY {self._order_by}"
        
        if self._limit is not None:
            sql += f" LIMIT %s"
            all_params.append(self._limit)
            if self._offset > 0:
                sql += f" OFFSET %s"
                all_params.append(self._offset)
        
        return self.db_mgr._execute(sql, params=tuple(all_params) if all_params else None, fetch=fetch)
    
    def count(self) -> int:
        """统计数量（快捷方法）"""
        where_clause = ""
        all_params = []
        
        if self._wheres:
            conditions = []
            for condition, params in self._wheres:
                conditions.append(condition)
                all_params.extend(params)
            where_clause = " WHERE " + " AND ".join(conditions)
        
        sql = f"SELECT COUNT(*) as cnt FROM {self._table}{where_clause}"
        
        result = self.db_mgr._execute(sql, params=tuple(all_params) if all_params else None, fetch='one')
        return result[0]['cnt'] if result else 0
