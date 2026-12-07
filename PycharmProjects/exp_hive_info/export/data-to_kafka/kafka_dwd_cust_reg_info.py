# -*- coding: UTF-8 -*-
import datetime

from confluent_kafka import Producer
import json
import time

import random


def generate_random_ip():
    return ".".join(str(random.randint(0, 255)) for _ in range(4))


def getcust_no(num):
    a = 3008013000903193 + num
    return str(a)

def getregisterInfoId(num):
    a = 20036 + num
    return a

def getcustomerId(num):
    a = 1000127 + num
    return a

def getregistMobile(num):
    a = 13900016027 + num
    return str(a)


# def getnum():
#     a = 9100000001 + random.randint(0, 500)
#     return str(a)
def getExecuteTime():
    time_now = datetime.datetime.now()
    time_info = time_now.strftime('%Y-%m-%d %H:%M:%S')
    return time_info

def getopdate():
    time_now = datetime.datetime.now()
    time_info = time_now.strftime('%Y-%m-%d %H:%M:%S') + f".{time_now.microsecond // 1000:03d}"
    return time_info


def safe_json_loads(json_str):
    """
    安全加载 JSON 字符串，处理 null 值
    """
    if json_str is None or json_str == '':
        return None

    try:
        # 如果整个字符串就是 "null"，返回 None
        if json_str.strip().lower() == 'null':
            return None

        return json.loads(json_str)
    except json.JSONDecodeError as e:
        print(f"JSON 解析失败: {e}")
        return None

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

Topic_list = ["paimon_dwd.kafka_dwd_cust_reg_info.pipe.debug"]

rec = 0
j = 0
while j < 3000:
    print("start to constract data rescnum {0}".format(j))
    start = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
    print(start)
    # 要发送的数据列表
    if j > 0:
        time.sleep(3)
    data_list_kafka_dwd_cust_reg_info = []


    # 要发送的数据构造
    i = 0
    while i < 10000:
        date = int(time.time())
        kafka_dwd_cust_reg_info ='{"after":{"messageTime":"2026-06-03 15:20:04","op":"c","custNo":null,"unionId":{0},"mobile":{1},"hashCrcHex":{2},"binNumPos":"17804711450000000006196000338126309","procTime":"2026-06-03 15:19:06.478","createAt":"2026-06-03 15:20:10","cropUserName":"安红","beExtProMobile":null,"followUserStatus":"1","sourceTableName":"wx_crop_customer_follow_user","uniqueTimestamp":6841862230943672,"mobiles":{3},"pkUnions":"fc17d85c451f4852ba99b80e9e2acb76_AnHong_8888888889","customerId":"8888888889","eventTime":1780471204000,"cropUserId":"AnHong","eventTimeStamp":"2026-06-03 15:20:04.000"},"before":null,"op":"c","source":{"db":"dwd","schema":null,"table":"dx_crop_wechat_mobile","ts_ms":1780471204000},"ts_ms":1780471146478}'.format()
        data_list_kafka_dwd_cust_reg_info.append(kafka_dwd_cust_reg_info)
        i += 1
        rec += 1
    # 批量发送数据
    for topic in Topic_list:
        if topic == 'paimon_dwd.kafka_dwd_cust_reg_info.pipe.debug':
            for data in data_list_kafka_dwd_cust_reg_info:
                try:
                    producer.produce('paimon_dwd.kafka_dwd_cust_reg_info.pipe.debug', json.dumps(data).encode('utf-8'), callback=delivery_report)
                except BufferError:
                    print(f'Queue is full ({len(producer)} messages awaiting delivery): trying again after sleep')
                    producer.poll(1)  # 处理回调并等待一段时间
                    producer.produce('app_user_behavior', json.dumps(data).encode('utf-8'), callback=delivery_report)
        else:
            print("topic名称错误！！！")
    j += 1

# 确保所有消息都已发送
producer.flush()
#
# # 关闭生产者
# # producer.close()
