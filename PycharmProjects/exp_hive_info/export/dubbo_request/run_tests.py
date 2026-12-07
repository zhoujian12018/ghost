#!/usr/bin/env python3
"""
测试执行脚本
"""

import pytest
import sys
import os
from config import Config


def main():
    sys.path.insert(0, os.path.join(os.path.dirname(__file__), 'src'))

    pytest_args = [
        "src/test_bigdata_dubbo.py",
        "-v",
        "--alluredir=reports/allure-results",
        f"--log-level={Config.LOG_LEVEL}"
    ]

    exit_code = pytest.main(pytest_args)
    sys.exit(exit_code)


if __name__ == "__main__":
    main()