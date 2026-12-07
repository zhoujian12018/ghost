import os
import re
import pytest
import yaml
import allure
from automation_framework.utils.logger import Logger, set_project_name, logger
from automation_framework.utils.email_utils import email_sender


def pytest_addoption(parser):
    """添加自定义命令行选项"""
    parser.addoption("--env", action="store", default="test",
                     help="测试环境：dev, test, prod")
    parser.addoption("--browser", action="store", default="chrome",
                     help="浏览器类型：chrome, firefox")
    parser.addoption("--headless", action="store_true",
                     help="无头模式运行")
    parser.addoption(
        '--report-path',
        action='store',
        default='reports/allure-results',
        help='Allure 结果目录路径'
    )
    parser.addoption(
        '--project',
        action='store',
        default=None,
        help='指定测试项目：project_a, project_b 等'
    )


@pytest.fixture(scope="session")
def env_config(request):
    """环境配置fixture"""
    env = request.config.getoption("--env")
    with open('config/config.yaml', 'r', encoding='utf-8') as f:
        config = yaml.safe_load(f)
    return config['environments'][env]


@pytest.fixture(scope="session")
def project_name(request):
    """获取项目名称"""
    return request.config.getoption("--project")


@pytest.fixture(scope="session")
def logger(project_name):
    """获取项目特定的日志记录器"""
    return Logger.get_logger(project_name)


@pytest.hookimpl(trylast=True)
def pytest_configure(config):
    """配置阶段 - 设置项目和环境的报告/日志目录"""
    project = config.getoption("--project")
    set_project_name(project)
    
    global logger
    logger = Logger.get_logger(project)
    
    if project:
        base_dir = os.path.join("reports", project)
        allure_dir = os.path.join(base_dir, "allure-results")
        html_dir = os.path.join(base_dir, "html")
        
        os.makedirs(allure_dir, exist_ok=True)
        os.makedirs(html_dir, exist_ok=True)
        
        config.option.alluredir = allure_dir
        config.option.htmlpath = os.path.join(html_dir, "report.html")


@pytest.hookimpl(hookwrapper=True)
def pytest_runtest_makereport(item, call):
    """收集测试报告"""
    outcome = yield
    rep = outcome.get_result()
    pass


def _detect_project_from_path(item_path):
    """从测试路径自动检测项目名称"""
    if not item_path:
        return None
    match = re.search(r'testcases/(project_\w+)', item_path)
    return match.group(1) if match else None


def pytest_terminal_summary(terminalreporter, exitstatus, config):
    """测试结束后的钩子函数 - 按项目发送报告"""
    project = config.getoption("--project")
    
    if project:
        html_report = os.path.join("reports", project, "html", "report.html")
    else:
        html_report = os.path.join("reports", "html", "report.html")
    
    if os.path.exists(html_report):
        project_logger = Logger.get_logger(project)
        project_logger.info(f"生成测试报告: {html_report}")
        
        try:
            case_count = terminalreporter._session.testscollected
            subject = f"自动化测试报告 - {case_count} 个用例"
            if project:
                subject = f"[{project}] {subject}"
            
            email_sender.send_html_email(
                report_path=html_report,
                subject=subject
            )
        except Exception as e:
            project_logger.error(f"发送报告邮件失败: {e}")
    else:
        project_logger = Logger.get_logger(project)
        project_logger.warning(f"测试报告文件不存在: {html_report}")

# @pytest.fixture
# def browser(request):
#     """浏览器fixture"""
#     browser_type = request.config.getoption("--browser")
#     headless = request.config.getoption("--headless")
#
#     if browser_type == "chrome":
#         options = Options()
#         if headless:
#             options.add_argument("--headless")
#         options.add_argument("--no-sandbox")
#         options.add_argument("--disable-dev-shm-usage")
#         options.add_argument("--disable-gpu")
#
#         try:
#             driver = webdriver.Chrome(
#                 service=Service(ChromeDriverManager().install()),
#                 options=options
#             )
#         except Exception as e:
#             logger.error(f"浏览器启动失败: {e}")
#             # 备用方案：使用系统已安装的Chrome
#             driver = webdriver.Chrome(options=options)
#     else:
#         raise ValueError(f"不支持的浏览器类型: {browser_type}")
#
#     driver.implicitly_wait(10)
#     driver.maximize_window()
#
#     yield driver
#
#     # 测试结束后关闭浏览器
#     driver.quit()
#     logger.info("浏览器已关闭")
#
#
# @pytest.fixture
# def api_client(request):
#     """API客户端fixture"""
#     from api.base_api import BaseAPI
#     env = request.config.getoption("--env")
#     return BaseAPI(env)
#
#
# @pytest.hookimpl(tryfirst=True, hookwrapper=True)
# def pytest_runtest_makereport(item, call):
#     """生成Allure报告时附加截图"""
#     outcome = yield
#     report = outcome.get_result()
#
#     if report.when == "call" and report.failed:
#         # 如果测试失败且使用了browser fixture，则截图
#         if "browser" in item.fixturenames:
#             try:
#                 browser = item.funcargs["browser"]
#                 allure.attach(
#                     browser.get_screenshot_as_png(),
#                     name="screenshot",
#                     attachment_type=allure.attachment_type.PNG
#                 )
#             except Exception as e:
#                 logger.error(f"截图失败: {e}")