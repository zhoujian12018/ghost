import requests
import json
import random


class postrequests:

    def __init__(self):
        self.url = 'https://fsuat.fbank.com/realtimescheduler/task/startTask'
        self.headers = {"Content-Type": "application/json;","fm_sso_sessionid": "1771c99c016d4af7bcd7f1c9c24d8716"}

    def post(self):
        applyId = str(random.randint(1, 100000))
        self.data = {"id": 4.astype('int32')}

        self.data = json.dumps(self.data)
        try:
            r = requests.get(self.url, self.data, headers=self.headers)
            code = r.json()
            print(r.text)
        except Exception as e:
            print(e)


A = postrequests()
A.post()
