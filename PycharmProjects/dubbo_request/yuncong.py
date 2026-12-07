import requests
import json
import time


class postrequests():
    def post(self):
        self.url = 'http://10.1.48.212:18081/data-gateway/getData'
        self.data = {
            "body": {
                "fastdfsUrlA": "M00/D9/62/CgEwqmJ40g-AXVdNAAC4-emI-gY058.jpg",
                "fastdfsUrlB": "M00/D9/62/CgEwqmJ40juASI6XAAHNZiwnqnI438.jpg"
            },
            "header": {
                "channelNo": "self_test",
                "forceCache": 'false',
                "forceRefresh": 'false',
                "group": "cloudwalk",
                "interfaceId": "FaceCompare",
                "merchantNo": "self_test",
                "onlyCache": 'false',
                "primaryKey": "9BBC870B0BDA4D858B875B8BAB954629",
                "productno": "self_test",
                "refresh": 'true',
                "sceneNo": "self_test",
                "seqNo": "B7EA7970C3B24728809B8A0E2A735395",
                "sign": "6b9c6ea4b461e0902193e284ae39f232",
                "trial": 'false'
            }
        }
        self.headers = {"Content-Type": "application/json; charset=utf-8"}
        self.data = json.dumps(self.data)

        try:
            r = requests.post(self.url, self.data, headers=self.headers)
            print(r.text)
        except Exception as e:
            print(e)


if __name__ == "__main__":
    while True:
        A = postrequests()
        A.post()
        time.sleep(0.3)