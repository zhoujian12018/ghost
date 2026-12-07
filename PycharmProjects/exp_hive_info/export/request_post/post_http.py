import datetime

import requests
import random
import time
import pymysql
import string
import datetime

# 连接数据库
conn = pymysql.connect(
    host='10.1.48.203',
    port=3306,
    user='root',
    password='Jtv4NE1l',
    db='mongqi',
    charset='utf8'
)
# 游标对象：用于执行查询和获取结果
cur = conn.cursor()


class postrequests:

    def __init__(self):
        self.url = 'https://fsuat.fbank.com/data-mart-api/dataquery/data/query'

        self.headers = {"Content-Type": "application/x-www-form-urlencoded; charset=UTF-8"}

    def post(self):
        self.data = {
	"body": {
		"filters": [
			{
				"columnName": "intention_status",
				"columnType": "int",
				"filterType": "eq",
				"values": [
					1
				]
			},
			{
				"columnName": "sale_org_id",
				"columnType": "String",
				"filterType": "eq",
				"values": [
					"4",
					"5",
					"6",
					"7",
					"8",
					"9",
					"10",
					"11",
					"13",
					"12",
					"15",
					"16",
					"2",
					"14",
					"3",
					"17",
					"18",
					"20",
					"1"
				]
			},
			{
				"columnName": "product_no",
				"columnType": "String",
				"filterType": "eq",
				"values": [
					"CJRanjie"
				]
			},
			{
				"columnName": "scene_no",
				"columnType": "String",
				"filterType": "eq",
				"values": [
					"ZC01"
				]
			}
		],
		"page": 1,
		"pageSize": 30
	},
	"header": {
		"channelNo": "cust_wecom_follow_users",
		"dataBaseCode": "fmrealtimedb",
		"seqNo": "e847b5ad-44f9-e734-8598-7182e6db1405",
		"tableCode": "tmk_job_car_loan_rel_intent_pool"
	}
}

        # self.data = json.dumps(self.data)

        try:
            r = requests.post(self.url, data=self.data, headers=self.headers)
            print(r.text)
        except Exception as e:
            print(e)


A = postrequests()
A.post()
