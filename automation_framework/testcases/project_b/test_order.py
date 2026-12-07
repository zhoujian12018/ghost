import pytest
import allure
from automation_framework.api.user_api import UserAPI
from automation_framework.utils.decorators import with_token, validate_schema, skip_in_env
from automation_framework.utils.logger import logger

@allure.feature("项目B - 订单模块")
class TestProjectBOrder:
    
    @pytest.fixture
    def order_api(self):
        """项目B的订单API"""
        api = UserAPI('test')
        
        def project_b_token_func():
            """项目B特定的token获取逻辑"""
            logger.info("执行项目B登录流程...")
            # 项目B可能有不同的认证方式
            return "project_b_special_token"
        
        api.set_token_func(project_b_token_func)
        return api
    
    @allure.story("项目B创建订单")
    @skip_in_env(["prod"])  # 生产环境跳过创建订单测试
    def test_create_project_b_order(self, order_api):
        """测试项目B创建订单"""
        
        order_schema = {
            "type": "object",
            "properties": {
                "order_id": {"type": "string"},
                "amount": {"type": "number"},
                "status": {"type": "string"}
            },
            "required": ["order_id", "amount"]
        }
        
        @validate_schema(order_schema)
        @with_token(order_api.get_token)
        def create_order(token=None):
            """创建项目B订单"""
            logger.info(f"创建项目B订单，token: {token}")
            # 模拟订单创建
            return {
                "order_id": f"B_{int(time.time())}",
                "amount": 100.0,
                "status": "created",
                "project": "B"
            }
        
        result = create_order()
        assert result["project"] == "B"
        assert "B_" in result["order_id"]