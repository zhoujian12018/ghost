#!/usr/bin/env python3
"""
数据驱动测试运行示例
"""

import subprocess
import sys

def run_data_driven_examples():
    """运行数据驱动测试示例"""
    
    examples = [
        # YAML数据驱动测试
        "python -m pytest testcases/project_a/test_login.py::TestProjectALogin::test_login_yaml_data_driven -v",
        
        # JSON数据驱动测试
        "python -m pytest testcases/project_a/test_login.py::TestProjectALogin::test_login_json_data_driven -v",
        
        # 参数化测试
        "python -m pytest testcases/project_a/test_login.py::TestProjectALogin::test_login_parametrized -v",
        
        # 显示详细的测试ID
        "python -m pytest testcases/project_a/test_login.py -v --tb=short"
    ]
    
    print("=== 数据驱动测试示例 ===")
    
    for i, cmd in enumerate(examples, 1):
        print(f"\n{i}. 执行: {cmd}")
        result = subprocess.run(cmd, shell=True, capture_output=True, text=True)
        
        print(f"   返回码: {result.returncode}")
        
        # 显示测试结果摘要
        if "passed" in result.stdout:
            lines = result.stdout.split('\n')
            for line in lines:
                if "passed" in line and "failed" in line:
                    print(f"   结果: {line.strip()}")
                    break

if __name__ == "__main__":
    run_data_driven_examples()