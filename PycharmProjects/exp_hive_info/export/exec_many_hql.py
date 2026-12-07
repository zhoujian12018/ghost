import subprocess
from export.testdata import gettestdata

conn = gettestdata()
datasource = conn.test01()

def runall():
    for data in datasource:
        if data['logic'].split('/')[-1] == data['init'].split('/')[-1][:-9] + '.hql':
            hdfs_commands = []
            hdfs_commands.append('hive -hivevar load_dat=2024-08-04 -f ' + '.' + data['init'])
            hdfs_commands.append('hive -hivevar load_dat=2024-08-04 -f ' + '.' + data['logic'])
            print(hdfs_commands)
            # # 遍历命令列表并执行每个命令
            for command in hdfs_commands:
                try:
                    result = subprocess.run(command, shell=True, check=True, stdout=subprocess.PIPE,
                                            stderr=subprocess.PIPE,
                                            text=True)
                    if result.returncode == 0:
                        print("命令成功执行")
                        print("输出:")
                        print(result.stdout)
                        conn.writeback('Sheet1', data['id'], "Pass")
                except subprocess.CalledProcessError as e:
                    lines = e.stderr.split('\n')  # 分割成行
                    for line_number, line in enumerate(lines, 1):
                        # if "不是内部或外部命令" in line:
                        if "FAILED" in line or "Error" in line:
                            print("修改第{0}行执行结果".format(data['id']))
                            conn.writeback('Sheet1', data['id'], f"{line.strip()}")
                    print("命令执行失败")
                    print("错误:")
                    print(e.stderr)
                    break
        else:
            print("xxx")

def runFail():
    for data in datasource:
        if data["result"] != "Pass" and data["result"] is not None:
            if "Unable to alter table" in data["result"]:
                del_command = 'hive -e "drop table if exists ' + data["result"][data["result"].find('dv'):data["result"].find('transaction')] + 'transaction"'
                hdfs_commands = []
                hdfs_commands.append(del_command)
                hdfs_commands.append('hive -hivevar load_dat=2024-08-04 -f ' + '.' + data['init'])
                hdfs_commands.append('hive -hivevar load_dat=2024-08-04 -f ' + '.' + data['logic'])
                print(hdfs_commands)
                # # 遍历命令列表并执行每个命令
                for command in hdfs_commands:
                    try:
                        result = subprocess.run(command, shell=True, check=True, stdout=subprocess.PIPE,
                                                stderr=subprocess.PIPE,
                                                text=True)
                        if result.returncode == 0:
                            print("命令成功执行")
                            print("输出:")
                            print(result.stdout)
                            conn.writeback('Sheet1',data['id'],"Pass")
                    except subprocess.CalledProcessError as e:
                        lines = e.stderr.split('\n')  # 分割成行
                        for line_number, line in enumerate(lines, 1):
                            # if "不是内部或外部命令" in line:
                            if "FAILED" in line or "Error" in line:
                                print("修改第{0}行执行结果".format(data['id']))
                                conn.writeback('Sheet1',data['id'],f"{line.strip()}")
                        print("命令执行失败")
                        print("错误:")
                        print(e.stderr)
                        break
            else:
                if data['logic'].split('/')[-1] == data['init'].split('/')[-1][:-9] + '.hql':
                    hdfs_commands = []
                    hdfs_commands.append('hive -hivevar load_dat=2024-08-04 -f ' + '.' + data['init'])
                    hdfs_commands.append('hive -hivevar load_dat=2024-08-04 -f ' + '.' + data['logic'])
                    print(hdfs_commands)
                    # # 遍历命令列表并执行每个命令
                    for command in hdfs_commands:
                        try:
                            result = subprocess.run(command, shell=True, check=True, stdout=subprocess.PIPE,
                                                    stderr=subprocess.PIPE,
                                                    text=True)
                            if result.returncode == 0:
                                print("命令成功执行")
                                print("输出:")
                                print(result.stdout)
                                conn.writeback('Sheet1', data['id'], "Pass")
                        except subprocess.CalledProcessError as e:
                            lines = e.stderr.split('\n')  # 分割成行
                            for line_number, line in enumerate(lines, 1):
                                # if "不是内部或外部命令" in line:
                                if "FAILED" in line or "Error" in line:
                                    print("修改第{0}行执行结果".format(data['id']))
                                    conn.writeback('Sheet1', data['id'], f"{line.strip()}")
                            print("命令执行失败")
                            print("错误:")
                            print(e.stderr)
                            break
                else:
                    print("xxx")


if __name__=='__main__':

    runFail()

