from hdfs import InsecureClient
import os
"""
python循环遍历hdfs文件系统的hbase目录查找是否包含某个文件 ，若目录下不存在这个文件则删除父目录
"""
# 配置参数
HDFS_URL = "http://192.168.214.59:50070"  # 替换为你的 HDFS NameNode 地址
HBASE_ROOT = "/hbase/.hbase-snapshot"  # HBase 根目录
TARGET_FILE = ".snapshotinfo"  # 要查找的目标文件名
DELETE_DIRS = []  # 记录需要删除的目录

# 创建 HDFS 客户端
client = InsecureClient(HDFS_URL, user="hdfs")  # 替换为你的 HDFS 用户名


# 递归遍历 HDFS 目录
def traverse_hdfs(path):
    global DELETE_DIRS

    try:
        # 列出当前目录内容
        contents = client.list(path, status=True)

        # 初始化标志位：是否找到目标文件
        found_target = False

        for name, info in contents:
            full_path = os.path.join(path, name).replace('\\','/')
            if info['type'] == 'DIRECTORY':
                # 如果是目录，递归调用
                traverse_hdfs(full_path)
            elif info['type'] == 'FILE':
                # 如果是文件，检查是否为目标文件
                if name == TARGET_FILE:
                    found_target = True

        # 如果没有找到目标文件，记录该目录
        if not found_target:
            DELETE_DIRS.append(path)

    except Exception as e:
        print(f"Error accessing path {path}: {e}")


# 删除符合条件的目录
def delete_empty_dirs():
    global DELETE_DIRS

    for dir_path in DELETE_DIRS:
        print(f"Deleting directory: {dir_path}")
        try:
            client.delete(dir_path, recursive=True)
        except Exception as e:
            print(f"Failed to delete directory {dir_path}: {e}")


# 主流程
if __name__ == "__main__":
    print("Starting traversal of HDFS directory:", HBASE_ROOT)
    traverse_hdfs(HBASE_ROOT)

    print("Directories to delete:")
    for dir_path in DELETE_DIRS:
        print(dir_path)

    # if DELETE_DIRS:
    #     print("Deleting empty directories...")
    #     delete_empty_dirs()
    # else:
    #     print("No directories to delete.")

    print("Process completed.")
