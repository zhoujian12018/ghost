import subprocess


def truncate_hbase_table_via_shell(table_name):
    """
    :param table_name: 要 Truncate 的 HBase 表名
    """
    try:
        # 构造 HBase Shell 命令
        command = f"hbase shell <<< \"truncate '{table_name}'\""

        # 执行命令
        print(f"正在 Truncate 表 '{table_name}'...")
        result = subprocess.run(command, shell=True, capture_output=True, text=True)

        # 输出结果
        if result.returncode == 0:
            print(f"表 '{table_name}' 已成功 Truncate！")
        else:
            print(f"Truncate 失败，错误信息：\n{result.stderr}")

    except Exception as e:
        print(f"发生错误：{e}")


truncate_hbase_table_via_shell('datagateway:shandong_bank_account')
