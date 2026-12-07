import pytest
import allure
import time
from automation_framework.utils.decorators import (
    with_token, timeit, retry, log_on_failure, validate_schema,
    skip_in_env, timeout, cleanup
)
from automation_framework.api.user_api import UserAPI
from automation_framework.utils.logger import logger

@allure.feature("装饰器演示 - 通用功能")
class TestDecoratorsDemo:

    @pytest.fixture
    def user_api(self):
        """创建用户API实例"""
        api = UserAPI('test')

        # 设置token获取函数
        def get_token():
            logger.info("自动执行登录获取token...")
            # 模拟登录获取token
            response = api.login("huxiaoling", "b2082e85980214236595d423ff24991c")
            mock_token = response.json().get("data").get("fm_sso_sessionid")
            logger.info(f"获取到模拟token: {mock_token}")
            return mock_token

        # 正确调用set_token_func方法
        api.set_token_func(get_token)
        return api

    @allure.story("基本with_token使用")
    def test_basic_with_token(self, user_api):
        """测试基本with_token装饰器用法"""

        @with_token(user_api.get_token)
        def call_protected_api(token=None):
            """需要token的API调用"""
            logger.info(f"使用token调用API: {token}")
            # 模拟API调用
            return {"status": "success", "data": "protected_data", "token_used": token}

        result = call_protected_api()
        assert result["status"] == "success"
        assert "token_used" in result
        logger.info(f"API调用成功，使用的token: {result['token_used']}")

    @allure.story("API类中的with_token应用")
    def test_api_class_integration(self, user_api):
        """测试API类中集成with_token"""

        # 测试API类自带的认证方法
        @user_api.with_auth
        def test_api_call(headers=None):
            """使用API类的with_auth装饰器"""
            logger.info(f"调用带认证的API，headers: {headers}")
            # 这里可以调用实际的API
            return {"status": "success", "headers": headers}

        result = test_api_call()
        assert result["status"] == "success"

    @allure.story("组合装饰器使用")
    def test_combined_decorators(self, user_api):
        """测试多个装饰器组合使用"""

        @retry(max_attempts=2, delay=0.5)
        @timeit
        @with_token(user_api.get_token)
        @log_on_failure
        def call_api_with_retry(token=None):
            """带重试和性能监控的API调用"""
            import random
            # 模拟偶发失败
            if random.random() < 0.3:
                raise ConnectionError("模拟网络错误")
            return {"data": "success", "token_used": token}

        result = call_api_with_retry()
        assert "success" in result["data"]

    @allure.story("跳过生产环境测试")
    @skip_in_env(["prod"])
    def test_destructive_operation(self, user_api):
        """破坏性操作，跳过生产环境"""

        @with_token(user_api.get_token)
        def delete_test_data(token=None):
            """删除测试数据"""
            logger.info(f"使用token执行删除操作: {token}")
            return {"operation": "delete", "status": "success", "token": token}

        result = delete_test_data()
        assert result["status"] == "success"

    @allure.story("实际业务场景演示")
    def test_user_workflow(self, user_api):
        """实际用户工作流测试"""

        # 模拟用户ID
        test_user_id = 123

        @with_token(user_api.get_token)
        def get_user_info(token=None):
            """获取用户信息"""
            logger.info(f"获取用户 {test_user_id} 的信息，使用token: {token}")
            # 模拟API响应
            return {
                "id": test_user_id,
                "username": "test_user",
                "email": "test@example.com",
                "status": "active"
            }

        @validate_schema({
            "type": "object",
            "properties": {
                "id": {"type": "number"},
                "username": {"type": "string"},
                "email": {"type": "string"},
                "status": {"type": "string"}
            },
            "required": ["id", "username", "email"]
        })
        @with_token(user_api.get_token)
        def update_user_info(user_data, token=None):
            """更新用户信息"""
            logger.info(f"更新用户信息，使用token: {token}")
            # 模拟更新操作
            return {"status": "updated", "user_data": user_data}

        # 执行工作流
        user_info = get_user_info()
        assert user_info["id"] == test_user_id

        update_data = {"email": "updated@example.com"}
        update_result = update_user_info(update_data)
        assert update_result["status"] == "updated"


# 更简单的演示用例
@allure.feature("简化版装饰器演示")
class TestSimpleDecoratorUsage:

    def test_simple_with_token(self):
        """最简单的with_token使用示例"""

        from automation_framework.api.user_api import UserAPI

        # 创建API实例
        api = UserAPI('test')

        # 设置简单的token获取函数
        def simple_token_func():
            return "simple_test_token_123"

        api.set_token_func(simple_token_func)

        # 使用装饰器
        @with_token(api.get_token)
        def simple_api_call(token=None):
            logger.info(f"简单API调用，token: {token}")
            return f"API调用成功，token: {token}"

        result = simple_api_call()
        assert "成功" in result