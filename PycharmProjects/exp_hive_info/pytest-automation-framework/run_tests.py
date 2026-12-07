# #!/usr/bin/env python3
# """
# 支持分层运行的测试脚本
# """
#
# import subprocess
# import sys
# import argparse
# import os
# from automation_framework.utils.logger import logger
#
# def run_tests(args):
#     """运行测试"""
#     cmd = [sys.executable, "-m", "pytest"]
#
#     if args.mark:
#         cmd.extend(["-m", args.mark])
#
#     # 处理测试路径
#     if args.project:
#         # 运行特定项目的测试
#         cmd.append(f"testcases/{args.project}/")
#     elif args.module:
#         # 运行特定模块
#         if args.module.endswith(".py"):
#             cmd.append(f"testcases/{args.module}")
#         else:
#             # 尝试在不同目录中查找