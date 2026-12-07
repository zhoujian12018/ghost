import random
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
    return random.choice([])

def getproduct_no_zczq():
    return random.choice(['ZCZQ008','ZCZQFM01','ZCZQ002','CIOT-700002'])

def getgetproduct(j):
    product = ['ZCZQ008','ZCZQFM01','ZCZQ002','CIOT-700002','JJX0002', 'BNJX0002', 'YJX0002', 'NJX0002']
    return product[j]

def getParam():
    # sql = 'select max(id) from riskportal.datasource_records_b;' #查询自增id
    # cur.execute(sql)
    # j = cur.fetchone()[0]
    global count, i
    j = 0
    rec_num = 1
    for a in range(0,rec_num): #定义循环次数
        start = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('开始时间：',start)
        i = 0
        flag = 0
        count = 1200 #每次插入数据条数
        param = []
        param_zczq = []

        while i < count:
            team_id = getbiz_no(j)
            partner_id = getinterface_id(j)
            mobile = gettel_no(j)
            h = (partner_id,team_id,mobile)
            i += 1
            j += 1
            param.append(h)
        print("开始插入第%s批数据,网关条数为：%s" % (a + 1, count))
        sql_insert = "INSERT INTO fm_partner.tb_partner (partner_id, team_id, name, id_card_no, mobile, `level`, nature, remark, status, admittance_status, company_name, cust_no, create_user, create_date, modify_user, modify_date, top, loan_admittance_status, deposit_admittance_status, bill_admittance_status) VALUES(%s,%s, '孙德', '450924200103120583', %s, 'B', '02', 'Jointest自动化测试添加的经纪人', 1, 1, '蒙牛集团', '8800001006590221', NULL, '2022-03-19 09:28:10', NULL, '2022-03-19 09:28:11', 1, 0, 0, 0)"
        cur.executemany(sql_insert, param)
        conn.commit()
        end = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('结束时间：', end + '\n')
        time.sleep(0.5)
    print('本轮脚本共插入数据：%s条, update数据：%s条, delete数据：%s条'%(count*rec_num,rec_num,rec_num))


if __name__=='__main__':

    getParam()



