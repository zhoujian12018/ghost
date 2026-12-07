import pytest
import allure
from automation_framework.api.user_api import UserAPI
from automation_framework.utils.decorators import with_token, retry, validate_schema
from automation_framework.utils.logger import logger

@allure.feature("API测试 - 用户模块")
class TestUserAPI:
    
    @pytest.fixture
    def user_api(self):
        """用户API实例"""
        api = UserAPI('test')
        return api
    
    @allure.story("用户登录API")
    @retry(max_attempts=3, delay=1)
    def test_user_login_api(self, user_api):
        """测试用户登录API"""
        response = user_api.login("test_user", "test_password")
        assert response.status_code in [200, 401]
    
    @allure.story("获取用户信息API")
    def test_get_user_info_api(self, user_api):
        """测试获取用户信息API"""
        
        # 先登录获取token
        login_response = user_api.login("test_user", "test_password")
        if login_response.status_code == 200:
            token = login_response.json().get("token")
            user_api._token = token
            
            @with_token(user_api.get_token)
            def get_user_info(token=None):
                """获取用户信息"""
                return user_api.get_user_info(123)
            
            response = get_user_info()
            assert response.status_code in [200, 404]