import os
import requests
import pymysql
import datetime
from typing import List, Dict
from dataclasses import dataclass


# 配置类
@dataclass
class Config:
    DB_HOST: str = 'localhost'
    DB_PORT: int = 3306
    DB_USER: str = 'root'
    DB_PASSWORD: str = '123456'
    DB_NAME: str = 'mongqi'
    API_URL: str = 'http://10.1.56.197:9999/manage'
    CSRF_TOKEN: str = '21cad60d-1f9f-428d-b978-6c3d918d0d4b'


class DatabaseManager:
    """数据库连接管理器"""

    def __init__(self, config: Config):
        self.config = config
        self.connection = None

    def __enter__(self):
        self.connection = pymysql.connect(
            host=self.config.DB_HOST,
            port=self.config.DB_PORT,
            user=self.config.DB_USER,
            password=self.config.DB_PASSWORD,
            db=self.config.DB_NAME,
            charset='utf8'
        )
        return self.connection.cursor()

    def __exit__(self, exc_type, exc_val, exc_tb):
        if self.connection:
            self.connection.commit()
            self.connection.close()


class APIClient:
    """API 客户端封装"""

    def __init__(self, config: Config):
        self.config = config
        self.session = requests.Session()
        self._authenticate()

    def _authenticate(self):
        """用户认证"""
        login_url = f'{self.config.API_URL}/login.html'
        data = {
            "username": "zhoujianren",
            "password": "Beijing123!",
            "_csrf": self.config.CSRF_TOKEN,
            "captcha": "",
            "targetUrl": "",
            "acoolyTheme": ""
        }
        headers = {"Content-Type": "application/x-www-form-urlencoded; charset=UTF-8"}
        try:
            response = self.session.post(login_url, data=data, headers=headers)
            return response.request.headers["Cookie"]


        except requests.exceptions.RequestException as e:
            raise ConnectionError(f"Authentication failed: {str(e)}")

    def get_testcase_stats(self, user: str, start_date: str, end_date: str , cookie: str) -> List[Dict]:
        """获取测试用例统计"""
        url = f'{self.config.API_URL}/daily/qaTestCaseStatistics/listJson.html'
        params = {
            "search_LIKE_tester": user,
            "search_GTE_releasedate": start_date,
            "search_LTE_releasedate": end_date,
            "search_EQ_master": "",
            "search_LIKE_testVersion": "",
            "search_GTE_createTime": "",
            "search_LTE_createTime": "",
            "page": 1,
            "rows": 20,
            "sort": "id",
            "order": "desc"
        }

        headers = {"Content-Type": "application/x-www-form-urlencoded; charset=UTF-8",
                   "Cookie": "acoolyTheme=acooly; _csrf=21cad60d-1f9f-428d-b978-6c3d918d0d4b; {0}".format(
                       cookie),
                   "X-CSRF-TOKEN": "21cad60d-1f9f-428d-b978-6c3d918d0d4b", "X-Requested-With": "XMLHttpRequest"}
        try:
            response = self.session.post(url, data=params, headers=headers)
            response.raise_for_status()
            return response.json().get('rows', [])
        except requests.exceptions.RequestException as e:
            print(f"API request failed: {str(e)}")
            return []


def process_user_stats(cursor, client: APIClient, user: str, start_date: str, end_date: str, cookie:str):
    """处理单个用户的统计数据"""
    data = client.get_testcase_stats(user, start_date, end_date, cookie)
    if not data:
        return
    testerUser = data[0]["testerUser"]
    # user_name =
    total_create = sum(
        item["createAutoTestcaseCount"] + item["createTestcaseCount"]
        for item in data
    )

    total_run = sum(
        item["runAutoTestcaseCount"] + item["runTestcaseCount"]
        for item in data
    )

    insert_sql = """
    INSERT INTO mongqi.Performance_Static 
    (testuser, createTestcaseCount, runTestcaseCount, star_releasedate, end_releasedate)
    VALUES (%s, %s, %s, %s, %s)
    """
    cursor.execute(insert_sql, (testerUser, total_create, total_run, start_date, end_date))


def main():
    config = Config()
    start_date = "2026-07-01"
    end_date = "2026-07-31"
    users = [
        "zhoujianren", "xulongling", "chenmeng", "leishiyu",
        "wuchunyang", "lushuang", "huxiaoling", "gongying",
        "leijinchen", "chenjing", "guoyannian","caixiaoqing",
        "yangli","zhanghongbo","zenglei"
    ]

    print(f'开始时间：{datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S")}')

    try:
        with DatabaseManager(config) as cursor:
            # 清理旧数据
            cursor.execute("""
                DELETE FROM mongqi.Performance_Static
                WHERE star_releasedate=%s AND end_releasedate=%s
            """, (start_date, end_date))

            # 初始化API客户端
            client = APIClient(config)
            cookie = client._authenticate()
            # 处理每个用户
            for user in users:
                print(f"处理用户 {user} 的统计数据...")
                process_user_stats(cursor, client, user, start_date, end_date,cookie)

    except Exception as e:
        print(f"程序执行出错: {str(e)}")
        raise

    print(f'结束时间：{datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S")}')


if __name__ == "__main__":
    main()