import json
import os
import pandas as  pd

# 读取Excel文件
test_file = os.path.join(os.path.dirname(__file__), "风险sql.xlsx")
file_path = '风险sql.xlsx'  # 替换为你的文件路径
df = pd.read_excel(file_path, engine='openpyxl')
temp_file= '风险sql_temp.xlsx'
df_temp = pd.read_excel(temp_file, engine='openpyxl')
dir_path = os.path.dirname(__file__)
i = 0
for index, value in df['风险类型'].items():
    ruleDescribe_list = []
    data = json.loads(value)
    descs = [item.get("ruleDescribe", "") for item in data if isinstance(item, dict)]
    info = json.dumps(descs, ensure_ascii=False)
    for info in a:
        ruleDescribe = info["ruleDescribe"]
        ruleDescribe_list.append(ruleDescribe)
        print(ruleDescribe_list)
    df_temp.iloc[i, 3] = ','.join(ruleDescribe_list)
    df_temp.to_excel('风险sql.xlsx', index=False)
    i += 1
