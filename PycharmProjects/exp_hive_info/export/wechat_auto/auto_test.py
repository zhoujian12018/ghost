import re
import time
from typing import Optional
import requests
from wxauto import WeChat  # 需要安装第三方库


class DragonBot:
    def __init__(self, target_group: str, admin_users: list):
        self.wx = WeChat()
        self.target_group = target_group
        self.admin_users = admin_users
        self.dragon_pattern = re.compile(
            r'^(接龙|【接龙】)[\s\S]*?\n1\..*?(\n\d+\..*?)*$',
            re.MULTILINE
        )
        self.last_msg_time = time.time()

    def _is_dragon_message(self, msg: str) -> bool:
        """判断是否为接龙消息"""
        return bool(self.dragon_pattern.match(msg.strip()))

    def _parse_dragon_content(self, msg: str) -> dict:
        """解析接龙内容"""
        lines = [line.strip() for line in msg.split('\n') if line.strip()]
        return {
            "title": lines[0],
            "items": [line.split('.', 1)[1].strip() for line in lines[1:] if '.' in line]
        }

    def _auto_reply_dragon(self, content: dict):
        """自动续写接龙"""
        current_number = len(content["items"]) + 1
        auto_reply = f"\n{current_number}. 自动接龙条目（示例）"
        self.wx.SendMsg(auto_reply, self.target_group)

    def monitor_group(self):
        """监控群消息"""
        while True:
            try:
                latest_msg = self.wx.GetLastMessage(self.target_group)

                # 检查消息条件
                if (latest_msg.time > self.last_msg_time and
                        latest_msg.sender in self.admin_users and
                        self._is_dragon_message(latest_msg.content)):
                    print(f"检测到接龙消息：{latest_msg.content}")
                    content = self._parse_dragon_content(latest_msg.content)
                    self._auto_reply_dragon(content)
                    self.last_msg_time = time.time()

                time.sleep(3)

            except Exception as e:
                print(f"监控出错：{str(e)}")
                time.sleep(10)


if __name__ == "__main__":
    # 配置参数
    config = {
        "target_group": "测试群",  # 需要监控的群名称
        "admin_users": ["管理员1", "管理员2"]  # 指定用户微信昵称
    }

    bot = DragonBot(**config)
    bot.monitor_group()