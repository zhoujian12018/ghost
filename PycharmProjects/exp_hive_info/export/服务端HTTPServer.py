from http.server import HTTPServer, BaseHTTPRequestHandler
import json
import xml

data = {
    "body": {
        "code": 1,
        "data": {
            "invoiceDetailDto": {
                "invoiceMxList": [
                    {
                        "ggxh": "无",
                        "se": 102.17,
                        "spsl": "1.00000000",
                        "jldw": "项",
                        "spmc": "*金融服务*票据贴现",
                        "spdj": 1702.8302,
                        "je": 1702.83,
                        "slv": 0.06
                    }
                ],
                "fpdm": "050001900104",
                "gfsh": "91320211MA1MG1LY0B",
                "hjse": "102.17",
                "gfmc": "无锡辰淮物资有限公司",
                "gfyhzh": "江苏银行无锡北环路支行 20560188000278223",
                "fpzl": "普通发票",
                "kpr": "",
                "hjje": "1702.83",
                "lzdmhm": "",
                "xfyhzh": "50050104360000000266",
                "jshj_dx": "壹仟捌佰零伍元",
                "kprq": "2020-10-27",
                "gfdzdh": "无锡市新吴区纺城大道 289 号（南方不锈钢市场）19 幢 123 号二楼、三楼0510-88227570",
                "bz": "",
                "xfdzdh": "重庆市渝北区财富东路2号涉外商务区一期B1栋88393999",
                "jshj": "1805.00",
                "xfsh": "91500000MA5U7B0T99",
                "ssyf": "202010",
                "xfmc": "重庆富民银行股份有限公司",
                "zfbz": "false",
                "fphm": "55493277",
                "jym": "52065008040312006746"
            }
        },
        "message": "发票查验一致",
        "createDate": "2022-04-11 10:52:26"
    }
}
host = ('10.1.48.116', 8080)


class Resquest(BaseHTTPRequestHandler):
    def do_POST(self):
        self.send_response(200)
        self.send_header('Content-type', 'application/json')
        self.end_headers()
        self.wfile.write(json.dumps(data).encode())
        print(json.dumps(data))


if __name__ == '__main__':
    server = HTTPServer(host, Resquest)
    print("Starting server, listen at: %s:%s" % host)
    server.serve_forever()
