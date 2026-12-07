import os
for root, dirs, files in os.walk('C:/Users/zhoujianren/PycharmProjects/exp_hive_info/export'):
    for file_name in files:
        full_file_path = os.path.join(root, file_name)
        print(full_file_path)