import pika

# 建立与RabbitMQ服务器的连接
parameters = (
    pika.ConnectionParameters(host='10.1.50.157',
                              connection_attempts=5, retry_delay=1))
connection = pika.BlockingConnection(parameters)
channel = connection.channel()

# 声明一个名为'hello'的队列
channel.queue_declare(queue='ued_user_journey_tag')

# 发送消息到'hello'队列
channel.basic_publish(exchange='',
                      routing_key='ued_user_journey_tag',
                      body='Hello World!')
print(" [x] Sent 'Hello World!'")

# 关闭连接
connection.close()
