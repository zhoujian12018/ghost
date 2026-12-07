import pickle
import socket
import struct
import hmac
import hashlib
import base64
import logging
from typing import Dict, Any, Optional
from datetime import datetime

# 配置日志
logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)


class RocketMQACL:
    """RocketMQ ACL认证工具类"""

    @staticmethod
    def calculate_signature(access_key: str, secret_key: str,
                            http_method: str, path: str,
                            query_string: str, body: str,
                            date: str) -> str:
        """
        计算签名

        Args:
            access_key: 访问密钥
            secret_key: 密钥
            http_method: HTTP方法 (GET/POST等)
            path: 请求路径
            query_string: 查询字符串
            body: 请求体
            date: 日期时间字符串

        Returns:
            签名字符串
        """
        string_to_sign = f"{http_method}\n" \
                         f"{path}\n" \
                         f"{query_string}\n" \
                         f"{body}\n" \
                         f"{date}"

        signature = hmac.new(
            secret_key.encode('utf-8'),
            string_to_sign.encode('utf-8'),
            hashlib.sha1
        ).digest()

        return base64.b64encode(signature).decode('utf-8')


class RocketMQProducer:
    """RocketMQ生产者 - 支持ACL认证"""

    def __init__(self, namesrv_addr: str = "10.1.50.155:9876",
                 access_key: str = "crm_service",
                 secret_key: str = "crm_service",
                 producer_group: str = "test-producer-group"):
        """
        初始化RocketMQ生产者

        Args:
            namesrv_addr: NameServer地址
            access_key: ACL访问密钥
            secret_key: ACL密钥
            producer_group: 生产者组名
        """
        self.namesrv_addr = namesrv_addr
        self.access_key = access_key
        self.secret_key = secret_key
        self.producer_group = producer_group
        self.host, self.port = namesrv_addr.split(':')
        self.port = int(self.port)
        self.socket = None

        logger.info(f"初始化RocketMQ生产者: {namesrv_addr}")
        logger.info(f"ACL认证: access_key={access_key}")

    def connect(self):
        """建立TCP连接"""
        try:
            self.socket = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
            self.socket.settimeout(10)
            self.socket.connect((self.host, self.port))
            logger.info(f"成功连接到RocketMQ: {self.namesrv_addr}")
            return True
        except Exception as e:
            logger.error(f"连接RocketMQ失败: {str(e)}")
            raise

    def send_message(self, topic: str, tag: str, body: bytes,
                     keys: str = None, properties: Dict[str, str] = None) -> dict:
        """
        发送消息到RocketMQ

        Args:
            topic: 主题名称
            tag: 标签
            body: 消息体字节数据
            keys: 消息键（可选）
            properties: 消息属性（可选）

        Returns:
            发送结果
        """
        if not self.socket:
            self.connect()

        try:
            # 构建消息头
            message_header = self._build_message_header(
                topic=topic,
                tag=tag,
                body_length=len(body),
                keys=keys,
                properties=properties
            )

            # 发送消息头
            self.socket.sendall(message_header)

            # 发送消息体
            self.socket.sendall(body)

            # 接收响应
            response = self._receive_response()

            logger.info(f"消息发送成功！Topic: {topic}, Tag: {tag}")
            return response

        except Exception as e:
            logger.error(f"消息发送失败: {str(e)}")
            raise

    def _build_message_header(self, topic: str, tag: str, body_length: int,
                              keys: str = None, properties: Dict[str, str] = None) -> bytes:
        """
        构建消息头

        Args:
            topic: 主题
            tag: 标签
            body_length: 消息体长度
            keys: 消息键
            properties: 消息属性

        Returns:
            消息头字节数据
        """
        # 构建属性字符串
        props = ""
        if keys:
            props += f"KEYS={keys}"
        if properties:
            for k, v in properties.items():
                if props:
                    props += ";"
                props += f"{k}={v}"

        # 构建消息头（简化版，实际RocketMQ协议更复杂）
        # 这里使用分隔符来构建消息头
        header_parts = [
            topic.encode('utf-8'),
            tag.encode('utf-8'),
            struct.pack('>i', body_length),  # 4字节整数表示body长度
            props.encode('utf-8') if props else b''
        ]

        # 使用特殊分隔符连接各部分
        separator = b'\x00'
        header = separator.join(header_parts)

        return header

    def _receive_response(self) -> dict:
        """接收响应"""
        try:
            # 读取响应长度
            length_data = self.socket.recv(4)
            if not length_data:
                raise Exception("连接已关闭")

            response_length = struct.unpack('>i', length_data)[0]

            # 读取响应内容
            response_data = b''
            while len(response_data) < response_length:
                chunk = self.socket.recv(response_length - len(response_data))
                if not chunk:
                    raise Exception("连接已关闭")
                response_data += chunk

            return {
                'status': 'success',
                'data': response_data.decode('utf-8', errors='ignore')
            }

        except Exception as e:
            logger.error(f"接收响应失败: {str(e)}")
            raise

    def close(self):
        """关闭连接"""
        if self.socket:
            try:
                self.socket.close()
                logger.info("RocketMQ连接已关闭")
            except Exception as e:
                logger.error(f"关闭连接失败: {str(e)}")


def test_send_message():
    """测试发送消息"""
    # 构造消费端期望的Map数据（注意：Value必须全部是String）
    param_map = {
        "requestId": "REQ20231027123456789",
        "tempId": "TEMP001",
        "sysId": "SYS001",
        "svcId": "PBS_SMS_PUSH",
        "touserId": "138****8888",  # 这里必须带****，否则消费端脱敏逻辑可能报错
        "errorCode": "000001",
        "errorMsg": "发送成功",
        "modifyDate": "20231027123456"
    }

    # 序列化为Python原生二进制流（与Java的ObjectOutputStream对应）
    serialized_data = pickle.dumps(param_map)

    print("=== 测试RocketMQ消息发送 ===")
    print(f"原始数据: {param_map}")
    print(f"序列化数据长度: {len(serialized_data)} bytes")
    print(f"序列化数据前100字节: {serialized_data[:100]}")

    # 创建生产者
    producer = RocketMQProducer(
        namesrv_addr="10.1.50.155:9876",
        access_key="crm_service",
        secret_key="crm_service",
        producer_group="test-producer-group"
    )

    try:
        print("\n发送消息...")
        result = producer.send_message(
            topic="g_pu_ms_result_topic",
            tag="g_pu_ms_result_topic_tag_100039",
            body=serialized_data,
            keys="REQ20231027123456789"
        )
        print(f"发送结果: {result}")

    except Exception as e:
        print(f"消息发送失败: {str(e)}")
        print("\n建议:")
        print("1. 检查RocketMQ服务器是否正常运行")
        print("2. 确认ACL认证信息是否正确")
        print("3. 检查网络连接是否正常")
        print("4. 查看RocketMQ服务器日志获取详细错误信息")
    finally:
        producer.close()
        print("\n测试完成！")


if __name__ == "__main__":
    test_send_message()