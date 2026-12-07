import json

import requests

url = "https://fsuat.fbank.com/realtimescheduler/task/startTask"
# url = "https://fsuat.fbank.com/realtimescheduler/task/stopTask"


params = {
    "id": 24
}
headers = {
    "Accept": "application/json;","fm_sso_sessionid": "9bc7f507882a46129b8d47d360dc254e"
}

try:
    response = requests.get(url, params=params, headers=headers, timeout=10)
    response.raise_for_status()  # 检查 HTTP 错误（如 404、500）

    data = response.json()
    print(response.text)
except requests.exceptions.HTTPError as e:
    print(f"HTTP 错误: {e}")
except requests.exceptions.RequestException as e:
    print(f"请求失败: {e}")
