import happybase,string
import hashlib
import pymysql
from export.insert_data_hbase.check_data_in_hbase import getinit_key,geterror_key
# 创建连接
connection = happybase.Connection(host='192.168.214.27', port=9090,
                                  compat='0.98', transport='buffered', protocol='binary')
# 打开传输
connection.open()
# 连接数据库
conn = pymysql.connect(
    host='10.1.48.203',
    port=3306,
    user='root',
    password='Jtv4NE1l',
    db='datagateway',
    charset='utf8'
)

# 游标对象：用于执行查询和获取结果
cur = conn.cursor()

sql = 'select api_type,api_mehtod,data_id,init from datagateway.history_tax_temp'
cur.execute(sql)
mysql_data = cur.fetchall()
#记录init为1但hbase无清洗数据的个数,并记录rowkey
init_flag = 0
init_key = []
#记录init为0但hbase有清洗数据的个数,并记录rowkey
error_flag = 0
error_key = []
for data in mysql_data:
    if data[0] == 'hunan' and data[3] == 1 and data[1] == 'taxInfoBefore':
        row_key = data[2].split('_')[0]
        # hbase目标表
        S_TABLE_NAME_DEMO = 'datagateway:hunan_tax_info_before_standard'
        flag = getinit_key(S_TABLE_NAME_DEMO,row_key)
        if flag == -1:
            init_key.append(row_key)
            init_flag +=1
    if data[0] == 'hunan' and data[3] == 1 and data[1] == 'taxInfoAfter':
        row_key = data[2].split('_')[0]
        # hbase目标表
        S_TABLE_NAME_DEMO = 'datagateway:hunan_tax_info_after_standard'
        flag = getinit_key(S_TABLE_NAME_DEMO, row_key)
        if flag == -1:
            init_key.append(row_key)
            init_flag += 1
    if data[0] == 'shenzhen' and data[3] == 1 and data[1] == 'BeforeLoanTaxData':
        row_key = data[2].split('_')[0]
        # hbase目标表
        S_TABLE_NAME_DEMO = 'datagateway:shenzhen_beforeloan_taxdata_standard'
        flag = getinit_key(S_TABLE_NAME_DEMO, row_key)
        if flag == -1:
            init_key.append(row_key)
            init_flag += 1
    if data[0] == 'shenzhen' and data[3] == 1 and data[1] == 'AfterLoanTaxData':
        row_key = data[2].split('_')[0]
        # hbase目标表
        S_TABLE_NAME_DEMO = 'datagateway:shenzhen_afterloan_taxdata_standard'
        flag = getinit_key(S_TABLE_NAME_DEMO, row_key)
        if flag == -1:
            init_key.append(row_key)
            init_flag += 1
    if data[0] == 'hunan' and data[3] == 0 and data[1] == 'taxInfoBefore':
        if data[2] is not None:
            row_key = data[2].split('_')[0]
            # hbase目标表
            S_TABLE_NAME_DEMO = 'datagateway:hunan_tax_info_before_standard'
            flag = geterror_key(S_TABLE_NAME_DEMO,row_key)
            if flag == -1:
                error_key.append(row_key)
                error_flag +=1
    if data[0] == 'hunan' and data[3] == 0 and data[1] == 'taxInfoAfter':
        if data[2] is not None:
            row_key = data[2].split('_')[0]
            # hbase目标表
            S_TABLE_NAME_DEMO = 'datagateway:hunan_tax_info_after_standard'
            flag = geterror_key(S_TABLE_NAME_DEMO, row_key)
            if flag == -1:
                error_key.append(row_key)
                error_flag += 1
    if data[0] == 'shenzhen' and data[3] == 0 and data[1] == 'BeforeLoanTaxData':
        if data[2] is not None:
            row_key = data[2].split('_')[0]
            # hbase目标表
            S_TABLE_NAME_DEMO = 'datagateway:shenzhen_beforeloan_taxdata_standard'
            flag = geterror_key(S_TABLE_NAME_DEMO, row_key)
            if flag == -1:
                error_key.append(row_key)
                error_flag += 1
    if data[0] == 'shenzhen' and data[3] == 0 and data[1] == 'AfterLoanTaxData':
        if data[2] is not None:
            row_key = data[2].split('_')[0]
            # hbase目标表
            S_TABLE_NAME_DEMO = 'datagateway:shenzhen_afterloan_taxdata_standard'
            flag = geterror_key(S_TABLE_NAME_DEMO, row_key)
            if flag == -1:
                error_key.append(row_key)
                error_flag += 1
print("init为1，但清洗的hbase无数据的条数为：{0}，对应rowkey为：{1}".format(init_flag,init_key))
print("init为0，但清洗的hbase有数据的条数为：{0}，对应rowkey为：{1}".format(error_flag,error_key))
repeat_dat = set(error_key)
repeat_count = 0
rowkey_num = 0
check_list = []
for i in repeat_dat:
    if error_key.count(i)>1:
        repeat_count +=error_key.count(i)
        rowkey_num +=1
        print("row_key元素值{}出现重复，重复次数{}次".format(i,error_key.count(i)))
    if error_key.count(i)<2:
        check_list.append(i)
print("重复数据总次数为：{0}".format(repeat_count))
print(check_list)
print(len(check_list))







