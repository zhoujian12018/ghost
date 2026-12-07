import requests
import json


class postrequests():
    def post(self):
        self.url ='http://10.1.48.116:8000/thirdpartydatamock/cr/refresh'
        self.data ={}
        self.headers = {"Content-Type":"application/json; charset=utf-8"}
        self.data = json.dumps(self.data)

        try:
            r = requests.post(self.url, self.data, headers=self.headers)
            print(r.text)
        except Exception as e:
            print(e)
