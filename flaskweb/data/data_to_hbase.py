import datetime
import random

import happybase, string
import hashlib

import pymysql
from _log.log import logger

from utils.person_name import create_name


# 自增数字
def getauto_num(data, n):
    try:
        macCount = int(data) + int(n)
        return macCount
    except Exception as e:
        print(e)


# 根据输入参数取随机值
def getRandom(data):
    try:
        b = data.split(',')
        for data in b:
            if data == ',':
                b.remove(data)
        return random.choice(b)
    except Exception as e:
        print(e)


# 随机手机号
def getproduct_no(n):
    try:
        num_start = ['134', '135', '136', '137', '138', '139', '150', '151', '152', '158', '159', '157', '182', '187',
                     '188', '147', '130', '131', '132', '155', '156', '185', '186', '133', '153', '180', '189', '170',
                     '171', '173', '177', '175', '178', '176', '198', '148', '166', '146', '199']
        phone_start = random.choice(num_start)
        phone_end = ''.join(random.sample(string.digits, 8))
        phoneNumber = phone_start + phone_end
        return str(phoneNumber)
    except Exception as e:
        print(e)


# 创建时间
def getcreate_date():
    try:
        time_now = datetime.datetime.now()
        time_info = time_now.strftime('%Y-%m-%d %H:%M:%S')
        return time_info
    except Exception as e:
        print(e)


def data2Hbase(id, num, hb_tb_name, hbase_liecu, data_column, id_max):
    global rowKey_value, str_md5, cur, conn, bytes_tablename, l_tables, connection, S_TABLE_NAME_DEMO, rowKey_info
    try:
        conn = pymysql.connect(
            host='10.1.48.203',
            port=3306,
            user='root',
            password='Jtv4NE1l',
            db='mongqi',
            charset='utf8'
        )
        cur = conn.cursor()
        # 目标表
        S_TABLE_NAME_DEMO = hb_tb_name
        # S_TABLE_NAME_DEMO = input("请输入Hbase表名：")
        # 创建连接
        connection = happybase.Connection(host='192.168.214.27', port=9090,
                                          compat='0.98', transport='buffered', protocol='binary')
        # 打开传输
        connection.open()
        # 获取所有表名,返回一个list
        l_tables = connection.tables()
        bytes_tablename = bytes(S_TABLE_NAME_DEMO, encoding='utf-8')
    except Exception as e:
        print(e)
    # 判断表是否存在

    if bytes_tablename not in l_tables:
        try:
            msg = "目标表不存在，请先创建表！！！"
            logger.error(msg)
            sql = "update mongqi.data_menu set status=0,msg='%s' where id=%d " % (
                msg, id)
            sql_exec_logs = "update mongqi.exec_logs set status=0,msg='%s' where id=%d " % (
                msg, id_max)
            cur.execute(sql_exec_logs)
            cur.execute(sql)
            conn.commit()
            conn.close()
        except Exception as e:
            logger.error(e)
    else:
        try:
            logger.info('开始Hbase造数')
            # 获取一个表对象，返回一个happybase.table.Table对象(返回二进制表名)
            table0 = connection.table(S_TABLE_NAME_DEMO)
            # 获取表实例，返回一个happybase.table.Table对象(返回表名)
            table = happybase.Table(S_TABLE_NAME_DEMO, connection)
            data_num = int(num)  # 写入数据条数
            logger.info('表名：{0}，数据条数：{1}'.format(bytes_tablename.decode('utf-8'), data_num))
            msg_list = []
            for rec_num in range(data_num):
                rowKey_info = []
                lie_value = hbase_liecu
                for rowKey_list in data_column[0]:
                    method = rowKey_list["method"]
                    if method == '1':
                        rowKey_value = str(getcreate_date())
                    elif method == '2':
                        data_rowKey = rowKey_list["rowKey_value"]
                        rowKey_value = str(getauto_num(data_rowKey, rec_num))
                    elif method == '3':
                        rowKey_value = str(rowKey_list["rowKey_value"])
                    elif method == '4':
                        rowKey_value = str(create_name())
                    elif method == '5':
                        data = rowKey_list["rowKey_value"]
                        rowKey_value = str(getRandom(data))
                    rowKey_info.append(rowKey_value)
                rowKey_value = '_'.join(rowKey_info)
                rowKey = rowKey_value.encode('utf-8')
                str_md5 = hashlib.md5(rowKey).hexdigest()
                for cell_list in data_column[1]:
                    hbase_cell = cell_list["hbase_cell"]
                    cell_value = cell_list["cell_value"]
                    cell_info = str(lie_value) + ':' + str(hbase_cell)
                    table.put(str_md5, {cell_info: cell_value})
                if rec_num < 100:
                    msg = "拼接的字符串是{0},rowKey是{1}".format(rowKey_value, str_md5)
                    msg_list.append(msg)
            logger.info(';\n'.join(msg_list))
            sql = "update mongqi.data_menu set status=1,msg='%s' where id=%d " % (
                ';\n'.join(msg_list), id)
            sql_exec_logs = "update mongqi.exec_logs set status=1,msg='%s' where id=%d " % (
                ';\n'.join(msg_list), id_max)
            cur.execute(sql_exec_logs)
            cur.execute(sql)
            conn.commit()
        except Exception as e:
            logger.error(e)
            sql = "update mongqi.data_menu set status=0,msg='%s' where id=%d " % (
                str(e).replace("'", '"'), id_max)
            sql_exec_logs = "update mongqi.exec_logs set status=0,msg='%s' where id=%d " % (
                str(e).replace("'", '"'), id_max)
            cur.execute(sql_exec_logs)
            cur.execute(sql)
            conn.commit()
            conn.close()
    connection.close()
    conn.close()
