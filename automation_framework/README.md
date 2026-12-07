# Pytest 自动化测试框架

## 项目概述
基于pytest的自动化测试框架，支持API测试和UI测试，具备数据驱动、多环境配置、报告生成等功能。

## 功能特性
- ✅ 多环境配置支持（dev/test/prod）
- ✅ API测试封装
- ✅ UI测试（Page Object模式）
- ✅ 数据驱动测试
- ✅ 数据库操作支持
- ✅ 日志记录（按项目区分）
- ✅ Allure报告生成（按项目区分）
- ✅ HTML报告生成（按项目区分）
- ✅ 并发测试支持
- ✅ 邮件通知

## 快速开始

### 1. 安装依赖
```bash
pip install -r requirements.txt
```

### 2. 运行测试

```bash
# 运行所有测试
python run_tests.py

# 运行冒烟测试
python run_tests.py --mark smoke

# 运行指定测试集冒烟测试
python -m pytest testcases/project_a/test_login.py -m smoke -v

# 运行指定项目（日志和报告按项目区分）
python run_tests.py --project project_a --html

# 运行指定模块
python run_tests.py --module test_dataquery --html

# 生成HTML报告
python run_tests.py --html

# 运行YAML数据驱动测试
python -m pytest testcases/project_a/test.py::TestProjectALogin::test_login_yaml_data_driven -v 

# 运行指定项目下模块的指定用例
python -m pytest testcases/project_a/test_login.py::TestProjectALogin::test_project_a_protected_api -v


# 运行所有登录测试
python -m pytest testcases/project_a/test_login.py -v
```

### 3. 目录结构

运行 `python run_tests.py --project project_a --html` 后：

```
logs/
├── project_a/
│   └── test_20261119.log
reports/
├── project_a/
│   ├── allure-results/
│   └── html/
│       └── report.html
└── html/
    └── report.html（所有测试的总报告）
```