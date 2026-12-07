# Pytest 自动化测试框架

## 项目概述
基于pytest的自动化测试框架，支持API测试和UI测试，具备数据驱动、多环境配置、报告生成等功能。

## 功能特性
- ✅ 多环境配置支持（dev/test/prod）
- ✅ API测试封装
- ✅ UI测试（Page Object模式）
- ✅ 数据驱动测试
- ✅ 数据库操作支持
- ✅ 日志记录
- ✅ Allure报告生成
- ✅ HTML报告生成
- ✅ 并发测试支持

## 快速开始

### 1. 安装依赖
```bash
pip install -r requirements.txt

# 运行所有测试
python run_tests.py

# 运行冒烟测试
python run_tests.py --mark smoke

# 运行指定模块
python run_tests.py --module project_a/test_dataquery.py --html

# 生成HTML报告
python run_tests.py --html

python run_tests.py --project project_a --html

# 运行YAML数据驱动测试
python -m pytest testcases/project_a/test.py::TestProjectALogin::test_login_yaml_data_driven -v 

# 运行所有登录测试
python -m pytest testcases/project_a/test_login.py -v

# 查看详细的测试用例名称
python -m pytest testcases/project_a/test_login.py -v --tb=short

python -m pytest  testcases/project_a/test.py::TestProjectALogin::test_login_yaml_data_driven -v --html=report.html

sqlacodegen mysql+pymysql://root:Jtv4NE1l@host/fmrealtimedb --outfile models.py