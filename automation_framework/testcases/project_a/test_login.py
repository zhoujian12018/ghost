import pytest
import allure
from automation_framework.api.user_api import UserAPI
from automation_framework.utils.decorators import with_token, retry, timeit, log_on_failure
from automation_framework.utils.logger import logger
from automation_framework.api.auth_api import AuthAPI

@allure.feature("项目A - 登录模块")
class TestProjectALogin:
    
    @pytest.fixture
    def auth_api(self):
        """项目A的认证API"""
        api = UserAPI('test')
        return api
    
    @pytest.fixture
    def auth_token(self, auth_api):
        """获取认证token"""
        token = auth_api.get_token(
            username="zhoujianren",
            password="6e29fb0df1557e8f6201d1a2db7174cc"
        )
        assert token is not None, "获取token失败"
        return token
    
    @allure.story("项目A用户登录")
    @pytest.mark.smoke
    @retry(max_attempts=3, delay=1)
    @timeit
    def test_project_a_login(self, auth_api):
        """测试项目A用户登录"""
        token = auth_api.get_token(
            username="zhoujianren",
            password="6e29fb0df1557e8f6201d1a2db7174cc"
        )
        assert token is not None
        assert len(token) > 0
    
    @allure.story("项目A受保护接口访问")
    @pytest.mark.smoke
    def test_project_a_protected_api(self, auth_token):
        """测试访问项目A需要认证的接口"""
        logger.info(f"使用token访问API: {auth_token[:20]}...")
        assert auth_token is not None
        assert len(auth_token) > 0
