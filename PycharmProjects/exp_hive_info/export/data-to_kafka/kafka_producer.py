from confluent_kafka import Producer
import json
import time

# 初始化Kafka生产者
conf = {
    'bootstrap.servers': '192.168.214.25:9092',  # Kafka服务器地址
    'client.id': 'my-producer',
    'linger.ms': 10,  # 延迟一定时间以积累更多消息
    'batch.size': 65536  # 每批次的最大字节数
}
producer = Producer(conf)

# 要发送的数据列表
data_list = []

# 回调函数，在消息发送成功后调用
def delivery_report(err, msg):
    if err is not None:
        print(f'Message delivery failed: {err}')
    else:
        print(f'Message delivered to {msg.topic()} [{msg.partition()}] at offset {msg.offset()}')

# 批量发送数据
for data in data_list:
    producer.produce('user_behavior', json.dumps(data).encode('utf-8'), callback=delivery_report)

# 等待一段时间，以便积累更多的消息
time.sleep(1)

# 确保所有消息都已发送
producer.flush()

# 关闭生产者
# producer.close()
