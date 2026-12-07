import json
from collections import Counter
import random

data_list = []
with open('log.txt',mode='r+',encoding='utf-8') as f:
    for line in f:
        # 处理每一行数据
        print(line)
        data = json.loads(line)
        data_list.append(data["upLoadDataJson"][0]["user_id"])

# 使用 Counter 计算每个元素的出现次数
counter = Counter(data_list)

# 打印重复的元素及其出现次数
repeated_elements = {item: count for item, count in counter.items() if count > 1}

print("重复的元素及其出现次数:")
for item, count in repeated_elements.items():
    print(f"元素 {item} 出现了 {count} 次")
