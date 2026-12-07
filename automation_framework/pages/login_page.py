# from selenium.webdriver import By
# from .base_page import BasePage
# from automation_framework.utils.logger import logger
#
# class LoginPage(BasePage):
#     # 页面元素定位器
#     USERNAME_INPUT = (By.ID, "username")
#     PASSWORD_INPUT = (By.ID, "password")
#     LOGIN_BUTTON = (By.ID, "login-btn")
#     ERROR_MESSAGE = (By.CLASS_NAME, "error-message")
#     SUCCESS_MESSAGE = (By.CLASS_NAME, "success-message")
#
#     def __init__(self, driver, env='test'):
#         super().__init__(driver, env)
#         self.open("/login")
#
#     def login(self, username, password):
#         """登录操作"""
#         logger.info(f"执行登录操作，用户名: {username}")
#         self.input_text(self.USERNAME_INPUT, username)
#         self.input_text(self.PASSWORD_INPUT, password)
#         self.click(self.LOGIN_BUTTON)
#
#     def get_error_message(self):
#         """获取错误消息"""
#         try:
#             return self.get_text(self.ERROR_MESSAGE)
#         except:
#             return ""
#
#     def get_success_message(self):
#         """获取成功消息"""
#         try:
#             return self.get_text(self.SUCCESS_MESSAGE)
#         except:
#             return ""
#
#     def is_login_successful(self):
#         """判断是否登录成功"""
#         return "dashboard" in self.driver.current_url