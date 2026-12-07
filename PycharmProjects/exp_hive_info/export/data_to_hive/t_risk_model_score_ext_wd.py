import random
import time
import pymysql
import string
import datetime
# 连接数据库
conn = pymysql.connect(
    host='10.1.48.77',
    port=3306,
    user='root',
    password='5P8AwuuO',
    db='riskportal',
    charset='utf8'
)
# 游标对象：用于执行查询和获取结果
cur = conn.cursor()

# 创建人id
def getcreate_user_id(n):
    snCount = 1000000001 + n
    return "%d" %(int(snCount))

def getmodify_user_id(n):
    snCount = 1000000001 + n
    return "%d" %(int(snCount))

#用户申请id
def getapply_id(n):
    head = "CIOT"
    macCount = 70000001 + n
    HguId = head + '-'  + str(macCount)
    return HguId

#修改人id
def getmodel_no(n):
    macCount = 100000000 + n
    return macCount

#近两年增值税年平均纳税额
def getadded_tax_avg_year2():
    avg = random.randint(1000000,7000000)
    return str(avg)

#近两年所得税年平均纳税额
def getincome_tax_avg_year2():
    avg = random.randint(1000000, 7000000)
    return str(avg)

#额度系数
def getlimit_ratio():
    head = random.randint(1,5)
    return head

#单户授信额度
def getadvice_amt():
    amt = random.choice([1000000,2000000,1500000])
    return str(amt)

# 流水号
def getbiz_no(n):
    rs = 100000001 + n
    gp = str(rs)
    return gp

#接口人id
def getinterface_id(n):
    rs = 100000001 + n
    gp = 'interf' + str(rs)
    return gp

# 产品编号
def getproduct_no(n):
    num_start = ['134', '135', '136', '137', '138', '139', '150', '151', '152', '158', '159', '157', '182', '187',
              '188', '147', '130', '131', '132', '155', '156', '185', '186', '133', '153', '180', '189', '170',
                  '171', '173', '177', '175', '178', '176', '198', '148', '166', '146', '199']
    phone_start = random.choice(num_start)
    phone_end = ''.join(random.sample(string.digits, 8))
    phoneNumber = phone_start + phone_end
    return str(phoneNumber)

# 创建时间
def getcreate_date():
    time_now = datetime.datetime.now()
    time_info = (time_now + datetime.timedelta(days=0)).strftime('%Y-%m-%d %H:%M:%S')
    return time_info


# 修改时间
def getmodify_date():
    time_now = datetime.datetime.now()
    time_info = time_now.strftime('%Y-%m-%d %H:%M:%S')
    return time_info

def getlimit_term():
    time_now = datetime.datetime.now()
    time_info = (time_now + datetime.timedelta(days=1000)).strftime('%Y-%m-%d %H:%M:%S')
    return time_info

#是否被删除
def getis_delete():
    return random.choice([1,0])

#利率定价
def getrate_pricing():
    price = '100'
    return price

#最高严重等级
def getrule_high_risk_level():
    level = ['A','B','C','D','S']
    return random.choice(level)

#扩展字段
def getscore_ext_info():
    return 'expre'

#近12个月月均应税销售收入
def gettax_sales_avg_month12():
    avg = ['120000','250000','350000']
    return random.choice(avg)

#评估月收入
def getestimate_income():
    avg = ['150000', '280000', '380000']
    return random.choice(avg)

#评分风险等级
def getrisk_grade():
    risk = ['A','B','C','D','S']
    return random.choice(risk)


#贷款期限
def getloan_period():
    period = ['5','10','20','30']
    return random.choice(period)

#本月应还贷款
def getloan_repayment_per_month():
    repayment_per_month = random.randint(5000,12000)
    return repayment_per_month

#评分卡分数
def getscore():
    score = random.randint(10,100)
    return score

#返回扩展字段
def getext_info_out():
    info = ['expre','ext','ext_info']
    return random.choice(info)

#无人机入参地址
def getinput():
    input = 'http://www.airfly.com/index.html'
    return input

#评分详情
def getscore_details():
    score_detail = ['一般','良好','优秀','较差']
    return random.choice(score_detail)

#评分卡信息
def getpfk():
    pfk = ['金卡','铂金卡','白银卡','普通卡']
    return random.choice(pfk)

#场景额度
def getleft_section():
    left_section = random.randint(10, 30)
    return left_section

def getright_section():
    right_section = random.randint(30 ,100)
    return right_section

#场景额度利率
def getscene_rate():
    scene_rate = ['4.8%','5.7%','3.9%','3.65%']
    return random.choice(scene_rate)

#场景额度有效结束时间
def getscene_valid_end_date():
    time_now = datetime.datetime.now()
    time_info = (time_now + datetime.timedelta(days=1000)).strftime('%Y-%m-%d %H:%M:%S')
    return time_info

#提现额度
def getscene_no():
    avg = ['060401']
    return random.choice(avg)

#提现额度利率
def getwith_draw_rate():
    scene_rate = ['4.8%', '5.7%', '3.9%', '3.65%']
    return random.choice(scene_rate)

#提现额度开始有效期
def getwith_draw_start_date():
    time_now = datetime.datetime.now()
    time_info = (time_now + datetime.timedelta(days=180)).strftime('%Y-%m-%d %H:%M:%S')
    return time_info

#提现额度结束有效期
def getscore_date():
    time_now = datetime.datetime.now()
    day = random.randint(-1,1)
    time_info = (time_now + datetime.timedelta(days=1)).strftime('%Y-%m-%d')
    return time_info

def getstd_load_time():
    time_now = datetime.datetime.now()
    day = random.randint(-1, 5)
    time_info = (time_now + datetime.timedelta(days=day)).strftime('%Y-%m-%d %H:%M:%S')
    return time_info

def getis_including_missing():
    return random.choice([1,0])

def getstatus():
    return random.choice([1,0])

def getproportion():
    return random.randint(1,100)

def getsection_mode():
    return random.randint(1, 4)

def getbusiness_type():
    return random.randint(1, 2)

def getscene():
    return random.randint(1, 5)


def getParam():
      global count
      division_section_a_name = 'ls_srfc_jb_mpc_idlist_hs.txt'
      with open(division_section_a_name,mode='w',encoding='utf-8') as t_risk_model_score_ext_wd:
            j = 1
            rec_num = 40
            for a in range(0, rec_num):# 定义循环次数
                  start = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
                  print('开始时间：', start)
                  i = 0
                  count = 5000  # 每次插入数据条数
                  while i < count:
                        id = int(j + 1)
                        key = int(j + 1)
                        rsk_product_no = getcreate_user_id(j)
                        scene_no = getscene_no()
                        model_no = getmodel_no(j)
                        score_date = getscore_date()
                        create_date = getscore_date()
                        modify_date = getscore_date()
                        load_time = getscore_date()
                        apply_id = getapply_id(j)
                        model_score = getscore()
                        sp_load_dts = getscore_date()
                        std_load_time = getstd_load_time()
                        std_create_date = getstd_load_time()
                        std_create_time = getstd_load_time()
                        std_modify_date = getstd_load_time()
                        left_section = getleft_section()
                        status = getstatus()
                        is_including_missing = getis_including_missing()
                        create_user = getcreate_user_id(j)
                        group_number = getcreate_user_id(j)
                        modify_user = getmodify_user_id(j)
                        proportion = getproportion()
                        right_section = getright_section()
                        missing_value = getproportion()
                        model_manage_list_id = id
                        section_mode = getsection_mode()
                        del_flag = getstatus()
                        user_id = getcreate_user_id(j)
                        business_type = getbusiness_type()
                        model_status = getsection_mode()
                        scene = getscene()
                        apply_id = "ck" + "%06d" % j
                        apply_no = "%06d" % j
                        id_number_sha256 = 'f8f7e49309958e8056b69c9b228904f1408e91ead0312943f8b717929898cf' + str(
                            80 + j)
                        i += 1
                        j += 1
                        sql = "%s\001%s\0011\0011\0011\0012024-06-12\0011\0011\0011\001%s\0012024-06-13\0012\n"%(apply_id,apply_no,id_number_sha256)
                        # sql = "%s\00111\0011000000011\001宝德二手车\001050401\001'test'\001'CIOT-70000011'\001'a348797cd0c48b3458406bd901738011'\001'100000010'\001'75'\001'生产进件'\001'2021-12-31'\001'2022-01-01'\001'2021-12-31'\001'50'\001'2022-01-01'"%(id)
                        t_risk_model_score_ext_wd.write(sql)
            print("构造数据结束,数据条数为：%s" % (count*rec_num))


if __name__=='__main__':

    getParam()






