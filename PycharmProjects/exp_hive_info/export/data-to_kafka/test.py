import datetime

from confluent_kafka import Producer
import json
import time
import random
from dataclasses import dataclass
from typing import Dict, List, Callable
import itertools


@dataclass
class TopicConfig:
    name: str
    data_template: Callable
    batch_size: int = 10000
    total_batches: int = 100
    qps_limit: int = 5000


class MultiTopicProducer:
    def __init__(self, topics_config: Dict[str, TopicConfig]):
        self.producer = Producer({
            'bootstrap.servers': '192.168.214.25:9092',
            'queue.buffering.max.messages': 1000000,
            'batch.num.messages': 5000,
            'linger.ms': 50,
            'compression.type': 'lz4',
            'retries': 5,
            'acks': 'all'
        })
        self.topics_config = topics_config
        self.counter = itertools.count()

    def delivery_report(self, err, msg):
        if err:
            print(f'Delivery failed for topic {msg.topic()}: {err}')

    def generate_data_batch(self, topic_cfg: TopicConfig, batch_num: int):
        """生成指定批次的数据"""
        base_seq = next(self.counter) * topic_cfg.batch_size
        return (
            topic_cfg.data_template(rec, batch_num)
            for rec in range(base_seq, base_seq + topic_cfg.batch_size)
        )

    def produce_for_topic(self, topic_cfg: TopicConfig):
        """单个Topic的生产逻辑"""
        start_time = time.time()
        records_produced = 0

        for batch_num in range(topic_cfg.total_batches):
            batch_data = self.generate_data_batch(topic_cfg, batch_num)

            for record in batch_data:
                self.producer.produce(
                    topic_cfg.name,
                    json.dumps(record).encode('utf-8'),
                    callback=self.delivery_report
                )
                records_produced += 1

                # QPS控制
                if records_produced % topic_cfg.qps_limit == 0:
                    elapsed = time.time() - start_time
                    sleep_time = max(1.0 - elapsed, 0)
                    time.sleep(sleep_time)
                    start_time = time.time()
                    records_produced = 0

            self.producer.poll(0)
            print(f"Topic {topic_cfg.name} 批次 {batch_num + 1}/{topic_cfg.total_batches} 已提交")

        self.producer.flush()

def get_timestamp(with_millis=False):
    """高效时间生成"""
    now = datetime.datetime.now()
    if with_millis:
        return now.strftime(f'%Y-%m-%d %H:%M:%S.{now.microsecond // 1000:03d}')
    return now.strftime('%Y-%m-%d %H:%M:%S')

def cust_reg_template(rec: int, batch_num: int) -> Dict:
    """客户注册信息数据模板"""
    now = time.strftime('%Y-%m-%d %H:%M:%S')
    return {
        "cust_no": str(3008013000903193 + rec),
                "cust_type": 100,
                "cust_status": "normal",
                "register_info_id": 20036 + rec,
                "customer_id": 1000127 + rec,
                "regist_mobile": str(13900016027 + rec),
                "create_date": "2026-01-16 17:36:25",
                "op_date": get_timestamp(with_millis=True),
                "busi_modify_date": get_timestamp()
    }


def order_info_template(rec: int, batch_num: int) -> Dict:
    """订单信息数据模板"""
    return {
        "order_id": f"ORD{rec:012d}",
        "amount": round(random.uniform(100, 9999), 2),
        "product_id": random.choice(['A001', 'B202', 'C305'])
    }


if __name__ == "__main__":
    # Topic配置
    topics_config = {
        "cust_reg": TopicConfig(
            name="paimon_dwd.kafka_dwd_cust_reg_info.pipe.debug",
            data_template=cust_reg_template,
            batch_size=20000,
            total_batches=150
        ),
        # "order_info": TopicConfig(
        #     name="paimon_ods.order_stream.pipe.debug",
        #     data_template=order_info_template,
        #     batch_size=15000,
        #     total_batches=80,
        #     qps_limit=8000
        # )
    }

    producer = MultiTopicProducer(topics_config)

    # 并行生产（实际部署时可使用多线程）
    for topic_cfg in topics_config.values():
        print(f"开始生产Topic: {topic_cfg.name}")
        producer.produce_for_topic(topic_cfg)