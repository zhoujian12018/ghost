import happybase

# 创建连接
connection = happybase.Connection(host='192.168.214.27', port=9090,
                                  compat='0.98', transport='buffered', protocol='binary')
# 打开传输
connection.open()
def getinit_key(S_TABLE_NAME_DEMO,row_key):
    flag = 0
    # 获取表实例，返回一个happybase.table.Table对象(返回表名)
    table = happybase.Table(S_TABLE_NAME_DEMO, connection)
    row = table.row(row_key)
    # connection.close()
    if row.__len__() < 1:
        flag = -1
    return flag

def geterror_key(S_TABLE_NAME_DEMO,row_key):
    flag = 0
    # 获取表实例，返回一个happybase.table.Table对象(返回表名)
    table = happybase.Table(S_TABLE_NAME_DEMO, connection)
    row = table.row(row_key)
    # connection.close()
    if row.__len__() > 0:
        flag = -1
    return flag

