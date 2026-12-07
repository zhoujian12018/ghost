import requests
import json
import random


class postrequests:

    def __init__(self):
        self.url = 'http://fdtzcxfw-headless.dsj-uat:8080/mpc/fetchFeature/query'
        self.headers = {"Content-Type": "application/json;"}

    def post(self):
        applyId = str(random.randint(1, 100000))
        self.data = {
            "bizIdentity": "{}",
            "context": "",
            "featureKey": "f8f7e49309958e8056b69c9b228904f1408e91ead0312943f8b717929898cf81",
            "featureNames": ["dk_fzfdk_lst_ovd_jj_m_cnt"],
            "instId": "FMBK",
            "requestId": "123",
            "serviceId": "platform_check"
        }

        self.data = json.dumps(self.data)
        try:
            r = requests.post(self.url, self.data, headers=self.headers)
            code = r.json()["header"]["code"]
            if code == "000000":
                print(code, applyId)
                return code, applyId
        except Exception as e:
            print(e)
