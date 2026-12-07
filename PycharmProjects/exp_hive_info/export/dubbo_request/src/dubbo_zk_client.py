import json
import logging
import socket
import time
import urllib.parse
import re
from typing import Any, Dict, List, Optional, Tuple
from kazoo.client import KazooClient


class DubboTelnetClient:
    """基于Telnet协议的Dubbo客户端"""

    def __init__(self, host: str, port: int, timeout: int = 30):
        self.host = host
        self.port = port
        self.timeout = timeout
        self.socket = None
        self.logger = logging.getLogger(__name__)

    def connect(self) -> bool:
        """连接到Dubbo服务"""
        try:
            self.socket = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
            self.socket.settimeout(self.timeout)
            self.socket.connect((self.host, self.port))
            self.logger.info(f"成功连接到Dubbo服务: {self.host}:{self.port}")
            return True
        except Exception as e:
            self.logger.error(f"连接Dubbo服务失败: {e}")
            return False

    def invoke(self, interface: str, method: str, args: list) -> Dict[str, Any]:
        """调用Dubbo方法"""
        if not self.socket:
            if not self.connect():
                raise Exception("Dubbo服务连接失败")

        try:
            # 构建Dubbo调用命令
            args_json = json.dumps(args[0], ensure_ascii=False)
            command = f"invoke {interface}.{method}({args_json})\n"
            self.logger.debug(f"发送命令: {command}")

            # 发送命令
            self.socket.send(command.encode('utf-8'))

            # 等待响应
            time.sleep(2)
            response = b""

            # 非阻塞读取响应
            self.socket.settimeout(3.0)
            try:
                while True:
                    data = self.socket.recv(4096)
                    if not data:
                        break
                    response += data
            except socket.timeout:
                pass

            response_str = response.decode('utf-8', errors='ignore')
            self.logger.debug(f"收到响应: {response_str}")

            return self.parse_response(response_str)

        except Exception as e:
            self.logger.error(f"Dubbo调用失败: {e}")
            raise
        finally:
            self.close()

    def parse_response(self, response: str) -> Dict[str, Any]:
        """解析Dubbo响应"""
        try:
            # 查找JSON响应
            lines = response.split('\n')
            for line in lines:
                line = line.strip()
                if line.startswith('{') and line.endswith('}'):
                    try:
                        return json.loads(line)
                    except json.JSONDecodeError:
                        continue

            # 如果没找到JSON，尝试从结果中提取
            match = re.search(r'result\s*[=:]\s*(\{.*\})', response, re.DOTALL)
            if match:
                try:
                    return json.loads(match.group(1))
                except json.JSONDecodeError:
                    pass

            # 返回原始响应
            return {"raw_response": response, "success": "error" in response}
        except Exception as e:
            return {"error": str(e), "raw_response": response}

    def close(self):
        """关闭连接"""
        if self.socket:
            self.socket.close()
            self.socket = None


class DubboZKClient:
    """ZooKeeper服务发现客户端"""

    def __init__(self, zk_hosts: str, zk_port: int = 2181):
        self.zk_hosts = zk_hosts
        self.zk_port = zk_port
        self.zk_client = None
        self.logger = logging.getLogger(__name__)

    def connect(self) -> bool:
        """连接ZooKeeper"""
        try:
            zk_url = f"{self.zk_hosts}:{self.zk_port}"
            self.zk_client = KazooClient(hosts=zk_url)
            self.zk_client.start()
            self.logger.info(f"成功连接到ZooKeeper: {zk_url}")
            return True
        except Exception as e:
            self.logger.error(f"连接ZooKeeper失败: {e}")
            return False

    def get_service_providers(self, interface: str) -> List[str]:
        """获取服务提供者列表"""
        if not self.zk_client:
            if not self.connect():
                return []

        try:
            service_path = f"/dubbo/{interface}/providers"
            if self.zk_client.exists(service_path):
                providers = self.zk_client.get_children(service_path)
                self.logger.info(f"找到服务提供者: {len(providers)}个")
                for i, provider in enumerate(providers):
                    self.logger.info(f"提供者 {i + 1}: {provider}")
                return providers
            else:
                self.logger.warning(f"服务路径不存在: {service_path}")
                return []
        except Exception as e:
            self.logger.error(f"获取服务提供者失败: {e}")
            return []

    def parse_provider_url(self, provider_url: str) -> Optional[Tuple[str, int]]:
        """解析提供者URL - 修复版本"""
        try:
            self.logger.debug(f"解析URL: {provider_url}")

            # URL解码
            decoded_url = urllib.parse.unquote(provider_url)
            self.logger.debug(f"解码后URL: {decoded_url}")

            if decoded_url.startswith('dubbo://'):
                # 提取主机和端口部分
                match = re.match(r'dubbo://([^/]+)/', decoded_url)
                if match:
                    host_port = match.group(1)
                    self.logger.debug(f"主机端口: {host_port}")

                    if ':' in host_port:
                        host, port_str = host_port.split(':', 1)
                        port = int(port_str)
                        self.logger.info(f"解析成功: {host}:{port}")
                        return host, port
                    else:
                        # 如果没有端口，使用默认Dubbo端口
                        self.logger.info(f"使用默认端口: {host_port}:20880")
                        return host_port, 20880

            self.logger.warning(f"无法解析的URL格式: {provider_url}")
            return None

        except Exception as e:
            self.logger.error(f"解析URL失败: {e}, URL: {provider_url}")
            return None

    def close(self):
        """关闭连接"""
        if self.zk_client:
            self.zk_client.stop()
            self.zk_client.close()


class BigdataDubboService:
    """大数据Dubbo服务封装"""

    def __init__(self, zk_hosts: str = "localhost", zk_port: int = 2181):
        self.zk_client = DubboZKClient(zk_hosts, zk_port)
        self.logger = logging.getLogger(__name__)

    """创建客群接口"""
    def call_create_cust(self, request_data: Dict[str, Any]) -> Dict[str, Any]:
        """调用createCust接口 """
        try:
            interface = "com.fbank.bigdata.cdp.api.IBigdataCustService"

            # 获取服务提供者
            providers = self.zk_client.get_service_providers(interface)
            if not providers:
                raise Exception(f"未找到服务提供者: {interface}")

            # 尝试解析每个提供者，直到找到有效的
            for provider in providers:
                host_port = self.zk_client.parse_provider_url(provider)
                if host_port:
                    host, port = host_port  # 现在这里不会报错了
                    self.logger.info(f"使用服务: {host}:{port}")

                    # 创建Dubbo客户端并尝试连接
                    dubbo_client = DubboTelnetClient(host, port)
                    try:
                        response = dubbo_client.invoke(interface, "createCust", [request_data])
                        return response
                    except Exception as e:
                        self.logger.warning(f"连接 {host}:{port} 失败: {e}")
                        continue

            raise Exception("所有服务提供者都无法连接")

        except Exception as e:
            self.logger.error(f"调用失败: {e}")
            raise

    """查询客群上线状态"""
    def call_create_cust(self, request_data: Dict[str, Any]) -> Dict[str, Any]:
        """调用createCust接口 - 修复版本"""
        try:
            interface = "com.fbank.bigdata.cdp.api.IBigdataCustService"

            # 获取服务提供者
            providers = self.zk_client.get_service_providers(interface)
            if not providers:
                raise Exception(f"未找到服务提供者: {interface}")

            # 尝试解析每个提供者，直到找到有效的
            for provider in providers:
                host_port = self.zk_client.parse_provider_url(provider)
                if host_port:
                    host, port = host_port  # 现在这里不会报错了
                    self.logger.info(f"使用服务: {host}:{port}")

                    # 创建Dubbo客户端并尝试连接
                    dubbo_client = DubboTelnetClient(host, port)
                    try:
                        response = dubbo_client.invoke(interface, "createCust", [request_data])
                        return response
                    except Exception as e:
                        self.logger.warning(f"连接 {host}:{port} 失败: {e}")
                        continue

            raise Exception("所有服务提供者都无法连接")

        except Exception as e:
            self.logger.error(f"调用失败: {e}")
            raise
    def health_check(self) -> bool:
        """健康检查"""
        try:
            providers = self.zk_client.get_service_providers(
                "com.fbank.bigdata.cdp.api.IBigdataCustService"
            )
            if providers:
                # 检查至少一个提供者可以解析
                for provider in providers:
                    if self.zk_client.parse_provider_url(provider):
                        return True
            return False
        except Exception as e:
            self.logger.error(f"健康检查失败: {e}")
            return False

    def close(self):
        """关闭所有连接"""
        if self.zk_client:
            self.zk_client.close()


# 添加调试函数
def debug_providers(zk_hosts: str, zk_port: int):
    """调试函数：查看ZooKeeper中的服务提供者"""
    zk_client = DubboZKClient(zk_hosts, zk_port)
    providers = zk_client.get_service_providers("com.fbank.bigdata.cdp.api.IBigdataCustService")

    print(f"找到 {len(providers)} 个提供者:")
    for i, provider in enumerate(providers):
        print(f"{i + 1}. {provider}")
        host_port = zk_client.parse_provider_url(provider)
        if host_port:
            print(f"   解析为: {host_port[0]}:{host_port[1]}")
        else:
            print("   解析失败")

    zk_client.close()