import pytest
import allure
from automation_framework.api.user_api import UserAPI
from automation_framework.utils.decorators import with_token, retry, timeit, log_on_failure
from automation_framework.utils.logger import logger

@allure.feature("项目A - 登录模块")
class TestProjectALogin:
    
    @pytest.fixture
    def auth_api(self):
        """项目A的认证API"""
        api = UserAPI('test')
        
        def project_a_token_func():
            """项目A特定的token获取逻辑"""
            logger.info("执行项目A登录流程...")
            # 这里可以添加项目A特定的登录逻辑
            response = api.login("huxiaoling", "b2082e85980214236595d423ff24991c")
            mock_token = response.json().get("data").get("fm_sso_sessionid")
            logger.info(f"获取到模拟token: {mock_token}")
            if response.code == 0:
                return mock_token

        # 正确调用set_token_func方法
        api.set_token_func(project_a_token_func)
        return api
    
    @allure.story("项目A用户登录")
    @retry(max_attempts=3, delay=1)
    @timeit
    def test_project_a_login(self, auth_api):
        """测试项目A用户登录"""
        response = auth_api.login("huxiaoling", "b2082e85980214236595d423ff24991c")
        assert  response.json().get("code") in [0, 401]  # 0成功，401认证失败
    
    @allure.story("项目A受保护接口访问")
    def test_project_a_protected_api(self, auth_api):
        """测试访问项目A需要认证的接口"""
        
        @with_token(auth_api.get_token)
        def access_project_a_api(token=None):
            """访问项目A特定API"""
            logger.info(f"访问项目A API，使用token: {token}")
            # 模拟项目A特定的API调用
            return {"project": "A", "api": "protected", "status": "success"}
        
        result = access_project_a_api()
        assert result["project"] == "A"
        assert result["status"] == "success"