# from selenium import webdriver
# from selenium.webdriver.common.by import By
# from selenium.webdriver.support.ui import WebDriverWait
# from selenium.webdriver.support import expected_conditions as EC
# from selenium.common.exceptions import TimeoutException
# from automation_framework.utils.logger import logger
# import yaml
# import time
#
# class BasePage:
#     def __init__(self, driver, env='test'):
#         self.driver = driver
#         self.env = env
#         self._load_config()
#         self.wait = WebDriverWait(driver, self.timeout)
#
#     def _load_config(self):
#         with open('config/config.yaml', 'r', encoding='utf-8') as f:
#             config = yaml.safe_load(f)
#         self.base_url = config['environments'][self.env]['base_url']
#         self.timeout = config['common']['timeout']
#
#     def open(self, url):
#         """打开指定URL"""
#         full_url = self.base_url + url
#         self.driver.get(full_url)
#         logger.info(f"打开页面: {full_url}")
#
#     def find_element(self, locator):
#         """查找元素"""
#         try:
#             element = self.wait.until(EC.presence_of_element_located(locator))
#             return element
#         except TimeoutException:
#             logger.error(f"元素查找超时: {locator}")
#             raise
#
#     def click(self, locator):
#         """点击元素"""
#         element = self.find_element(locator)
#         element.click()
#         logger.info(f"点击元素: {locator}")
#
#     def input_text(self, locator, text):
#         """输入文本"""
#         element = self.find_element(locator)
#         element.clear()
#         element.send_keys(text)
#         logger.info(f"在元素 {locator} 输入文本: {text}")
#
#     def get_text(self, locator):
#         """获取元素文本"""
#         element = self.find_element(locator)
#         return element.text
#
#     def take_screenshot(self, name):
#         """截图"""
#         timestamp = time.strftime("%Y%m%d_%H%M%S")
#         filename = f"screenshots/{name}_{timestamp}.png"
#         self.driver.save_screenshot(filename)
#         logger.info(f"截图保存: {filename}")