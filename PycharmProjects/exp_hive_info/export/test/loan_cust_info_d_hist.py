mport random
import time
import pymysql
import string
import datetime
# 连接数据库
conn = pymysql.connect(
    host='10.1.48.203',
    port=3306,
    user='root',
    password='Jtv4NE1l',
    db='fm_partner',
    charset='utf8'
)
# 游标对象：用于执行查询和获取结果
cur = conn.cursor()

# 创建人id
def getcreate_user_id(n):
    snCount = 1000000001 + n
    return "%d" %(int(snCount))

#用户申请id
def getapply_id(n):
    head = "ZCZQ"
    macCount = 70000001 + n
    HguId = head + '-'  + str(macCount)
    return HguId

#用户申请id
def gettrans(n):
    head = "TRANS"
    macCount = 70000001 + n
    HguId = head + '-'  + str(macCount)
    return HguId

#修改人id
def getmodify_user_id(n):
    macCount = 100000001 + n
    return macCount


# 流水号
def getbiz_no(n):
    rs = 100000001 + n
    gp = str(rs)
    return gp

#接口人id
def getinterface_id(n):
    rs = 100070015 + n
    gp =  str(rs)
    return gp

# 产品编号
def gettel_no(n):
    num_start = ['134', '135', '136', '137', '138', '139', '150', '151', '152', '158', '159', '157', '182', '187',
              '188', '147', '130', '131', '132', '155', '156', '185', '186', '133', '153', '180', '189', '170',
                  '171', '173', '177', '175', '178', '176', '198', '148', '166', '146', '199']
    phone_start = random.choice(num_start)
    phone_end = ''.join(random.sample(string.digits, 8))
    phoneNumber = phone_start + phone_end
    return str(phoneNumber)

# 创建时间
def getmodify_date():
    time_now = datetime.datetime.now()
    j = random.randint(1,500)
    time_info = (time_now + datetime.timedelta(days=-j)).strftime('%Y-%m-%d %H:%M:%S')
    return time_info


#是否被删除
def getis_delete():
    return random.choice([1,0])

def getproduct_no_cbqx():
    # return random.choice(['ZCZQ008','ZCZQFM01','ZCZQ002','CIOT-700002'])
    return random.choice(['JJX0002', 'BNJX0002', 'YJX0002', 'NJX0002'])

def getproduct_no_zczq():
    return random.choice(['ZCZQ008','ZCZQFM01','ZCZQ002','CIOT-700002'])

def getParam():
    # sql = 'select max(id) from riskportal.datasource_records_b;' #查询自增id
    # cur.execute(sql)
    # j = cur.fetchone()[0]
    global count, i
    j = 0
    rec_num = 500
    for a in range(0,rec_num): #定义循环次数
        start = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('开始时间：',start)
        i = 0
        count = 20 #每次插入数据条数
        param = []
        param_zczq = []

        # reference_id = getinterface_id(a)
        reference_id = '100070014'
        cust_no = getbiz_no(j)
        while i < count:

            modify_date = getmodify_date()
            product_no_cbqx = getproduct_no_cbqx()
            product_no_zczq = getproduct_no_zczq()
            trans_code_zczq = getapply_id(j)
            trans_code_cbqx = gettrans(j)
            channel_order_code = getapply_id(j)
            h = (product_no_cbqx,cust_no,trans_code_cbqx,channel_order_code,modify_date,reference_id)
            h_zczq = (product_no_zczq,cust_no,trans_code_zczq,channel_order_code,modify_date,reference_id)
            i += 1
            j += 1
            param.append(h)
            param_zczq.append(h_zczq)
        print("开始插入第%s批数据,网关条数为：%s" % (a + 1, count))
        sql_insert = "INSERT INTO dis_cloud.os_cbqx_order (merchant_no, merchant_name, product_no, product_name, cust_no, cust_name, cust_mobile, cust_id, base_account_no, sub_account_no, capital, residual_capital, trans_code, encrypt_serial_num, order_status, order_type, core_date, maturity_date, channel_order_code, deposit_channel_order_code, biz_channel_userid, card_type, deposit_core_date, settlement_date, settlement_type, rate, current_inte, current_rate, current_days, draw_days, middle_acct_type, create_date, modify_date, create_userid, modify_userid, reference_id, platform_id, source_platform_id, mark, core_config_id) VALUES('8808002011624783', '商户名称', %s, '加薪产品', %s, '客户名称', '54404520817', '450221198404129146', '877741178445', '256264122375', 10000.00, 5000.00, %s, '5EBCA5FAF48FA8B40FEC0D2DCD73993D', '1', 'C', '2023-10-12', NULL, %s, '334217010733', '438008', '5', NULL, NULL, 'M1', NULL, NULL, NULL, NULL, NULL, '8010020112', '2023-10-12 15:22:51', %s, 1, NULL, %s, 'TestteamId', NULL, 1, NULL);"
        sql_insert_zczq = "INSERT INTO dis_cloud.os_zczq_info (product_no, merchant_no, cust_no, cust_name, cust_mobile, cust_id, base_account_no, sub_account_no, capital, residual_capital, trans_code, encrypt_serial_num, order_status, order_type, core_date, maturity_date, next_transfer_deposit_date, channel_order_code, deposit_channel_order_code, biz_channel_userid, card_type, trans_days, trans_rate, trans_inte, version, deposit_core_date, rate_list_json, carry_inte_date, max_transfer_deposit_count, curr_transfer_deposit_count, settlement_type, settlement_num, create_date, modify_date, create_userid, modify_userid, reference_id, platform_id, source_platform_id, mark) VALUES(%s, 'CIOT-700012', %s, '郑阖鼎', '15810886003', '500234199404114086', '6214680035786111222', '62146800', 10000.00, 5000.00, %s, '0470A30FDF81B78727AA619D45FF54B5', '1', 'C', '2048-03-24', NULL, '2048-06-24', %s, 'fmtest17000000004', NULL, '1', NULL, 3.55600, NULL, 'VERSION_608298231276765238', '2048-03-24', '1', '2048-03-24', 3, 0, 'M', 3, '2023-03-24 17:08:30', %s, NULL, NULL, %s, 'FM0007', NULL, 1);"
        cur.executemany(sql_insert, param)
        cur.executemany(sql_insert_zczq, param_zczq)

        conn.commit()
        end = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('结束时间：', end + '\n')
        time.sleep(0.5)
    print('本轮脚本共插入数据：%s条, update数据：%s条, delete数据：%s条'%(count*rec_num,rec_num,rec_num))


if __name__=='__main__':

    getParam()



