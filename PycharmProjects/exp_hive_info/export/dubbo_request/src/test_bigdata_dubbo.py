import time

import pytest
import allure
import json
import logging
from export.dubbo_request.src.dubbo_zk_client import BigdataDubboService
from export.dubbo_request.src.models import CreateCustRequest, CreateCustResponse
from export.dubbo_request.src.test_data_factory import TestDataFactory
from export.dubbo_request.config import Config

logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)


@allure.epic("大数据平台接口测试")
@allure.feature("Dubbo客群管理服务")
class TestBigdataDubboZK:
    """大数据Dubbo接口测试类"""

    @pytest.fixture(scope="class")
    def dubbo_service(self):
        """Dubbo服务fixture"""
        with allure.step("初始化Dubbo服务连接"):
            service = BigdataDubboService(
                zk_hosts=Config.ZK_HOSTS,
                zk_port=Config.ZK_PORT
            )

            if not service.health_check():
                pytest.skip("Dubbo服务不可用，跳过测试")

            yield service
            service.close()

    @allure.story("服务发现")
    @allure.severity(allure.severity_level.BLOCKER)
    @allure.title("测试ZooKeeper服务发现功能")
    def test_service_discovery(self, dubbo_service):
        """测试服务发现功能"""
        with allure.step("获取服务提供者列表"):
            providers = dubbo_service.zk_client.get_service_providers(
                "com.fbank.bigdata.cdp.api.IBigdataCustService"
            )

        with allure.step("验证服务提供者"):
            assert len(providers) > 0, "未找到可用的服务提供者"
            allure.attach(
                json.dumps(providers, ensure_ascii=False, indent=2),
                name="服务提供者列表",
                attachment_type=allure.attachment_type.JSON
            )
            logger.info(f"找到 {len(providers)} 个服务提供者")

    @allure.story("客群管理")
    @allure.severity(allure.severity_level.CRITICAL)
    @allure.title("正常创建客群功能测试")
    def test_create_cust_success(self, dubbo_service):
        """测试正常创建客群"""
        with allure.step("准备测试数据"):
            request_data = TestDataFactory.create_default_request()
            allure.attach(
                json.dumps(request_data, ensure_ascii=False, indent=2),
                name="请求数据",
                attachment_type=allure.attachment_type.JSON
            )

        with allure.step("验证请求数据格式"):
            validated_request = CreateCustRequest(**request_data)
            logger.info("请求数据验证通过")

        with allure.step("调用createCust接口"):
            start_time = time.time()
            response = dubbo_service.call_create_cust(request_data)
            logger.info("接口相应内容：{0}".format(response))
            execution_time = time.time() - start_time

            allure.attach(
                f"接口响应时间: {execution_time:.2f}秒",
                name="性能数据",
                attachment_type=allure.attachment_type.TEXT
            )

        with allure.step("验证响应结果"):
            assert response is not None, "响应不能为空"

            allure.attach(
                json.dumps(response, ensure_ascii=False, indent=2),
                name="响应数据",
                attachment_type=allure.attachment_type.JSON
            )

            # 基础验证
            if 'code' in response:
                assert response['code'] == 200, f"响应码应为200，实际为{response['code']}"
            if 'status' in response:
                assert response['status'] is True, "状态应为True"
            if 'msg' in response:
                assert '成功' in response['msg'], "响应消息应包含成功信息"

            logger.info("接口调用成功")

    # @allure.story("异常处理")
    # @allure.severity(allure.severity_level.NORMAL)
    # @allure.title("异常参数创建客群测试")
    # def test_create_cust_invalid(self, dubbo_service):
    #     """测试异常情况处理"""
    #     with allure.step("准备异常测试数据"):
    #         request_data = TestDataFactory.create_invalid_request()
    #         allure.attach(
    #             json.dumps(request_data, ensure_ascii=False, indent=2),
    #             name="异常请求数据",
    #             attachment_type=allure.attachment_type.JSON
    #         )
    #
    #     with allure.step("调用接口并验证异常处理"):
    #         response = dubbo_service.call_create_cust(request_data)
    #         assert response is not None, "响应不能为空"
    #
    #         allure.attach(
    #             json.dumps(response, ensure_ascii=False, indent=2),
    #             name="异常响应数据",
    #             attachment_type=allure.attachment_type.JSON
    #         )
    #
    # @allure.story("边界测试")
    # @allure.severity(allure.severity_level.NORMAL)
    # @allure.title("超长客群名称边界测试")
    # def test_create_cust_long_name(self, dubbo_service):
    #     """测试超长名称边界情况"""
    #     with allure.step("准备超长名称测试数据"):
    #         request_data = TestDataFactory.create_default_request()
    #         request_data["name"] = "A" * 100  # 超长名称
    #
    #         allure.attach(
    #             f"客群名称长度: {len(request_data['name'])}",
    #             name="边界数据",
    #             attachment_type=allure.attachment_type.TEXT
    #         )
    #
    #     with allure.step("调用接口"):
    #         response = dubbo_service.call_create_cust(request_data)
    #         assert response is not None


# @allure.story("性能测试")
# @allure.severity(allure.severity_level.MINOR)
# @pytest.mark.performance
# class TestPerformance:
#     """性能测试类"""
#
#     @pytest.fixture(scope="class")
#     def dubbo_service(self):
#         service = BigdataDubboService(
#             zk_hosts=Config.ZK_HOSTS,
#             zk_port=Config.ZK_PORT
#         )
#         if not service.health_check():
#             pytest.skip("服务不可用")
#         yield service
#         service.close()

    # @allure.title("接口响应时间性能测试")
    # def test_response_time(self, dubbo_service):
    #     """测试接口响应时间"""
    #     request_data = TestDataFactory.create_default_request()
    #
    #     with allure.step("执行性能测试"):
    #         start_time = time.time()
    #         response = dubbo_service.call_create_cust(request_data)
    #         end_time = time.time()
    #
    #         execution_time = end_time - start_time
    #
    #     with allure.step("验证性能指标"):
    #         assert execution_time < 10.0, f"接口响应时间过长: {execution_time:.2f}秒"
    #         assert response is not None
    #
    #         allure.attach(
    #             f"接口响应时间: {execution_time:.2f}秒",
    #             name="性能结果",
    #             attachment_type=allure.attachment_type.TEXT
    #         )

    # @allure.title("并发性能测试")
    # def test_concurrent_performance(self, dubbo_service):
    #     """测试并发性能"""
    #     import concurrent.futures
    #
    #     request_data = TestDataFactory.create_default_request()
    #
    #     with allure.step("执行并发测试（3个并发）"):
    #         start_time = time.time()
    #
    #         with concurrent.futures.ThreadPoolExecutor(max_workers=3) as executor:
    #             futures = [
    #                 executor.submit(dubbo_service.call_create_cust, request_data)
    #                 for _ in range(3)
    #             ]
    #             results = [future.result() for future in concurrent.futures.as_completed(futures)]
    #
    #         end_time = time.time()
    #         total_time = end_time - start_time
    #
    #     with allure.step("验证并发性能"):
    #         assert total_time < 15.0, f"并发测试时间过长: {total_time:.2f}秒"
    #         assert all(result is not None for result in results)
    #
    #         allure.attach(
    #             f"并发测试总时间: {total_time:.2f}秒",
    #             name="并发性能结果",
    #             attachment_type=allure.attachment_type.TEXT
    #         )