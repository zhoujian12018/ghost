import os
from dotenv import load_dotenv

load_dotenv()


class Config:
    """配置类"""

    # ZooKeeper配置
    ZK_HOSTS = os.getenv("ZK_HOSTS", "localhost")
    ZK_PORT = int(os.getenv("ZK_PORT", "2181"))
    ZK_TIMEOUT = int(os.getenv("ZK_TIMEOUT", "30"))

    # Dubbo服务配置
    DUBBO_INTERFACE = "com.fbank.bigdata.cdp.api.IBigdataCustService"
    DUBBO_VERSION = "1.0"
    DUBBO_GROUP = "cust-biddata"

    # 测试配置
    TEST_ENV = os.getenv("TEST_ENV", "dev")
    LOG_LEVEL = os.getenv("LOG_LEVEL", "INFO")