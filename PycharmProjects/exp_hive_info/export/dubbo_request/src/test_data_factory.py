import random
import string
from typing import Dict, Any


class TestDataFactory:
    """测试数据工厂"""

    @staticmethod
    def random_string(length: int = 8) -> str:
        return ''.join(random.choices(string.ascii_letters + string.digits, k=length))

    @staticmethod
    def create_default_request() -> Dict[str, Any]:
        """创建默认请求数据"""
        suffix = TestDataFactory.random_string(6)
        return {
            "name": f"测试客群_{suffix}",
            "crowdCode": f"crowd_{suffix}",
            "crowdName": f"人群_{suffix}",
            "pushIntervalType": 0,
            "pushIntervalList": None,
            "executeTime": "10:20",
            "productNo": f"product_{suffix}",
            "sceneNo": f"scene_{suffix}",
            "sceneName": f"场景_{suffix}",
            "busiUser": f"user_{suffix}",
            "custKey": "cust_id_no",
            "publicTableRelationTelField": "tel_no",
            "relationFields": [
                {
                    "field": "param1",
                    "relationDb": "cdp",
                    "relationTable": "test1",
                    "relationField": "field1",
                    "defaultValue": "11",
                    "type": "string",
                    "desc": "字段描述"
                }
            ],
            "relationKeys": [
                {
                    "relationDb": "cdp",
                    "relationTable": "test1",
                    "key": "id"
                }
            ]
        }

    @staticmethod
    def create_invalid_request() -> Dict[str, Any]:
        """创建无效请求数据"""
        data = TestDataFactory.create_default_request()
        data["pushIntervalType"] = 5  # 无效值
        return data