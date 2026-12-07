import json

import pandas as pd
import os, openpyxl
import pymysql
database= 'mongqi'
conn = pymysql.connect(
    host='10.1.48.203',
    port=3306,
    user='root',
    password='Jtv4NE1l',
    db='%s' % database,
    charset='utf8'
)
cur = conn.cursor()
# 读取Excel文件
test_file = os.path.join(os.path.dirname(__file__), "风险sql.xlsx")
file_path = '风险sql.xlsx'  # 替换为你的文件路径
df = pd.read_excel(file_path, engine='openpyxl')
dir_path = os.path.dirname(__file__)
def writeback(sheet, test_id, test_result):
    wb = openpyxl.load_workbook(test_file)
    sheet = wb[sheet]
    sheet.cell(test_id, 4).value = test_result
    wb.save(os.path.join(test_file))

# 读取每一列的值
i=1
for column_name in df.columns:
    ruleDescribe_list = []
    if column_name == '风险类型':
        column_value_logic = df[column_name].values
        for data in column_value_logic:
            a = json.loads(data)
            for info in a:
                ruleDescribe = info["ruleDescribe"]
                ruleDescribe_list.append(ruleDescribe)
            writeback('Sheet1',i,','.join(ruleDescribe_list))
            i +=1