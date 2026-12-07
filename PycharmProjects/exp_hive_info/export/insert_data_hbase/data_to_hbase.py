import random

import happybase, string
import hashlib
from export.test.cust_crtf_no import Ran

generate_crtf = Ran()
str_md5 = ''
# 目标表
S_TABLE_NAME_DEMO = 'dataquery:risk_loan_after_info'
# S_TABLE_NAME_DEMO = input("请输入Hbase表名：")
# 创建连接
connection = happybase.Connection(host='192.168.214.60', port=9090,
                                  compat='0.98', transport='buffered', protocol='binary')
# 打开传输
connection.open()
# 获取所有表名,返回一个list
l_tables = connection.tables()

bytes_tablename = bytes(S_TABLE_NAME_DEMO, encoding='utf-8')
# 判断表是否存在
if bytes_tablename not in l_tables:
    print("目标表不存在，请先创建表！！！")
else:

    # 获取一个表对象，返回一个happybase.table.Table对象(返回二进制表名)
    table0 = connection.table(S_TABLE_NAME_DEMO)
    # print('表对象为：')
    print(table0)
    # 获取表实例，返回一个happybase.table.Table对象(返回表名)
    table = happybase.Table(S_TABLE_NAME_DEMO, connection)
    bat = table.batch()
    print('表实例为：')
    print(table)
    data_num = 21  # 写入数据条数
    pre_fix = string.ascii_lowercase
    # string = str('CCDC-yd_qyqy_410621197202058132').encode("utf8")
    # str_md5 = hashlib.md5(string).hexdigest()
    # print('rowkey:' + str_md5)
    # table.put(str_md5, {'info:clt_list': '[{"accaccumoverduenum_0days":1,"acctransamtascmaxnum3m":0,"acctransfailamtcntud5k":1,"cust_repayment_period_inownpro":16}]'})
    # table.put(str_md5, {'info:data_info': '410621197202058132'})

    print("开始写入数据到表{0}，共{1}条数据".format(S_TABLE_NAME_DEMO, data_num))
    # data = []

    for i in range(data_num):
        data = []
        apply_chnl_no = random.choice(['FMD-YXD-CZJY', 'FMD-YXD-CZJY', 'FMD-YXD-CZJY'])
        apply_chnl_name = {"11406200": "国内保理-医药", "11405617": "小米-联合贷款-消费","FMD-YXD-CZJY": "富民贷-优享贷-车主经营"}
        risk_id = str(16022020010808860004419 + i).encode("utf8")
        bill_no = str(2025041313583801170300000001 + i)
        risk_product_no = random.choice(['8010010006', '8010110001', '8010110003'])
        cust_crtf_no = generate_crtf.ran_end().encode("utf8")
        str_bill_no_risk_product_no = str(bill_no + '_' + risk_product_no).encode("utf8")
        md5_bill_no_risk_product_no = hashlib.md5(str_bill_no_risk_product_no).hexdigest()
        md5_risk_id = hashlib.md5(risk_id).hexdigest()
        md5_cust_crtf_no = hashlib.md5(cust_crtf_no).hexdigest()
        value = {"cntr_no": "18478", "ovrd_cur_days": "19219", "debit_amt": "17846", "settle_money_intr": "0",
                 "zf_name": "富民测试", "bill_no": bill_no, "product_kind": "15672", "dd_no": "14674",
                 "is_now_ovrd": "1", "credit_limit": "-1", "cust_name": "富民测试", "owner_rate": "-1524500",
                 "is_his_ovrd": "-1", "cust_crtf_no": cust_crtf_no.decode('utf-8'), "policy": "15938", "loan_inst_cnt": "12753",
                 "loan_duebill_no": "15684", "fund_lending_name": "宁波通商", "bill_grant_day": "11355",
                 "risk_product_no": risk_product_no, "loan_no": "16254", "bill_cptl_amt": "17816", "loan_rate": "15854",
                 "bill_status": "正常", "product_no": "1", "hist_ovrd_days": "16729", "isclear": "否", "risk_id": risk_id.decode('utf-8'),
                 "settle_money_dflt": "0", "fund_rate": "1524600", "comp_flag": "否", "payee_name": "富民测试",
                 "fund_lending_amt": "19759", "settle_money": "0", "apply_chnl_no": apply_chnl_no,
                 "apply_chnl_name": apply_chnl_name[apply_chnl_no]}
        data.append(value)
        print("risk_id: {0},bill_no_risk_product_no: {1},cust_crtf_no: {2}".format(risk_id.decode('utf-8'),str_bill_no_risk_product_no.decode('utf-8'),cust_crtf_no.decode('utf-8')))
        table.put(md5_bill_no_risk_product_no, {"info:_c1": "{0}".format(data)})
        table.put(md5_risk_id, {"info:_c1": "{0}".format(data)})
        table.put(md5_cust_crtf_no, {"info:_c1": "{0}".format(data)})
    print("数据写入结束")

# # 获取单元格数据，返回一个list
#     l_content = table.cells('rowkey1', 'cf:test')
#     print(l_content)
# # 获取计数器列的值，返回当前单元格的值
# content2 = table.counter_get('row2', 'info:score')
# print(content2)
# # 获取一个扫描器，返回一个generator
# scanner = table.scan()
# for k, v in scanner:
#     print(k, v)
# ###########################################
# # #结果为：
# # #b'rowkey0' {b'info:0': b'0'}
# # b'rowkey1' {b'info:1': b'value1'}
# # b'rowkey2' {b'info:2': b'2'}
# # b'rowkey3' {b'info:3': b'3'}
# # b'rowkey4' {b'info:4': b'4'}
# # b'rowkey5' {b'info:5': b'5'}
# table.put('rowkey4', {'info:score': 'updated_value4'})
# table.delete('rowkey5')
#
# scanner_new = table.scan()
# for k, v in scanner_new:
#     print(k, v)
# ###########################################
# # #结果为：
# # #b'rowkey0' {b'data:score': b'0'}
# # b'rowkey1' {b'data:score': b'value1'}
# # b'rowkey2' {b'data:score': b'2'}
# # b'rowkey3' {b'data:score': b'3'}
# # b'rowkey4' {b'data:score': b'updated_value4'}
# # 检索多行数据，返回字典
# rows_dict = dict(table.rows(['rowkey1', 'rowkey2']))
# print(rows_dict)
#
# print(scanner_new)  # <generator object Table.scan at 0x000001E17CCDAF10>
# # 获取一行数据，返回一个dict
# info = table.row('rowkey2')
# info1 = {}
# for k, v in info.items():
#     info1[k.decode()] = v.decode()
# print("info1:")
# print(info1)
#
# # 删除表
# connection.delete_table(S_TABLE_NAME_DEMO, disable=True)
# l_tables = connection.tables()
# print(l_tables)
# # [b'lrx_test', b'student']
# 关闭传输，无返回值
connection.close()
