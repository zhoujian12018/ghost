import os
import smtplib
import yaml
from email.mime.text import MIMEText
from email.mime.multipart import MIMEMultipart
from email.mime.base import MIMEBase
from email import encoders
from pathlib import Path
from .logger import logger


class EmailSender:
    """邮件发送工具类"""

    def __init__(self, config_path: str = None):
        """
        初始化邮件发送器
        
        Args:
            config_path: 配置文件路径，默认为 config/config.yaml
        """
        if config_path is None:
            config_path = Path(__file__).parent.parent.parent / 'config' / 'config.yaml'
        
        self.config = self._load_config(config_path)
        self.enabled = self.config.get('email_config', {}).get('enabled', False)
        
        if self.enabled:
            self.smtp_server = self.config['email_config']['smtp_server']
            self.smtp_port = self.config['email_config']['smtp_port']
            self.sender_email = self.config['email_config']['sender_email']
            self.sender_password = self.config['email_config']['sender_password']
            self.use_ssl = self.config['email_config'].get('use_ssl', True)
            self.receivers = self.config['email_config'].get('receivers', [])
            self.subject_prefix = self.config['email_config'].get('subject_prefix', '')
        else:
            logger.info("邮件发送功能已禁用")

    def _load_config(self, config_path: str) -> dict:
        """加载配置文件"""
        try:
            with open(config_path, 'r', encoding='utf-8') as f:
                return yaml.safe_load(f)
        except Exception as e:
            logger.error(f"加载配置文件失败: {e}")
            return {}

    def send_html_email(self, report_path: str, subject: str = None, body: str = None):
        """
        发送 HTML 邮件，包含 HTML 报告作为附件和正文
        
        Args:
            report_path: HTML 报告文件路径
            subject: 邮件主题
            body: 邮件正文（HTML 格式），如果为 None 则读取报告文件内容
        """
        if not self.enabled:
            logger.info("邮件发送已禁用，跳过发送")
            return

        if not os.path.exists(report_path):
            logger.error(f"报告文件不存在: {report_path}")
            return

        if not subject:
            subject = f"{self.subject_prefix} 自动化测试报告 - {Path(report_path).stem}"

        if not body:
            try:
                with open(report_path, 'r', encoding='utf-8') as f:
                    body = f.read()
            except Exception as e:
                logger.error(f"读取报告文件失败: {e}")
                return

        try:
            # 创建邮件对象
            msg = MIMEMultipart('related')
            msg['From'] = self.sender_email
            msg['To'] = ', '.join(self.receivers)
            msg['Subject'] = subject

            # 添加 HTML 正文
            html_part = MIMEText(body, 'html', 'utf-8')
            msg.attach(html_part)

            # 添加报告文件作为附件
            with open(report_path, 'rb') as f:
                file_part = MIMEBase('application', 'octet-stream')
                file_part.set_payload(f.read())
                encoders.encode_base64(file_part)
                file_part.add_header('Content-Disposition', 'attachment', filename=os.path.basename(report_path))
                msg.attach(file_part)

            # 发送邮件
            if self.use_ssl:
                server = smtplib.SMTP_SSL(self.smtp_server, self.smtp_port)
            else:
                server = smtplib.SMTP(self.smtp_server, self.smtp_port)
                server.starttls()
            
            server.login(self.sender_email, self.sender_password)
            server.sendmail(self.sender_email, self.receivers, msg.as_string())
            server.quit()
            
            logger.info(f"邮件发送成功: {subject}")
            
        except Exception as e:
            logger.error(f"邮件发送失败: {e}")


# 全局邮件发送器实例
email_sender = EmailSender()