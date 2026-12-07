import pika

def callback(ch, method, properties, body):
    print(" [x] Received %r" % body)

# 建立与RabbitMQ服务器的连接
parameters = (
    pika.ConnectionParameters(host='10.1.50.155',
                              connection_attempts=5, retry_delay=1))
connection = pika.BlockingConnection(parameters)
channel = connection.channel()

# 确认队列存在
channel.queue_declare(queue='ued_user_journey_tag')

# 告诉RabbitMQ这个特定的回调函数应该接收来自'hello'队列的消息
channel.basic_consume(queue='ued_user_journey_tag',
                      auto_ack=True,
                      on_message_callback=callback)

print(' [*] Waiting for messages. To exit press CTRL+C')
# 开始消费，进入一个永远不会退出的循环
channel.start_consuming()
