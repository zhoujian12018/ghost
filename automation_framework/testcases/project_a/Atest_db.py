"""
数据库操作测试模块

演示如何使用 DatabaseManager 进行数据库的增删改查验证
运行方式: pytest testcases/project_a/Atest_db.py -v
"""

import os
import pytest
import allure
from automation_framework.utils.database_utils import DatabaseManager, DatabaseHelper
from automation_framework.utils.logger import logger


@allure.feature("数据库操作验证")
class TestDatabaseOperations:
    """数据库 CRUD 操作验证"""
    
    @pytest.fixture(autouse=True)
    def setup_db(self):
        """每个测试方法执行前初始化数据库连接"""
        # 从环境变量或 config 加载，推荐使用 database_configs 中的名称
        db_config_name = os.getenv('DB_TEST_CONFIG', 'dataquery')
        
        self.db = DatabaseManager(config_id=db_config_name)
        self.test_table = 'test_auto_ops'  # 测试专用表（需要自行创建）
        self.test_db = 'dataquery'  # 根据实际使用的数据库修改
        
        logger.info(f"数据库连接初始化: {db_config_name}")
    
    @allure.story("连接测试")
    def test_database_connection(self):
        """测试数据库连接是否正常"""
        with allure.step("获取数据库信息"):
            # 获取服务器版本
            version = self.db.execute_raw("SELECT VERSION() as version", fetch='one')
            logger.info(f"MySQL 版本: {version[0]['version']}")
            assert version is not None
        
        with allure.step("获取当前数据库"):
            current_db = self.db.execute_raw("SELECT DATABASE() as db_name", fetch='one')
            logger.info(f"当前数据库: {current_db[0]['db_name']}")
            assert current_db[0]['db_name'] in ['dataquery', 'mongqi']  # 根据实际配置调整
    
    @allure.story("表操作测试")
    def test_table_operations(self):
        """测试表的创建、查询、删除操作"""
        
        # 1. 创建测试表
        with allure.step("创建测试表"):
            create_sql = """
            CREATE TABLE IF NOT EXISTS test_auto_ops (
                id INT AUTO_INCREMENT PRIMARY KEY,
                name VARCHAR(100) NOT NULL,
                age INT DEFAULT 0,
                status VARCHAR(20) DEFAULT 'active',
                created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
            ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4
            """
            self.db.execute_raw(create_sql, fetch='count')
            logger.info("测试表创建成功")
        
        # 2. 查询表结构
        with allure.step("查询表结构"):
            structure = self.db.get_table_structure('test_auto_ops')
            logger.info(f"表结构: {len(structure)} 个字段")
            assert len(structure) >= 5  # 至少 5 个字段
        
        # 3. 查询所有表
        with allure.step("列出所有表"):
            tables = self.db.show_tables()
            logger.info(f"数据库中共 {len(tables)} 个表")
            assert self.test_table in [t['Tables_in_' + self.test_db] for t in tables]
    
    @allure.story("数据插入测试")
    @pytest.mark.parametrize("data_type", ["single", "batch"])
    def test_insert_operations(self, data_type):
        """测试单条和批量插入"""
        
        # 清理旧数据（确保测试环境干净）
        self.db.execute_raw("DELETE FROM test_auto_ops WHERE name LIKE 'test_%'", fetch='count')
        
        if data_type == 'single':
            test_data = {
                'name': 'test_single_insert',
                'age': 25,
                'status': 'active'
            }
            
            with allure.step("插入单条记录"):
                result = self.db.insert('test_auto_ops', test_data)
                logger.info(f"插入成功，返回 ID: {result}")
                assert result is not None and result > 0
        
        elif data_type == 'batch':
            test_records = [
                {'name': 'test_batch_001', 'age': 20, 'status': 'active'},
                {'name': 'test_batch_002', 'age': 22, 'status': 'active'},
                {'name': 'test_batch_003', 'age': 24, 'status': 'inactive'},
            ]
            
            with allure.step("批量插入记录"):
                count = self.db.insert_batch('test_auto_ops', test_records)
                logger.info(f"批量插入成功，记录数: {count}")
                assert count == 3
    
    @allure.story("数据查询测试")
    @pytest.mark.parametrize("query_type", ["basic", "condition", "pagination", "count"])
    def test_select_operations(self, query_type):
        """测试各种查询方式"""
        
        # 准备测试数据
        test_data = {
            'name': 'test_query',
            'age': 30,
            'status': 'active'
        }
        
        # 清理并插入
        self.db.execute_raw("DELETE FROM test_auto_ops WHERE name LIKE 'test_query%'", fetch='count')
        test_id = self.db.insert('test_auto_ops', test_data)
        
        if query_type == 'basic':
            with allure.step("基本查询"):
                results = self.db.select('test_auto_ops')
                logger.info(f"查询返回 {len(results)} 条记录")
                assert len(results) > 0
        
        elif query_type == 'condition':
            with allure.step("条件查询"):
                results = self.db.select(
                    'test_auto_ops',
                    where="name = %s AND age > %s",
                    params=('test_query', 20)
                )
                logger.info(f"条件查询返回 {len(results)} 条记录")
                assert len(results) == 1
        
        elif query_type == 'pagination':
            with allure.step("分页查询"):
                results = self.db.select(
                    'test_auto_ops',
                    limit=10,
                    offset=0
                )
                logger.info(f"分页查询返回 {len(results)} 条记录")
                assert len(results) >= 1
        
        elif query_type == 'count':
            with allure.step("统计查询"):
                total = self.db.count('test_auto_ops')
                logger.info(f"总记录数: {total}")
                assert total >= 1
    
    @allure.story("数据更新测试")
    def test_update_operations(self):
        """测试数据更新"""
        
        # 准备测试数据
        test_data = {
            'name': 'test_update',
            'age': 28,
            'status': 'active'
        }
        
        # 清理并插入
        self.db.execute_raw("DELETE FROM test_auto_ops WHERE name = 'test_update'", fetch='count')
        self.db.insert('test_auto_ops', test_data)
        
        # 执行更新
        update_data = {
            'age': 35,
            'status': 'inactive'
        }
        
        with allure.step("更新数据"):
            rows_affected = self.db.update(
                'test_auto_ops',
                update_data,
                where="name = %s",
                params=('test_update',)
            )
            
            logger.info(f"更新影响行数: {rows_affected}")
            assert rows_affected == 1
        
        # 验证更新结果
        with allure.step("验证更新结果"):
            result = self.db.select(
                'test_auto_ops',
                where="name = %s",
                params=('test_update',)
            )
            
            assert len(result) == 1
            assert result[0]['age'] == 35
            assert result[0]['status'] == 'inactive'
            logger.info("更新验证通过")
    
    @allure.story("链式查询测试")
    def test_query_builder(self):
        """测试链式查询构建器"""
        builder = DatabaseHelper('dataquery').select_builder()
        
        with allure.step("链式查询"):
            results = (builder
                .select('test_auto_ops')
                .where("age > %s", (20,))
                .where("status = %s", ('active',))
                .order_by('created_at DESC')
                .limit(5)
                .execute())
            
            logger.info(f"链式查询返回 {len(results)} 条记录")
            assert len(results) >= 0
    
    @allure.story("事务测试")
    def test_transaction(self):
        """测试数据库事务"""
        
        # 准备测试数据
        delete_sql = "DELETE FROM test_auto_ops WHERE name LIKE 'test_t%'"
        self.db.execute_raw(delete_sql, fetch='count')
        
        with allure.step("开启事务"):
            # 使用事务上下文管理器
            with self.db.transaction() as conn:
                # 在事务中执行多步操作
                insert_data1 = {'name': 'test_t1', 'age': 25, 'status': 'active'}
                insert_data2 = {'name': 'test_t2', 'age': 27, 'status': 'inactive'}
                
                self.db.insert('test_auto_ops', insert_data1)
                self.db.insert('test_auto_ops', insert_data2)
                
                # 验证事务中的数据
                results = self.db.select('test_auto_ops', where="name LIKE 'test_t%'")
                logger.info(f"事务中记录数: {len(results)}")
                assert len(results) == 2
    
    @allure.story("异常处理测试")
    def test_error_handling(self):
        """测试异常处理和 SQL 注入防护"""
        
        with allure.step("测试 SQL 注入防护"):
            # 尝试 SQL 注入
            malicious_input = "'; DROP TABLE test_auto_ops; --"
            
            try:
                # 这会触发 SQL 标识符安全验证
                self.db.select('test_auto_ops', columns=malicious_input)
                # 如果没抛出异常，测试失败
                assert False, "应该抛出 SQL 注入异常"
            except Exception as e:
                logger.info(f"SQL 注入被正确拦截: {str(e)[:100]}")
                assert "SQL 标识符" in str(e) or 'error' in str(e).lower()
    
    def teardown_method(self, method):
        """清理测试数据"""
        try:
            delete_sql = "DELETE FROM test_auto_ops WHERE name LIKE 'test_%'"
            self.db.execute_raw(delete_sql, fetch='count')
            logger.info("测试数据清理完成")
        except Exception as e:
            logger.warning(f"清理测试数据失败: {e}")


# ==================== 便捷测试函数 ====================

def load_db_config_from_env():
    """
    从环境变量加载数据库配置
    使用方式:
        1. 设置环境变量: export DB_DATAQUERY_HOST=10.1.48.203
        2. 或使用 .env 文件
    """
    import os
    
    config = {
        'host': os.getenv('DB_HOST', '10.1.48.203'),
        'port': int(os.getenv('DB_PORT', '3306')),
        'user': os.getenv('DB_USER', 'root'),
        'password': os.getenv('DB_PASSWORD', 'Jtv4NE1l'),
        'database': os.getenv('DB_NAME', 'dataquery'),
        'charset': os.getenv('DB_CHARSET', 'utf8mb4'),
    }
    
    return config


if __name__ == '__main__':
    # 直接运行此文件进行数据库验证
    import sys
    sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))
    
    from automation_framework.utils.logger import logger
    
    print("=" * 60)
    print("数据库操作验证测试")
    print("=" * 60)
    
    try:
        # 快速连通性测试
        print("\n[1/4] 测试数据库连接...")
        db = DatabaseManager('dataquery')
        version = db.execute_raw("SELECT VERSION() as v", fetch='one')
        print(f"    ✓ 连接成功，MySQL 版本: {version[0]['v']}")
        
        # 查询表
        print("\n[2/4] 查询数据库表...")
        tables = db.show_tables()
        print(f"    ✓ 数据库共有 {len(tables)} 个表")
        
        # 创建测试数据
        print("\n[3/4] 创建并操作测试数据...")
        table_name = 'test_auto_ops'
        
        # 创建测试表
        db.execute_raw(f"""
            CREATE TABLE IF NOT EXISTS {table_name} (
                id INT AUTO_INCREMENT PRIMARY KEY,
                name VARCHAR(100) NOT NULL,
                age INT DEFAULT 0,
                status VARCHAR(20) DEFAULT 'active'
            ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4
        """)
        
        # 插入数据
        new_id = db.insert(table_name, {'name': 'test', 'age': 25, 'status': 'active'})
        print(f"    ✓ 插入成功，ID: {new_id}")
        
        # 查询数据
        results = db.select(table_name, where="name = %s", params=('test',))
        print(f"    ✓ 查询返回 {len(results)} 条记录")
        
        # 清理测试数据
        print("\n[4/4] 清理测试数据...")
        db.execute_raw(f"DELETE FROM {table_name} WHERE name = 'test'", fetch='count')
        print("    ✓ 测试数据清理完成")
        
        print("\n" + "=" * 60)
        print("所有测试通过！数据库操作正常。")
        print("=" * 60)
        
    except Exception as e:
        logger.error(f"数据库测试失败: {e}")
        print(f"\n✗ 测试失败: {e}")
        sys.exit(1)
