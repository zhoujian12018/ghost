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
test_file = os.path.join(os.path.dirname(__file__), "import.xlsx")
file_path = 'import.xlsx'  # 替换为你的文件路径
df = pd.read_excel(file_path, engine='openpyxl')
dir_path = os.path.dirname(__file__)
run_id = 'DailyMan2024-11-04'
def writeback(sheet, test_id, test_result):
    wb = openpyxl.load_workbook(test_file)
    sheet = wb[sheet]
    sheet.cell(test_id, 10).value = test_result
    wb.save(os.path.join(test_file))

# 读取每一列的值
for column_name in df.columns:
    if column_name == '变更内容':
        column_value_logic = df[column_name].values
error_list = []
i = 1
for logic in column_value_logic:
    sql = "select status from batchscheduler.dispatch_task_record where script_path='%s' and run_id='%s'"%(logic,run_id)
    cur.execute(sql)
    result = cur.fetchone()
    writeback('Sheet1',i,result[0])
#     for init in column_value_init:
#         if logic.split('/')[-1] == init.split('/')[-1][:-9] + '.hql':
#             # init_path = os.path.join(dir_path, init)
#             # logic_path = os.path.join(dir_path, logic)
#             # 定义一个命令的列表
#
#             hdfs_commands = []
#             hdfs_commands.append('hive -hivevar load_dat=2024-08-04 -f ' + '.' + init)
#             hdfs_commands.append('hive -hivevar load_dat=2024-08-04 -f ' + '.' + logic)
#             print(hdfs_commands)
#             # # 遍历命令列表并执行每个命令
#             for command in hdfs_commands:
#                 try:
#                     result = subprocess.run(command, shell=True, check=True, stdout=subprocess.PIPE,
#                                             stderr=subprocess.PIPE,
#                                             text=True)
#                     if result.returncode == 0:
#                         print("命令成功执行")
#                         print("输出:")
#                         print(result.stdout)
#                 except subprocess.CalledProcessError as e:
#                     lines = e.stderr.split('\n')  # 分割成行
#                     for line_number, line in enumerate(lines, 1):
#                         if "FAILED: Execution Error" in line:
#                             error_list.append(logic + ':' + init + f"{line.strip()}")
#                     print("命令执行失败")
#                     print("错误:")
#                     print(e.stderr) # # 使用subprocess.run来执行命令
#                 # result = subprocess.run(command, shell=True, check=True, stdout=subprocess.PIPE, stderr=subprocess.PIPE,
#                 #                         text=True)
#                 # # 打印命令执行结果
#                 # print(result.stdout)
#
#             break
#         else:
#             print("xxx")
# print('错误hql信息列表：{0}'.format(error_list))
#         # # else:
#         #     print('逻辑脚本和初始化脚本不匹配：{0}:{1}'.format(logic, init))
