import pymysql
import random
from datetime import datetime, timedelta
from typing import List, Tuple
from concurrent.futures import ThreadPoolExecutor, as_completed
import threading
import time


class HighPerformanceDataGenerator:
    def __init__(self, db_config, batch_size=5000, max_workers=4):
        self.db_config = db_config
        self.batch_size = batch_size
        self.max_workers = max_workers
        self.lock = threading.Lock()
        self.processed_count = 0

    def generate_cue_id(self, index: int) -> str:
        """100000001"""
        cur_id = str(1000000001+index)
        return cur_id

    def generate_batch_data(self, start_index: int, end_index: int) -> Tuple[List, List]:
        """生成批量数据 - 只动态生成关键字段，其余写死"""
        cue_info_batch = []
        cue_state_batch = []

        for i in range(start_index, end_index):
            cue_id = self.generate_cue_id(i)

            # crm_cue_info 表数据 - 只动态生成指定字段，其余写死
            cue_info = (
                cue_id,  # cue_id
                'WEB',  # source - 写死
                'C',  # business_line - 写死为信贷
                'P001',  # product_no - 写死
                '信用贷款A',  # product_name - 写死
                f"APP{i:08d}",  # apply_no - 简单生成
                f"138{random.randint(10000000, 99999999)}",  # cust_mobile
                f"测试客户{i}",  # cust_name
                f"110101{random.randint(19800000, 20000000)}{random.randint(1000, 9999)}",  # id_card_no
                '{"source_detail": "官网", "customer_level": "A"}',  # expand_info - 写死
                1,  # cue_status - 写死为初始化
                None,  # into_fail_msg - 写死为None
                self.generate_cue_id(random.randint(1, i - 1)) if i > 1 and random.random() > 0.7 else None,
                # source_cue_id
                'system',  # create_user - 写死
                datetime.now(),  # create_date
                'system',  # modify_user - 写死
                datetime.now()  # modify_date
            )
            cue_info_batch.append(cue_info)

            # crm_cue_state 表数据 - 每个线索生成3个状态记录
            for state_order in range(1, 4):  # 生成3个状态
                state_start = datetime.now() - timedelta(days=state_order * 2)
                state_end = state_start + timedelta(days=1) if state_order < 3 else None

                cue_state = (
                    cue_id,  # cue_id
                    f'阶段{state_order}',  # stage_name
                    f'STATUS_{state_order:03d}',  # order_state_code
                    f'状态{state_order}',  # order_state_name
                    state_start,  # state_start_time
                    state_end,  # state_end_time - 最后一个阶段为None
                    'system',  # operator_type - 写死
                    '成功',  # operator_result - 写死
                    None,  # fail_reason - 写死为None
                    state_order,  # order
                    None,  # push_fail_flag - 写死为None
                    'system',  # create_user - 写死
                    datetime.now(),  # create_date
                    'system',  # modify_user - 写死
                    datetime.now()  # modify_date
                )
                cue_state_batch.append(cue_state)

        return cue_info_batch, cue_state_batch

    def batch_insert(self, cue_info_batch: List, cue_state_batch: List):
        """批量插入数据"""
        connection = pymysql.connect(**self.db_config)
        cursor = connection.cursor()

        try:
            # 批量插入线索信息
            cue_info_sql = """
            INSERT INTO crm_cue_info (
                cue_id, source, business_line, product_no, product_name, apply_no,
                cust_mobile, cust_name, id_card_no, expand_info, cue_status,
                into_fail_msg, source_cue_id, create_user, create_date, modify_user, modify_date
            ) VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
            """

            cursor.executemany(cue_info_sql, cue_info_batch)

            # 批量插入状态信息
            cue_state_sql = """
            INSERT INTO crm_cue_state (
                cue_id, stage_name, order_state_code, order_state_name,
                state_start_time, state_end_time, operator_type, operator_result,
                fail_reason, `order`, push_fail_flag, create_user, create_date, modify_user, modify_date
            ) VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
            """

            cursor.executemany(cue_state_sql, cue_state_batch)

            connection.commit()

            with self.lock:
                self.processed_count += len(cue_info_batch)
                print(f"已处理: {self.processed_count} 条线索数据, 状态记录: {len(cue_state_batch)} 条")

        except Exception as e:
            print(f"批量插入失败: {e}")
            connection.rollback()
        finally:
            cursor.close()
            connection.close()

    def generate_worker(self, start_index: int, end_index: int):
        """工作线程函数"""
        cue_info_batch, cue_state_batch = self.generate_batch_data(start_index, end_index)
        self.batch_insert(cue_info_batch, cue_state_batch)
        return len(cue_info_batch)

    def generate_mass_data(self, total_records: int = 1000000):
        """生成海量数据"""
        print(f"开始生成 {total_records} 条测试数据...")
        start_time = time.time()

        # 清空表（可选）
        self.truncate_tables()

        # 计算批次
        num_batches = (total_records + self.batch_size - 1) // self.batch_size

        with ThreadPoolExecutor(max_workers=self.max_workers) as executor:
            futures = []

            for batch_num in range(num_batches):
                start_index = batch_num * self.batch_size + 1
                end_index = min((batch_num + 1) * self.batch_size + 1, total_records + 1)

                future = executor.submit(self.generate_worker, start_index, end_index)
                futures.append(future)

            # 等待所有任务完成
            for future in as_completed(futures):
                try:
                    future.result()
                except Exception as e:
                    print(f"任务执行失败: {e}")

        elapsed_time = time.time() - start_time
        print(f"数据生成完成! 总耗时: {elapsed_time:.2f} 秒")
        print(f"平均速度: {total_records / elapsed_time:.2f} 条/秒")

    def truncate_tables(self):
        """清空表数据"""
        connection = pymysql.connect(**self.db_config)
        cursor = connection.cursor()

        try:
            cursor.execute("SET FOREIGN_KEY_CHECKS = 0")
            cursor.execute("TRUNCATE TABLE crm_cue_state")
            cursor.execute("TRUNCATE TABLE crm_cue_info")
            cursor.execute("SET FOREIGN_KEY_CHECKS = 1")
            connection.commit()
            print("表数据已清空")
        except Exception as e:
            print(f"清空表失败: {e}")
        finally:
            cursor.close()
            connection.close()


# 数据库配置
DB_CONFIG = {
    'host': '10.168.252.200',
    'port': 5000,
    'user': 'bigdata',
    'password': 'bigdata',
    'db': 'pluton_hestia_bigdata',  # 请替换为实际数据库名
    'charset': 'utf8mb4',
}

# 使用示例
if __name__ == "__main__":
    generator = HighPerformanceDataGenerator(
        db_config=DB_CONFIG,
        batch_size=5000,
        max_workers=8
    )

    # 生成100万条数据
    generator.generate_mass_data(300000)