import pymysql
database= 'mongqi'
conn = pymysql.connect(
    host='10.1.48.203',
    port=3306,
    user='root',
    password='Jtv4NE1l',
    db='%s'%(database),
    charset='utf8'
)
cur = conn.cursor()
def getdb_tb_info():
    global COLUMN_NAME, type_name, COLUMN_KEY, remark
    cur.execute('truncate table mongqi.db_info ')
    cur.execute('truncate table mongqi.column_info ')
    conn.commit()
    cur.execute('SHOW DATABASES')
    db_list = cur.fetchall()
    tb_id = 1001
    db_id = 9001
    for db_info in db_list[1:]:
        if db_info[0] not in ['mysql','performance_schema','information_schema','sys']:
            sql_db = 'show tables from `{0}`;'.format(db_info[0])
            cur.execute(sql_db)
            table_list = cur.fetchall()
            if len(table_list) >0:
                for tb_name in table_list:
                    sql_tb = 'insert into mongqi.db_info (db_id,db_name,tb_id,tb_name) values({0},"{1}",{2},"{3}")'.format(db_id,db_info[0],tb_id,tb_name[0])
                    cur.execute(sql_tb)
                    conn.commit()
                    column_info = getcolumn_info(tb_name[0],db_info[0])
                    print("开始抽取数据库为{0}，表名为{1}的表结构".format(db_info[0],tb_name[0]))
                    for column in column_info:
                        COLUMN_NAME = column[0]
                        remark = column[1].replace("'",'"')
                        type_name =  column[2].replace("'","")
                        COLUMN_KEY = column[3]
                        sql_column = "insert into mongqi.column_info(tb_id,COLUMN_NAME,type_name,COLUMN_KEY,remark) values({0},'{1}','{2}','{3}','{4}')".format(tb_id,COLUMN_NAME,type_name,COLUMN_KEY,remark)
                        cur.execute(sql_column)
                        conn.commit()
                    tb_id += 1
                db_id +=1
    cur.close()
    conn.close()

def getcolumn_info(tb_name,db_name):
    sql = "select COLUMN_NAME,COLUMN_COMMENT,COLUMN_TYPE,COLUMN_KEY from information_schema.COLUMNS where table_name = '{0}' and table_schema =  '{1}'".format(tb_name,db_name)
    cur.execute(sql)
    column_info = cur.fetchall()
    return  column_info
getdb_tb_info()