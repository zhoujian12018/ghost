#!/usr/bin/env python3
"""
支持分层运行的测试脚本
"""

import subprocess
import sys
import argparse
import os
from utils.logger import logger

def run_tests(args):
    """运行测试"""
    cmd = [sys.executable, "-m", "pytest"]

    if args.mark:
        cmd.extend(["-m", args.mark])

    # 处理测试路径选择
    test_path = None
    if args.project:
        test_path = f"testcases/{args.project}/"
    elif args.category:
        test_path = f"testcases/{args.category}/"
    elif args.module:
        # 查找模块文件
        possible_paths = [
            f"testcases/{args.module}",
            f"testcases/{args.module}.py",
            f"testcases/common/{args.module}",
            f"testcases/common/{args.module}.py",
            f"testcases/api/{args.module}",
            f"testcases/api/{args.module}.py",
            f"testcases/ui/{args.module}",
            f"testcases/ui/{args.module}.py",
            f"testcases/project_a/{args.module}",
            f"testcases/project_a/{args.module}.py",
            f"testcases/project_b/{args.module}",
            f"testcases/project_b/{args.module}.py"
        ]

        for path in possible_paths:
            if os.path.exists(path):
                test_path = path
                break

        if not test_path:
            logger.error(f"找不到测试模块: {args.module}")
            return 1
    else:
        test_path = "testcases/"

    cmd.append(test_path)

    # 添加自定义参数
    if args.env:
        cmd.extend(["--env", args.env])

    if args.project:
        cmd.extend(["--project", args.project])

    if args.headless:
        cmd.append("--headless")

    # 添加其他参数
    if args.verbose:
        cmd.append("-v")

    if args.html:
        if args.project:
            os.makedirs(f"reports/{args.project}/html", exist_ok=True)
            cmd.append(f"--html=reports/{args.project}/html/report.html")
        else:
            os.makedirs("reports/html", exist_ok=True)
            cmd.append("--html=reports/html/report.html")

    if args.project:
        os.makedirs(f"reports/{args.project}/allure-results", exist_ok=True)
        cmd.extend(["--alluredir", f"reports/{args.project}/allure-results"])
    else:
        os.makedirs("reports/allure-results", exist_ok=True)
        cmd.extend(["--alluredir", "reports/allure-results"])

    logger.info(f"执行命令: {' '.join(cmd)}")

    try:
        result = subprocess.run(cmd, check=False)
        return result.returncode
    except Exception as e:
        logger.error(f"测试执行失败: {e}")
        return 1


def main():
    parser = argparse.ArgumentParser(description="分层运行自动化测试")

    # 测试选择参数
    group = parser.add_mutually_exclusive_group()
    group.add_argument("--project", help="运行特定项目的测试")
    group.add_argument("--category", choices=["common", "api", "ui"],
                       help="运行特定类别的测试")
    group.add_argument("--module", help="运行特定模块的测试")

    # 其他参数
    parser.add_argument("--mark", "-m", help="运行指定标记的测试")
    parser.add_argument("--env", choices=["dev", "test", "prod"],
                        default="test", help="测试环境")
    parser.add_argument("--headless", action="store_true",
                        help="无头模式运行")
    parser.add_argument("--verbose", "-v", action="store_true",
                        help="详细输出")
    parser.add_argument("--html", action="store_true",
                        help="生成HTML报告")

    args = parser.parse_args()

    return_code = run_tests(args)
    sys.exit(return_code)


if __name__ == "__main__":
    sys.exit(main())