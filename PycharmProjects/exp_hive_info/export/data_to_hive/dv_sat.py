# -*- coding:utf8 -*-
import pymysql


def hive_truncate_table():
    conn = pymysql.connect(host="192.168.214.23", user='root', database='metastore', password='1qazxsw2',
                           charset='utf8',
                           port=3306)
    mycursor = conn.cursor()

    # 获取DB_ID
    # select_DB_ID = "select DB_ID from dbs;"
    # mycursor.execute(select_DB_ID)
    # result_DB_ID = mycursor.fetchall()
    fo = open("./temp_file/foo.txt", "w")
    dir_DB_ID = '939739'
    if dir_DB_ID == '939739':
        # print(result_DB_ID)
        # 获取数据库名
        DB_ID = str(dir_DB_ID)
        print(DB_ID)
        select_DB_NAME = "select NAME from dbs where DB_ID={0};".format(DB_ID)
        print(select_DB_NAME)
        mycursor.execute(select_DB_NAME)
        result_DB_NAME = mycursor.fetchone()
        print(result_DB_NAME)
        # fo.write("\n===========数据库:" + str(result_DB_NAME).split('\'')[1] + "===========\n")
        # 获取表名
        select_table_name_sql = "select TBL_NAME from tbls where DB_ID=" + DB_ID + ";"
        mycursor.execute(select_table_name_sql)
        result_table_names = mycursor.fetchall()
        print(result_table_names)
        a = []
        for table_name in result_table_names:
            a.append(str(table_name).split('\'')[1])
            # if table_name[0][:3] == 'sat':
            fo.write("TRUNCATE TABLE `" + str(result_DB_NAME).split('\'')[1] + '.' +
                     str(table_name).split('\'')[1] + "`;\n")
        print(a)
    fo.close()


hive_truncate_table()
