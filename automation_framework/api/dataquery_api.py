from .auth_api import AuthAPI
from automation_framework.utils.decorators import validate_schema, timeit, retry
from automation_framework.utils.logger import logger


class UserAPI(AuthAPI):  # 这里应该正确继承AuthAPI
    def __init__(self, env='test'):
        super().__init__(env)  # 确保调用父类初始化

    def query(self, querymap):
        """用户登录接口"""
        endpoint = "/data-mart-api/dataquery/data/query"
        header = {"Content-Type": "application/json;charset=UTF-8"}
        response = self.post(endpoint, data=querymap,headers = header)
        logger.info("请求返回报文：{0}".format(response.json()))
        return response

