import os
import re

rh_file_path = "./hql"
for root, dirs, files in os.walk(rh_file_path):
    for file_name in files:
        file_path = os.path.join(root, file_name)
        if os.path.isfile(file_path):
            with open(file_path, 'r', encoding='utf-8') as f:
                content = f.read()
            content = re.sub("(.*)SELECT default.workflow_log_insert_to_mysql(.*)", "", content)
            content = re.sub("(.*)pdm.table_log_info LIMIT 1;(.*)", "", content)
            content = re.sub("(.*)日志记录(.*)", "", content)
            with open(file_path, "w", encoding='utf-8') as f:
                f.write(content)
print("success")