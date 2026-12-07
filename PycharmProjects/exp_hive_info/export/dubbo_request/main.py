#!/usr/bin/env python3
"""
Dubbo接口测试主程序
"""

import json
import logging
from src.dubbo_zk_client import BigdataDubboService
from src.test_data_factory import TestDataFactory
from config import Config


def main():
    """主函数"""
    logging.basicConfig(level=logging.INFO)
    logger = logging.getLogger(__name__)

    try:
        # 创建服务实例
        service = BigdataDubboService(
            zk_hosts=Config.ZK_HOSTS,
            zk_port=Config.ZK_PORT
        )

        # 健康检查
        if not service.health_check():
            logger.error("服务不可用")
            return

        # 准备测试数据
        request_data = TestDataFactory.create_default_request()
        logger.info(f"请求数据: {json.dumps(request_data, ensure_ascii=False, indent=2)}")

        # 调用接口
        response = service.call_create_cust(request_data)
        logger.info(f"响应数据: {json.dumps(response, ensure_ascii=False, indent=2)}")

        service.close()

    except Exception as e:
        logger.error(f"测试失败: {e}")


if __name__ == "__main__":
    main()