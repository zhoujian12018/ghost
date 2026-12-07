import json
import os

import openpyxl
import pandas as  pd
# 读取Excel文件
test_file = os.path.join(os.path.dirname(__file__), "风险sql.xlsx")
file_path = '风险sql.xlsx'  # 替换为你的文件路径
df = pd.read_excel(file_path, engine='openpyxl')
dir_path = os.path.dirname(__file__)
# df = pd.read_excel('风险sql.xlsx')
def writeback(sheet, test_id, test_result):
    wb = openpyxl.load_workbook(test_file)
    sheet = wb[sheet]
    sheet.cell(test_id, 4).value = test_result
    wb.save(os.path.join(test_file))
i=2
for index, value in df['风险类型'].items():
    ruleDescribe_list = []
    a = json.loads(value)
    for info in a:
        ruleDescribe = info["ruleDescribe"]
        ruleDescribe_list.append(ruleDescribe)
        print(ruleDescribe_list)
    writeback('Sheet1', i, ','.join(ruleDescribe_list))
    i += 1