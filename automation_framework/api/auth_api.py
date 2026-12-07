from .base_api import BaseAPI
from automation_framework.utils.logger import logger


class AuthAPI(BaseAPI):
    """支持认证的API基类"""

    def __init__(self, env='test'):
        super().__init__(env)
        self._token = None
        self._token_func = None

    def set_token_func(self, token_func):
        """设置获取token的函数"""
        self._token_func = token_func
        logger.info("已设置token获取函数")
        return self

    def get_token(self, username=None, password=None, endpoint=None):
        """获取token（可被装饰器使用）"""
        if self._token_func:
            token = self._token_func()
            logger.info(f"通过token_func获取到token: {token[:10]}..." if token else "获取token失败")
            return token
        elif self._token:
            logger.info(f"使用缓存的token: {self._token[:10]}...")
            return self._token
        else:
            # 默认实现：调用登录接口获取token
            return self._login_and_get_token(username, password, endpoint)

    def _login_and_get_token(self, username=None, password=None, endpoint=None):
        """默认登录实现 - 调用登录接口获取token"""
        if not username or not password:
            logger.warning("未提供用户名或密码，使用默认token")
            return "default_mock_token"
        
        login_endpoint = endpoint or "/fm-auth-portal/user/login"
        logger.info(f"调用登录接口获取token，用户: {username}, 端点: {login_endpoint}")
        
        data = {
            "username": username,
            "password": password,
            "otpCode": "1"
        }
        header = {
            "Referer": "https://authuat.fumin.com/",
            "Content-Type": "application/json;charset=UTF-8"
        }
        
        response = self.post(login_endpoint, json=data, headers=header)
        logger.info("登录请求返回报文：{0}".format(response.json()))
        
        if response.status_code == 200:
            result = response.json()
            code = result.get("code")
            
            if code == 0:
                token = result.get("data", {}).get("fm_sso_sessionid")
                if token:
                    self._token = token
                    logger.info(f"成功获取token: {token[:20]}...")
                    return token
                else:
                    logger.error("登录响应中未找到token字段")
            else:
                logger.error(f"登录失败，code: {code}, msg: {result.get('msg')}")
        else:
            logger.error(f"登录请求失败，状态码: {response.status_code}")
        
        return None

    def with_auth(self, func):
        """为API方法添加认证装饰器"""
        from automation_framework.utils.decorators import with_token
        return with_token(self.get_token)(func)