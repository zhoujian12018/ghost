import pytest
import allure
from automation_framework.api.user_api import UserAPI
from automation_framework.utils.decorators import with_token
from automation_framework.utils.logger import logger

@allure.feature("Token功能测试 - 通用")
class TestSimpleToken:
    
    def test_token_methods_exist(self):
        """测试token相关方法存在性"""
        api = UserAPI('test')
        assert hasattr(api, 'set_token_func')
        assert hasattr(api, 'get_token')
        logger.info("✓ Token方法存在性验证通过")
    
    def test_with_token_integration(self):
        """测试with_token装饰器集成"""
        api = UserAPI('test')
        
        def mock_token_func():
            return "test_token_123"
        
        api.set_token_func(mock_token_func)
        
        @with_token(api.get_token)
        def test_function(token=None):
            return f"Token: {token}"
        
        result = test_function()
        assert "test_token_123" in result