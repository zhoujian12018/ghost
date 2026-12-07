from datetime import datetime, timedelta
from hdfs import InsecureClient
import os
from export.operate_hdfs.truncate_hbase_table import truncate_hbase_table_via_shell

# 配置参数
HDFS_URL = "http://192.168.214.59:50070"  # HDFS NameNode 地址
HDFS_USER = "hdfs"  # HDFS 用户名
LARGE_DIRS = ["/hbase/data"]  # 指定要遍历的目录列表,多个逗号分隔
SIZE_THRESHOLD = 1 * 1024 * 1024 * 1024  # 1GB 大小阈值（字节）
HDFS_TRASH_DIR = "/user/hdfs/.Trash/"  # hdfs垃圾箱目录
DAYS_THRESHOLD = 7  # 删除超过 7 天的checkpoint文件
CHECKPOINT_DIRS = "/user/realtime/checkpoints"  # checkpoint文件根目录

# 创建 HDFS 客户端
client = InsecureClient(HDFS_URL, user=HDFS_USER)

# 获取当前时间
current_time = datetime.now()

# 计算时间阈值（当前时间减去 7 天）
time_threshold = current_time - timedelta(days=DAYS_THRESHOLD)


# 遍历目录并查找大文件
def find_and_delete_large_files(TARGET_DIRS):
    for target_dir in TARGET_DIRS:
        print(f"Processing directory: {target_dir}")
        traverse_hdfs(target_dir)


# 递归遍历 HDFS 目录
def traverse_hdfs(path):
    try:
        # 列出当前目录内容
        contents = client.list(path, status=True)

        for name, info in contents:
            full_path = os.path.join(path, name).replace('\\', '/')
            if info['type'] == 'DIRECTORY':
                # 如果是目录，递归调用
                traverse_hdfs(full_path)
            elif info['type'] == 'FILE':
                file_size = info['length']
                # 如果是文件，检查修改时间是否超过阈值
                if "/user/realtime/checkpoints" in full_path:
                    modification_time = datetime.fromtimestamp(info['modificationTime'] / 1000)
                    if modification_time < time_threshold:
                        print(f"Deleting old file: {full_path} (Last Modified: {modification_time})")
                        # delete_file(full_path)
                # 如果是文件，检查大小是否超过阈值
                elif file_size > SIZE_THRESHOLD:
                    table_name = str(full_path.split('/')[3]) + '.' + str(full_path.split('/')[4])
                    print("需要清空的hbase表名为：{0}, 表大小为：{1} GB".format(
                        table_name, f"{file_size / (1024 ** 3):.2f} "))
                    # truncate_hbase_table_via_shell(table_name)
                    # delete_file(full_path)
    except Exception as e:
        print(f"Error accessing path {path}: {e}")


# 删除文件
def delete_file(file_path):
    try:
        print(f"Deleting file: {file_path}")
        client.delete(file_path)
    except Exception as e:
        print(f"Failed to delete file {file_path}: {e}")


if __name__ == "__main__":
    # 删除大文件
    find_and_delete_large_files(LARGE_DIRS)
    # 删除7天以前的checkpoint文件
    # traverse_hdfs(CHECKPOINT_DIRS)
    # 删除hdfs垃圾箱
    # delete_file(HDFS_TRASH_DIR)
    print("Process completed.")
