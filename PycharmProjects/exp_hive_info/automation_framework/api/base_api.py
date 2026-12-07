import requests
import yaml
import json
from urllib.parse import urljoin
from automation_framework.utils.logger import logger
import warnings
import os
import urllib3


class BaseAPI:
    def __init__(self, env='test', verify_ssl=None):
        self.env = env
        self.session = requests.Session()
        self._token = None
        self._token_func = None

        # 获取项目根目录
        self.project_root = self._get_project_root()
        logger.info(f"项目根目录: {self.project_root}")

        self._load_config()

        # SSL验证设置
        if verify_ssl is not None:
            self.verify_ssl = verify_ssl
        else:
            # 从配置文件中读取SSL设置
            self.verify_ssl = self.config.get('ssl_verify', env == 'prod')

        if not self.verify_ssl:
            # 禁用SSL警告
            warnings.filterwarnings('ignore', message='Unverified HTTPS request')
            urllib3.disable_warnings(urllib3.exceptions.InsecureRequestWarning)
            self.session.verify = False
            logger.warning(f"SSL验证已禁用 - 环境: {env}")
        else:
            self.session.verify = True
            logger.info(f"SSL验证已启用 - 环境: {env}")

    def _get_project_root(self):
        """获取项目根目录路径"""
        # 方法1: 通过当前文件路径推导
        current_file = os.path.abspath(__file__)
        # api/base_api.py -> 项目根目录
        project_root = os.path.dirname(os.path.dirname(current_file))

        # 验证项目根目录是否存在config.yaml
        config_path = os.path.join(project_root, 'config', 'config.yaml')
        if os.path.exists(config_path):
            return project_root

        # 方法2: 向上查找直到找到config目录
        current_dir = os.path.dirname(current_file)
        for i in range(5):  # 最多向上查找5层
            parent_dir = os.path.dirname(current_dir)
            config_path = os.path.join(parent_dir, 'config', 'config.yaml')
            if os.path.exists(config_path):
                return parent_dir
            current_dir = parent_dir

        # 方法3: 使用当前工作目录
        cwd = os.getcwd()
        config_path = os.path.join(cwd, 'config', 'config.yaml')
        if os.path.exists(config_path):
            return cwd

        # 如果都找不到，使用当前文件所在目录的父目录
        logger.warning("未找到config.yaml，使用默认路径")
        return os.path.dirname(os.path.dirname(current_file))

    def _get_config_path(self):
        """获取配置文件完整路径"""
        config_dir = os.path.join(self.project_root, 'config')
        config_path = os.path.join(config_dir, 'config.yaml')

        logger.info(f"配置文件路径: {config_path}")

        if not os.path.exists(config_path):
            raise FileNotFoundError(f"配置文件不存在: {config_path}")

        return config_path

    def _load_config(self):
        """加载配置文件"""
        config_path = self._get_config_path()

        try:
            with open(config_path, 'r', encoding='utf-8') as f:
                self.config = yaml.safe_load(f)

            env_config = self.config['environments'][self.env]
            self.base_url = env_config['base_url']
            self.timeout = self.config['common']['timeout']

            # 获取环境特定的SSL设置
            self.ssl_verify = env_config.get('ssl_verify', self.env == 'prod')

            logger.info(f"配置文件加载成功: {config_path}")
            logger.info(f"当前环境: {self.env}, Base URL: {self.base_url}")

        except FileNotFoundError:
            logger.error(f"配置文件不存在: {config_path}")
            # 使用默认配置
            self._set_default_config()
        except KeyError as e:
            logger.error(f"配置文件格式错误，缺少键: {e}")
            self._set_default_config()
        except Exception as e:
            logger.error(f"加载配置文件失败: {e}")
            self._set_default_config()

    def _set_default_config(self):
        """设置默认配置"""
        logger.warning("使用默认配置")
        self.config = {
            'environments': {
                'dev': {'base_url': 'https://authuat.fumin.com'},
                'test': {'base_url': 'https://authuat.fumin.com'},
                'prod': {'base_url': 'https://prod.example.com'},
                'dataquery': {'base_url': 'https://fsuat.fbank.com'}
            },
            'common': {'timeout': 30}
        }

        env_config = self.config['environments'][self.env]
        self.base_url = env_config['base_url']
        self.timeout = self.config['common']['timeout']
        self.ssl_verify = False  # 默认禁用SSL验证

    def _request(self, method, endpoint, **kwargs):
        url = urljoin(self.base_url, endpoint)
        kwargs.setdefault('timeout', self.timeout)

        # 设置SSL验证
        if 'verify' not in kwargs:
            kwargs['verify'] = self.ssl_verify

        logger.info(f"API请求: {method} {url}")

        try:
            response = self.session.request(method, url, **kwargs)
            logger.info(f"响应状态码: {response.status_code}")

            if response.status_code >= 400:
                logger.error(f"请求失败: {response.status_code} - {response.text}")
            else:
                logger.debug(f"响应内容: {response.text}")

            return response
        except requests.RequestException as e:
            logger.error(f"API请求失败: {e}")

            # 如果是SSL错误，提供解决方案提示
            if "CERTIFICATE_VERIFY_FAILED" in str(e):
                logger.error("SSL证书验证失败，解决方案:")
                logger.error("1. 确保config.yaml中ssl_verify设置为false")
                logger.error("2. 或安装正确的证书")
                logger.error("3. 或使用BaseAPI(env='test', verify_ssl=False)")

            raise

    def set_token_func(self, token_func):
        """设置获取token的函数"""
        self._token_func = token_func
        logger.info("已设置token获取函数")
        return self

    def get_token(self):
        """获取token（可被装饰器使用）"""
        if self._token_func:
            token = self._token_func()
            logger.info(f"通过token_func获取到token: {token[:10]}..." if token and len(token) > 10 else "获取token失败")
            return token
        elif self._token:
            logger.info(f"使用缓存的token: {self._token[:10]}...")
            return self._token
        else:
            logger.warning("使用默认token")
            return "default_mock_token"

    def with_auth(self, func):
        """为API方法添加认证装饰器"""
        from automation_framework.utils.decorators import with_token
        return with_token(self.get_token)(func)

    def get(self, endpoint, **kwargs):
        return self._request('GET', endpoint, **kwargs)

    def post(self, endpoint, **kwargs):
        return self._request('POST', endpoint, **kwargs)

    def put(self, endpoint, **kwargs):
        return self._request('PUT', endpoint, **kwargs)

    def delete(self, endpoint, **kwargs):
        return self._request('DELETE', endpoint, **kwargs)


# 创建路径调试工具
def debug_config_path():
    """调试配置文件路径"""
    api = BaseAPI('test')
    print(f"项目根目录: {api.project_root}")
    print(f"配置文件路径: {api._get_config_path()}")

    # 检查文件是否存在
    config_path = api._get_config_path()
    print(f"配置文件存在: {os.path.exists(config_path)}")

    if os.path.exists(config_path):
        with open(config_path, 'r', encoding='utf-8') as f:
            content = f.read()
            print(f"配置文件内容前200字符: {content[:200]}")