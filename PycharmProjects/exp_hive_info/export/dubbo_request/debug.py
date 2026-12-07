#!/usr/bin/env python3
"""
调试ZooKeeper连接
"""

from src.dubbo_zk_client import debug_providers
from config import Config

if __name__ == "__main__":
    print("开始调试ZooKeeper连接...")
    debug_providers(Config.ZK_HOSTS, Config.ZK_PORT)