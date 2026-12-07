import happybase


# S_TABLE_NAME_DEMO = input("请输入Hbase表名：")
# 创建连接
connection = happybase.Connection(host='192.168.214.60', port=9090,
                                  compat='0.98', transport='buffered', protocol='binary')
# 打开传输
connection.open()
with open('hbase.txt',mode='r+',encoding='utf-8') as f:
    hbase_table = f.readlines()
    for table in hbase_table:
        print(table.strip('\n'))
        print(f"Clearing table: {table}")

        # 禁用表
        connection.disable_table(table.strip('\n'))
        print(f"Disabled table: {table}")

        # 删除表
        connection.delete_table(table.strip('\n'))
        print(f"Deleted table: {table}")

connection.close()