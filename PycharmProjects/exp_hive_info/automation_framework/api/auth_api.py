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

    def get_token(self):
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
            logger.warning("使用默认token实现")
            return self._login_and_get_token()

    def _login_and_get_token(self):
        """默认登录实现"""
        logger.warning("使用默认登录实现，请设置token_func或实现_login_and_get_token")
        return "default_mock_token"

    def with_auth(self, func):
        """为API方法添加认证装饰器"""
        from automation_framework.utils.decorators import with_token
        return with_token(self.get_token)(func)