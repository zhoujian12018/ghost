# -*- coding: UTF-8 -*-
from datetime import datetime

from confluent_kafka import Producer
import json
import time

import random


def generate_random_ip():
    return ".".join(str(random.randint(0, 255)) for _ in range(4))


def getnum(num):
    a = 1000000001 + num
    return str(a)

# def getnum():
#     a = 9100000001 + random.randint(0, 500)
#     return str(a)


# 回调函数，在消息发送成功后调用
def delivery_report(err, msg):
    if err is not None:
        print(f'Message delivery failed: {err}')
    else:
        print(f'Message delivered to {msg.topic()} [{msg.partition()}] at offset {msg.offset()}')


# 初始化Kafka生产者
conf = {
    'bootstrap.servers': '192.168.214.25:9092',  # Kafka服务器地址
    'queue.buffering.max.messages': 1000000,  # 增加队列大小
    'batch.num.messages': 1000,               # 每个批次最多1000条消息
    'linger.ms': 10,                          # 等待10毫秒后再发送
    'retries': 5,                             # 重试次数为5次
    'retry.backoff.ms': 100,                  # 重试间隔时间为100毫秒
    'queue.buffering.backpressure.threshold': 1,  # 当队列满时开始应用背压
}
producer = Producer(**conf)

Topic_list = ["user_behavior_performance", "user_behavior_front_log", "app_user_behavior", "user_behavior"]
source_id = ["2088001000002203","2088001000002204", "2088001000002205", "2088001000002206"]

rec = 0
j = 0
while j < 50:
    # 要发送的数据列表
    if j > 0:
        time.sleep(60)
    data_list_user_behavior_performance = []
    user_behavior_front_log = []
    app_user_behavior = []
    user_behavior = []

    # 要发送的数据构造
    i = 0
    while i < 10000:
        date = int(time.time())
        wx_mobile_res_topic = {"after":{"messageTime":"1","op":"c","custNo":"1","unionId":"2000008","mobile":"15911000006","hashCrcHex":"f9e923325aae5d3","binNumPos":"17829761220000000006480001020663062","procTime":"2026-07-02 15:08:43.818","createAt":"2026-07-02 15:09:35","cropUserName":"安红","beExtProMobile":null,"followUserStatus":"1","sourceTableName":"wx_crop_customer_follow_user","uniqueTimestamp":1222111261035187,"mobiles":"15911000006","pkUnions":"fc17d85c451f4852ba99b80e9e2acb76_AnHong_2000008","customerId":"2000008","eventTime":1782976188000,"cropUserId":"AnHong","eventTimeStamp":"2026-07-02 15:09:48.000"},"before":null,"op":"c","source":{"db":"dwd","schema":null,"table":"dx_crop_wechat_mobile","ts_ms":1782976188000},"ts_ms":1782976123822}

        app_user_behavior_data = {"loadTime": "", "id": "", "sessionId": "ed6219c69f804508b5219fd1611386ea",
                                  "sessionLoginId": "28c51784d3c048d5904f1fe754711008",
                                  "sessionLoginTime": "1741658406449",
                                  "idCardMd5": "F90A8C58E4B2A5C7F5FEB5A3AFD201A8",
                                  "mobileMd5": "77188A093FFE5E0A7FC3E87F7A38F84F",
                                  "custMd5": "C055B8877C0D8311D70418E3B61C7ED5", "acctStatus": "4", "reviewStatus": "2",
                                  "reportDeviceNativeId": "a177944fcd7341bc8d39f1989f45c35c", "reportDeviceXdId": "",
                                  "appId": "100000", "appName": "富民银行", "appVersion": "6.2.2", "productId": "",
                                  "productName": "", "productVersion": "V20250211.1259", "extra": "",
                                  "reportDeviceXd": "",
                                  "deviceXd": "",
                                  "reportDeviceNative": "{\"screen_h\":787.2,\"unique_id\":\"8a4676ec3d0e1c1e\",\"device_model\":\"kalama\",\"os\":\"Android\",\"build_v\":\"2025010201\",\"ip\":\"192.168.176.87\",\"platform\":\"bendi\",\"manufacturer\":\"meizu\",\"os_v\":\"14\",\"emulator\":false,\"device_name\":\"unknown\",\"carrier\":\"\",\"screen_w\":384,\"ins_t_first\":1741657806574,\"codename\":\"REL\",\"package_name_ins\":\"com.android.packageinstaller\",\"update_t_last\":1741657806574,\"brand\":\"meizu\"}",
                                  "reportRequestId": "a33d54aa8d72fd2f7da074b2ae858952",
                                  "timestampClient": "1741659343211",
                                  "timestampServer": "",
                                  "data": "[{\"page_url\":\"TransOutNewScreen\",\"c_title\":\"https://blackholeuatl.cqfmbank.com/pm2/mobile/nova/account/gateway/account.person-certification.query-cert-info\",\"page_title\":\"转出\",\"c_type\":\"api-perm\",\"e_timestamp\":1741659316818,\"action\":\"1\",\"value\":0.44,\"e_type\":\"2\"},{\"page_url\":\"TransOutNewScreen\",\"c_title\":\"https://blackholeuatl.cqfmbank.com/pm2/mobile/nova/account/gateway/account.card-common.query-card-bin\",\"page_title\":\"转出\",\"c_type\":\"api-perm\",\"e_timestamp\":1741659317002,\"action\":\"1\",\"value\":0.18,\"e_type\":\"2\"},{\"page_url\":\"TransOutNewScreen\",\"c_title\":\"https://blackholeuatl.cqfmbank.com/pm2/mobile/nova/account/api/v2/trade/pre-route\",\"page_title\":\"转出\",\"c_type\":\"api-perm\",\"e_timestamp\":1741659322143,\"action\":\"1\",\"value\":0.921,\"e_type\":\"2\"},{\"page_url\":\"TransOutNewScreen\",\"c_title\":\"https://blackholeuatl.cqfmbank.com/pm2/mobile/nova/account/api/v2/trade/verify-password\",\"page_title\":\"转出\",\"c_type\":\"api-perm\",\"e_timestamp\":1741659327060,\"action\":\"1\",\"value\":2.234,\"e_type\":\"2\"},{\"page_url\":\"TransOutNewScreen\",\"c_title\":\"account/signPhoneQuery\",\"page_title\":\"转出\",\"c_type\":\"api-perm\",\"e_timestamp\":1741659327211,\"action\":\"1\",\"value\":0.15,\"e_type\":\"2\"},{\"page_url\":\"TransOutNewScreen\",\"c_title\":\"https://blackholeuatl.cqfmbank.com/pm2/mobile/nova/account/api/v2/trade/single-transfer\",\"page_title\":\"转出\",\"c_type\":\"api-perm\",\"e_timestamp\":1741659329020,\"action\":\"1\",\"value\":1.807,\"e_type\":\"2\"},{\"page_url\":\"TransferResultNewScreen_OUT\",\"pop\":\"\",\"page_title\":\"\",\"e_timestamp\":1741659329488,\"action\":\"1\",\"e_type\":\"1\"},{\"page_url\":\"TransferResultNewScreen_OUT\",\"c_title\":\"https://blackholeuatl.cqfmbank.com/pm2/mobile/nova/account/api/v2/trade/pre-route\",\"page_title\":\"\",\"c_type\":\"api-perm\",\"e_timestamp\":1741659329710,\"action\":\"1\",\"value\":0.331,\"e_type\":\"2\"},{\"page_url\":\"TransferResultNewScreen_OUT\",\"c_title\":\"card/cards\",\"page_title\":\"\",\"c_type\":\"api-perm\",\"e_timestamp\":1741659329749,\"action\":\"1\",\"value\":0.416,\"e_type\":\"2\"},{\"page_url\":\"TransferResultNewScreen_OUT\",\"c_title\":\"user/myInfo\",\"page_title\":\"\",\"c_type\":\"api-perm\",\"e_timestamp\":1741659330035,\"action\":\"1\",\"value\":0.701,\"e_type\":\"2\"},{\"page_url\":\"TransferResultNewScreen_OUT\",\"c_title\":\"account/queryOverAllBalance\",\"page_title\":\"\",\"c_type\":\"api-perm\",\"e_timestamp\":1741659330251,\"action\":\"1\",\"value\":0.918,\"e_type\":\"2\"},{\"page_url\":\"TransferResultNewScreen_OUT\",\"c_title\":\"account/getAccountBalanceView\",\"page_title\":\"\",\"c_type\":\"api-perm\",\"e_timestamp\":1741659331058,\"action\":\"1\",\"value\":0.809,\"e_type\":\"2\"},{\"page_url\":\"TransferResultNewScreen_OUT\",\"c_title\":\"完成\",\"page_title\":\"\",\"c_type\":\"button\",\"e_timestamp\":1741659343176,\"action\":\"1\",\"e_type\":\"2\"}]"}

        user_behavior_data = {
            "deviceJson": {"osVersion": "", "trueIp": "", "ipLng": "", "ipCity": "", "deviceId": "",
                           "uaBrowserVersion": "",
                           "mac": "", "ipRegion": "", "ipLat": "", "os": "", "ipCountry": "", "uaBrowserFamily": "",
                           "networkType": "", "custNo": ""}, "uploadTime": "1741688435000", "upLoadDataJson": [
                {"loadTime": "", "id": "", "device_id": "", "f_id": "", "user_agent": "", "pid": "19000",
                 "f_session": "",
                 "platform": "", "user_id": "531b1d90-e287-436d-b921-c74d83ec041b", "user_id_ext": "3000013014598094",
                 "source_id": "2088001000002203", "product_id": "", "product_name": "车金融", "product_version": "",
                 "session_id": "f9a02c81-ac52-48eb-8c5a-4336dbf338af", "device_model": "", "manuafacture": "",
                 "browser_version": "", "browser_name": "", "os_version": "", "os": "", "carrier": "", "wifi": "",
                 "ip": "",
                 "mac": "", "sceen_w": "", "sceen_h": "", "lo": "", "la": "", "country": "", "city": "", "region": "",
                 "timestamp": "",
                 "info": [{"id": "", "type": "2", "page_id": "", "pn": "sxbl_信息补充", "control_type": "1",
                           "current_url": "/czd/sx2/creditRfe", "source_url": "", "title": "信息补充",
                           "c_title": "下一步", "name": "page", "value": "", "stickup": "",
                           "timestamp": "1741688435000", "extra": "", "timestamp_s": "",
                           "timestamp_cinit": "", "pop": "2"}], "keyForKeyBy": "", "deviceSn": "",
                 "deviceX": "", "reqX": "", "ip_x": "30.2.131.74", "mc": "", "sc": "cjr", "s": "", "session_id_one": "",
                 "cust_no": "", "order_sn": "", "sys_v": ""}], "fSession": "",
            "fId": "51c52bad-b717-4f1e-99a5-67d6260213e4",
            "userAgent": "Mozilla/5.0 (Windows NT 6.1; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/108.0.0.0 Safari/537.36",
            "ngIp": "30.2.131.74", "acceptTime": "1741688435000", "deviceX": "7021bc0777e9f04881735464edf7e0cd",
            "reqX": "6ee16e77d3954da7a0be2ac6cafbd0fa"}
        user_behavior_data["upLoadDataJson"][0]["user_id"] = getnum(rec)
        user_behavior_data["upLoadDataJson"][0]["source_id"] = random.choices(source_id)[0]
        user_behavior_data["upLoadDataJson"][0]["info"][0]["timestamp"] = str(date) + '000'
        user_behavior_data["ngIp"] = generate_random_ip()
        app_user_behavior.append(app_user_behavior_data)
        i += 1
        rec += 1
    # 批量发送数据
    for topic in Topic_list:
        if topic == 'app_user_behavior':
            for data in app_user_behavior:
                try:
                    producer.produce('app_user_behavior', json.dumps(data).encode('utf-8'), callback=delivery_report)
                except BufferError:
                    print(f'Queue is full ({len(producer)} messages awaiting delivery): trying again after sleep')
                    producer.poll(1)  # 处理回调并等待一段时间
                    producer.produce('app_user_behavior', json.dumps(data).encode('utf-8'), callback=delivery_report)
        elif topic == 'user_behavior':
            for data in user_behavior:
                try:
                    producer.produce('user_behavior', json.dumps(data).encode('utf-8'), callback=delivery_report)
                except BufferError:
                    print(f'Queue is full ({len(producer)} messages awaiting delivery): trying again after sleep')
                    producer.poll(1)  # 处理回调并等待一段时间
                    producer.produce('user_behavior', json.dumps(data).encode('utf-8'), callback=delivery_report)
        else:
            print("topic名称错误！！！")
    j += 1

# 确保所有消息都已发送
producer.flush()
#
# # 关闭生产者
# # producer.close()
