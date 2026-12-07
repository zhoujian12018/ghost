from .auth_api import AuthAPI
from automation_framework.utils.decorators import validate_schema, timeit, retry
from automation_framework.utils.logger import logger


class UserAPI(AuthAPI):  # 这里应该正确继承AuthAPI
    def __init__(self, env='test'):
        super().__init__(env)  # 确保调用父类初始化

    def get_token(self, username=None, password=None, endpoint="/fm-auth-portal/user/login"):
        """获取token，支持自定义登录端点"""
        return super().get_token(username, password, endpoint)
    
    def get_user_info(self, user_id, token=None):
        """获取用户信息"""
        endpoint = f"/api/users/{user_id}"
        headers = {}
        if token:
            headers['Authorization'] = f"Bearer {token}"
        
        response = self.get(endpoint, headers=headers)
        return response
    
    def create_user(self, user_data, token=None):
        """创建用户"""
        endpoint = "/api/users"
        headers = {}
        if token:
            headers['Authorization'] = f"Bearer {token}"
        
        response = self.post(endpoint, json=user_data, headers=headers)
        return response

    def query(self, user_id, token=None):
        """获取用户信息"""
        endpoint = f"/api/users/{user_id}"
        headers = {}
        if token:
            headers['Authorization'] = f"Bearer {token}"

        response = self.get(endpoint, headers=headers)
        return response