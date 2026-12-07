import happybase

# 目标字符串
S_TABLE_NAME_DEMO = 'jointest'
# S_TABLE_NAME_DEMO = input("请输入Hbase表名：")
# 创建连接
connection = happybase.Connection(host='192.168.214.60', port=9090,
                                  compat='0.98', transport='buffered', protocol='binary')
# 打开传输
connection.open()
# 获取所有表名,返回一个list
l_tables = connection.tables()

bytes_tablename = bytes(S_TABLE_NAME_DEMO, encoding='utf-8')
for table_name in l_tables:
    # 将表名从 bytes 转换为 str
    table_name_str = table_name.decode('utf-8')

    # 检查表名是否包含目标字符串
    if S_TABLE_NAME_DEMO in table_name_str:
        print(table_name_str)
        print(f"Clearing table: {table_name_str}")

        # 禁用表
        connection.disable_table(table_name)

        print(f"Disabled table: {table_name_str}")

        # 删除表
        connection.delete_table(table_name)
        print(f"Deleted table: {table_name_str}")

connection.close()
