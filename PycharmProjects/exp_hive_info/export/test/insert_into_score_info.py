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

#用户申请id
def getapply_id(n):
    head = "CIOT"
    macCount = 70000001 + n
    HguId = head + '-'  + str(macCount)
    return HguId

#修改人id
def getmodify_user_id(n):
    macCount = 100000001 + n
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

#场景号传固定码值比如 010102
def getscene(n):
    rs = 101 + n
    gp = 'sc_' + str(rs)
    return gp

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
    score = random.randint(60,98)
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
def getscene_credit():
    avg = ['120000', '250000', '350000']
    return random.choice(avg)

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
def getwith_draw_credit():
    avg = ['120000', '250000', '350000']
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
def getwith_draw_end_date():
    time_now = datetime.datetime.now()
    time_info = (time_now + datetime.timedelta(days=10000)).strftime('%Y-%m-%d %H:%M:%S')
    return time_info


def getParam():
    sql = 'select max(id) from riskportal.score_info_a;' #查询自增id
    cur.execute(sql)
    j = cur.fetchone()[0]
    global count
    # j = 0
    rec_num = 1
    for a in range(0, rec_num):  # 定义循环次数
        start = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('开始时间：',start)
        i = 0
        count = 600 #每次插入数据条数
        param = []
        while i < count:
            id_info = int(j+1)
            create_date = getcreate_date()
            create_user_id = getcreate_user_id(j)
            is_delete = getis_delete()
            modify_date = getmodify_date()
            modify_user_id = getmodify_user_id(j)
            added_tax_avg_year2 = getadded_tax_avg_year2()
            advice_amt = getadvice_amt()
            apply_id = getapply_id(j)
            income_tax_avg_year2 = getincome_tax_avg_year2()
            limit_ratio = getlimit_ratio()
            limit_term = getlimit_term()
            rate_pricing = getrate_pricing()
            rule_high_risk_level = getrule_high_risk_level()
            scene = getscene(j)
            score_ext_info = getscore_ext_info()
            tax_sales_avg_month12 = gettax_sales_avg_month12()
            estimate_income = getestimate_income()
            risk_grade = getrisk_grade()
            loan_period = getloan_period()
            loan_repayment_per_month = getloan_repayment_per_month()
            score = getscore()
            ext_info_out = getext_info_out()
            input = getinput()
            score_details = getscore_details()
            pfk = getpfk()
            scene_credit = getscene_credit()
            scene_rate = getscene_rate()
            scene_valid_end_date = getscene_valid_end_date()
            with_draw_credit = getwith_draw_credit()
            with_draw_rate = getwith_draw_rate()
            with_draw_start_date = getwith_draw_start_date()
            with_draw_end_date = getwith_draw_end_date()
            h = (create_date,create_user_id,is_delete,modify_date,modify_user_id,added_tax_avg_year2,advice_amt,apply_id,income_tax_avg_year2,limit_ratio,limit_term,rate_pricing,rule_high_risk_level,'sc_1',score_ext_info,tax_sales_avg_month12,estimate_income,risk_grade,loan_period,loan_repayment_per_month,score,ext_info_out,input,score_details,pfk,scene_credit,scene_rate,scene_valid_end_date,with_draw_credit,with_draw_rate,with_draw_start_date,with_draw_end_date)
            i += 1
            j += 1
            param.append(h)
            print("开始插入第%s批数据,网关条数为：%s" % (a + 1, count))
        sql = "INSERT INTO score_info_a (create_date,create_user_id,is_delete,modify_date,modify_user_id,added_tax_avg_year2,advice_amt,apply_id,income_tax_avg_year2,limit_ratio,limit_term,rate_pricing,rule_high_risk_level,scene,score_ext_info,tax_sales_avg_month12,estimate_income,risk_grade,loan_period,loan_repayment_per_month,score,ext_info_out,input,score_details,pfk,scene_credit,scene_rate,scene_valid_end_date,with_draw_credit,with_draw_rate,with_draw_start_date,with_draw_end_date) VALUES (%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s) "
        cur.executemany(sql,param)
        sql_update = "update score_info set is_delete=2 where id = %d" % (j)
        print("更新id为{0}的数据".format(j))
        cur.execute(sql_update)
        sql_del = "delete from score_info where id = %d" % (j)
        print("删除id为{0}的数据".format(j))
        cur.execute(sql_del)
        conn.commit()
        end = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('结束时间：', end + '\n')
    print('本轮脚本共插入数据：%s条, update数据：%s条, delete数据：%s条'%(count*rec_num,rec_num,rec_num))



if __name__=='__main__':

    getParam()


