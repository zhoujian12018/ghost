import requests
import json


class postrequests():
    def post(self):
        self.url ='http://192.168.30.43:9999/exezip'
        self.data ={'no':'bigdata_wyl_edw_cust_corp_info_20211207_build3','date':'20211208'}
        self.headers = {"Content-Type":"application/json; charset=utf-8"}
        self.data = json.dumps(self.data)

        try:
            r = requests.post(self.url, self.data, headers=self.headers)
            print(r.text)
        except Exception as e:
            print(e)

if __name__ == "__main__":
    A = postrequests()
    A.post()

