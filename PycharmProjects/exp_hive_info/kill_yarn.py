import requests
import json

# 设置 YARN REST API 的 URL 和目标用户名
YARN_URL = "http://PUB-DEV-CDHMASTER-002:8088/ws/v1/cluster/apps"
USERNAME = "etl"

# 获取所有任务
response = requests.get(YARN_URL)
apps = response.json().get('apps', {}).get('app', [])

# 遍历每个任务，杀死属于目标用户的任务
for app in apps:
    if app['user'] == USERNAME:
        app_id = app['id']
        print(f"Killing application: {app_id}")
        kill_url = f"{YARN_URL}/{app_id}"
        kill_response = requests.put(kill_url, json={"state": "KILLED"})
        if kill_response.status_code == 200:
            print(f"Application {app_id} killed successfully")
        else:
            print(f"Failed to kill application {app_id}: {kill_response.text}")
