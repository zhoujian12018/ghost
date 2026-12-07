import json
import os

import pytest
import allure
from automation_framework.api.dataquery_api import UserAPI
from automation_framework.utils.decorators import with_token, retry, timeit, log_on_failure
from automation_framework.utils.file_utils import load_yaml_test_data, load_excel_test_data, load_csv_test_data
from automation_framework.utils.logger import logger
from automation_framework.utils.database_utils import DatabaseManager, DatabaseHelper
from automation_framework.utils.query_builder import DataQueryBuilder


@allure.feature("数据查询模块")
class TestDataQuery:

    def setup_method(self):
        """每个测试方法执行前的初始化"""
        self.api = UserAPI('dataquery')
        """每个测试方法执行前初始化数据库连接"""
        # 从环境变量或 config 加载，推荐使用 database_configs 中的名称
        db_config_name = os.getenv('fmrealtimedb', 'fmrealtimedb')
        self.db = DatabaseManager(config_id=db_config_name)
        self.test_table = 'tmk_cust_intent_pool'  # 测试专用表（需要自行创建）
        self.test_db = 'fmrealtimedb'  # 根据实际使用的数据库修改

        logger.info(f"数据库连接初始化: {db_config_name}")

    # ==================== YAML 数据驱动测试 ====================

    @allure.story("YAML数据驱动查询测试")
    def test_yaml_data_driven_query(self):
        # 清理旧数据(确保测试环境干净)
        self.db.execute_raw("DELETE FROM tmk_cust_intent_pool WHERE id_card_md5 = 'fe916fd306aa41109bb2a306d4e72d4e'", fetch='count')
        data = {
		"job_id" : "D1202506040011",
		"batch_id" : "cc66fa7afa9731e06b6cba0c6d4774de",
		"plan_id" : "20250319001101",
		"id_card_md5" : "fe916fd306aa41109bb2a306d4e72d4e",
		"intention_status" : "1",
		"job_status" : "3"
	}

        with allure.step("插入单条记录"):
            result = self.db.insert('tmk_cust_intent_pool', data)
            logger.info(f"插入成功，返回 ID: {result}")
            assert result is not None

        """YAML数据驱动查询测试"""
        test_cases = load_yaml_test_data("dataquery_test_data.yaml")
        logger.info(f"YAML加载了 {len(test_cases)} 条测试数据")

        errors = []
        for test_data in test_cases:
            test_name = test_data.get('description', f"测试用例_{test_data.get('test_id', 'unknown')}")
            try:
                with allure.step(test_name):
                    self.base_request(test_data)
            except Exception as e:
                logger.error(f"测试失败: {test_name} - {str(e)}")
                errors.append((test_name, str(e)))
        
        if errors:
            fail_msg = "\n".join(f"{name}: {err}" for name, err in errors)
            pytest.fail(f"{len(errors)}条测试失败:\n{fail_msg}")

    # ==================== Excel 数据驱动测试 ====================

    # @allure.story("Excel数据驱动查询测试")
    # def test_excel_data_driven_query(self):
    #     """Excel数据驱动查询测试"""
    #     # 加载Excel测试数据
    #     test_cases = load_excel_test_data(
    #         filename="dataquery_test_data.xlsx",
    #         sheet_name="Sheet1",# 可选，默认加载第一个sheet
    #         string_columns=["expected_code"]
    #     )
    #
    #     errors = []
    #     for test_data in test_cases:
    #         test_name = test_data.get('description', f"测试用例_{test_data.get('test_id', 'unknown')}")
    #         try:
    #             with allure.step(test_name):
    #                 self.base_request(test_data)
    #         except Exception as e:
    #             logger.error(f"测试失败: {test_name} - {str(e)}")
    #             errors.append((test_name, str(e)))
    #
    #     if errors:
    #         fail_msg = "\n".join(f"{name}: {err}" for name, err in errors)
    #         pytest.fail(f"{len(errors)}条测试失败:\n{fail_msg}")
    #
    # @allure.story("CSV数据驱动查询测试")
    # def test_csv_data_driven_query(self):
    #     """CSV数据驱动查询测试"""
    #     # 指定使用GBK编码
    #     test_cases = load_csv_test_data(
    #         "dataquery_test_data.csv",
    #         encoding='gbk'  # 明确指定编码
    #     )
    #
    #     errors = []
    #     for test_data in test_cases:
    #         test_name = test_data.get('description', f"测试用例_{test_data.get('test_id', 'unknown')}")
    #         try:
    #             with allure.step(test_name):
    #                 self.base_request(test_data)
    #         except Exception as e:
    #             logger.error(f"测试失败: {test_name} - {str(e)}")
    #             pytest.fail(f"测试失败: {test_name} - {str(e)}")

    def base_request(self, test_data):
        """
        基础请求方法 - 接收单个测试数据字典

        Args:
            test_data: 单个测试用例的字典数据
        """
        # 从测试数据中提取参数
        seqNo = test_data['seqNo']
        channelNo = test_data['channelNo']
        tableCode = test_data['tableCode']
        page = test_data['page']
        pageSize = test_data['pageSize']
        expected_code = test_data['expected_code']
        expected_msg = test_data.get('expected_msg', '')

        logger.info(f"测试用例: {test_data.get('description', '')}")
        logger.info(f"测试接口: {tableCode}, 期望状态码: {expected_code}, 期望msg: {expected_msg}")

        # 构建查询参数
        builder = DataQueryBuilder()
        datamap = builder.set_header(channelNo, seqNo, tableCode) \
            .set_pagination(page, pageSize)

        # 如果测试数据中包含filters配置，使用数据驱动的过滤器
        if 'filters' in test_data:
            builder.add_filters_from_config(test_data['filters'])
        else:
            logger.info("数据文件内测试数据，无过滤器参数设置！")


        query_params = builder.build()
        logger.info("请求报文：{0}".format(json.dumps(query_params)))

        # 执行查询
        response = self.api.query(json.dumps(query_params))
        response_data = response.json()

        # 兼容两种响应格式：有 header 字段或直接在根级别
        if "header" in response_data:
            actual_code = response_data.get("header").get("code")
            actual_msg = response_data.get("header").get("msg", "")
        else:
            actual_code = response_data.get("code")
            actual_msg = response_data.get("msg", "")

        # 验证响应
        assert actual_code == expected_code, f"期望状态码 {expected_code}, 实际 {actual_code}"
        if expected_msg:
            assert expected_msg in actual_msg, f"期望消息包含 {expected_msg}, 实际 {actual_msg}"

        """ 数据库验证"""
        results = self.db.select('tmk_cust_intent_pool', columns='job_id,batch_id,plan_id,id_card_md5,intention_status,job_status', where='id_card_md5 = %s', params=('fe916fd306aa41109bb2a306d4e72d4e',))
        logger.info(f"数据库查询结果：{results}")

        # 获取接口返回的数据列表
        if "body" in response_data:
            response_rows = response_data.get("body", {}).get("rows", [])
        else:
            response_rows = []

        # 遍历接口返回的每条数据
        for resp_row in response_rows:
            resp_job_id = resp_row.get('job_id')
            resp_batch_id = resp_row.get('batch_id')
            resp_plan_id = resp_row.get('plan_id')
            resp_id_card_md5 = resp_row.get('id_card_md5')
            resp_intention_status = resp_row.get('intention_status')
            resp_job_status = resp_row.get('job_status')

            # 在数据库结果中查找匹配的记录
            db_row = None
            for db_r in results:
                if (db_r.get('job_id') == resp_job_id and
                    db_r.get('batch_id') == resp_batch_id and
                    db_r.get('plan_id') == resp_plan_id and
                    db_r.get('id_card_md5') == resp_id_card_md5):
                    db_row = db_r
                    break

            # 数据库中没有找到匹配的记录
            if db_row is None:
                raise AssertionError(
                    f"接口返回的记录在数据库中未找到: job_id={resp_job_id}, batch_id={resp_batch_id}, "
                    f"plan_id={resp_plan_id}, id_card_md5={resp_id_card_md5}"
                )

            # 逐字段比对
            if str(resp_intention_status) != str(db_row.get('intention_status')):
                raise AssertionError(
                    f"job_id={resp_job_id} 的 intention_status 不匹配: 接口返回 '{resp_intention_status}', 数据库返回 '{db_row.get('intention_status')}'"
                )

            if str(resp_job_status) != str(db_row.get('job_status')):
                raise AssertionError(
                    f"job_id={resp_job_id} 的 job_status 不匹配: 接口返回 '{resp_job_status}', 数据库返回 '{db_row.get('job_status')}'"
                )

            logger.info(
                f"job_id={resp_job_id} 校验通过: intention_status={resp_intention_status}, job_status={resp_job_status}")
        logger.info(f"测试用例: {test_data.get('description', '')}-执行完成！")