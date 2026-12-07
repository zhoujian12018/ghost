#-- coding:utf-8 --
import datetime,string
# from imp import reload

from export.test.person_name import create_name
import cx_Oracle,random
# import sys
# reload(sys)
# db_conn = cx_Oracle.connect('system', 'system', '192.168.9.105:1521/paydb')
db_conn = cx_Oracle.connect('system', 'system', '192.168.9.21:1521/orcl')

cur=db_conn.cursor()

# 创建人id
def getWKI_ID(n):
    WKI_ID = 2003000001 + n
    return WKI_ID

def getWKI_PRIID(n):
    WKI_PRIID = 2003000000 + n
    return WKI_PRIID
def getWKI_STATE():
    head = random.randint(0,9)
    return head

def getWKI_USER(n):
    rs = 203000000 + n
    gp = str(rs)
    return gp
def gettaskid(n):
    rs = 10001 + n
    gp = str(rs)
    return gp


#近两年增值税年平均纳税额
def getadded_tax_avg_year2():
    avg = random.randint(1000000,7000000)
    return str(avg)

#近两年所得税年平均纳税额
def getincome_tax_avg_year2():
    avg = random.randint(1000000, 7000000)
    return str(avg)



#单户授信额度
def getadvice_amt():
    amt = random.choice([1000000,2000000,1500000])
    return str(amt)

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
def getdate():
    time_now = datetime.datetime.now()
    time_info = (time_now + datetime.timedelta(days=1)).strftime('%Y-%m-%d %H:%M:%S')
    time_info = datetime.datetime.strptime(time_info, '%Y-%m-%d %H:%M:%S')
    return time_info


def getParam():
    global count
    j = 0
    rec_num = 1
    for a in range(0, rec_num):  # 定义循环次数
        start = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('开始时间：',start)
        i = 0
        count = 10 #每次插入数据条数
        param = []
        param_bp_translist = []
        while i < count:
            WKI_ID = getWKI_ID(j)
            WKI_PRIID = getWKI_PRIID(j)
            WKI_USER = getWKI_USER(j)
            WKI_STATE = getWKI_STATE()
            TASK_ID = gettaskid(j)
            FLOW_ID = 1001
            revactnam = 'zhoujian'
            TM = datetime.datetime.now()
            WKI_CREATETIME = TM
            WKI_CHECKOUTTIME =  TM
            WKI_CHECKINTIME = TM
            WKI_ALERTTIME = TM
            h = {'WKI_ID':WKI_ID,'WKI_PRIID':WKI_PRIID,'WKI_USER':WKI_USER,'WKI_STATE':WKI_STATE,'WKI_CREATETIME':WKI_CREATETIME,'WKI_CHECKOUTTIME':WKI_CHECKOUTTIME,'WKI_CHECKINTIME':WKI_CHECKINTIME,'WKI_ALERTTIME':WKI_ALERTTIME}
            h_bp_translist = {'TASK_ID':TASK_ID, 'FLOW_ID':FLOW_ID, 'revactnam':revactnam}
            j += 1
            i +=1
            param.append(h)
            param_bp_translist.append(h_bp_translist)
        print("开始插入第%s批数据,网关条数为：%s" % (a + 1, count))
        sql_WORKITEM = "INSERT	INTO cdc_repl.WORKITEM(WKI_ID,	WKI_NAME,	WKI_ATDID,	WKI_ATIID,	WKI_PRIID,	WKI_USER,	WKI_CREATETIME,	WKI_CHECKOUTTIME,	WKI_CHECKINTIME,	WKI_ALERTTIME,	WKI_PASSEDTIME,	WKI_STATE,	WKI_DESC,	PRI_REMINDTMID,	WKI_RESERVED1,	WKI_RESERVED2,	WKI_RESERVED3,	WKI_RESERVED4,	WKI_PRIORITY,	WKI_WEIGHTINESS,	WKI_GROUPID,	WKI_USERMUTEXID,	WKI_ACL,	WKI_PPID,	WKI_RESERVED5,	WKI_RESERVED6,	WKI_RESERVED7,	WKI_RESERVED8,	WKI_RESERVED9,	WKI_RESERVED10,	WKI_RESERVED11,	WKI_RESERVED12,	WKI_RESERVED13,	WKI_RESERVED14,	WKI_RESERVED15,	WKI_RESERVED16,	WKI_RESERVED17,	WKI_RESERVED18,	WKI_RESERVED19,	WKI_RESERVED20,	WKI_RESERVED21,	WKI_RESERVED22,	WKI_RESERVED23,	WKI_RESERVED24,	WKI_RESERVED25,	WKI_RESERVED26,	WKI_RESERVED27,	WKI_RESERVED28,	WKI_RESERVED29,	WKI_RESERVED30,	WKI_RESERVED31,	WKI_RESERVED32,	WKI_RESERVED33,	WKI_RESERVED34,	WKI_RESERVED35,	WKI_RESERVED36,	WKI_RESERVED37,	WKI_RESERVED38,	WKI_RESERVED39,	WKI_RESERVED40,	WKI_AREACODE)VALUES(:WKI_ID,'SH1',681003,2019986,:WKI_PRIID,:WKI_USER,:WKI_CREATETIME,:WKI_CHECKOUTTIME,:WKI_CHECKINTIME,:WKI_ALERTTIME,0,:WKI_STATE,NULL,0,NULL,NULL,NULL,NULL,30,0,1,-1,0,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'1001')"
        cur.executemany(sql_WORKITEM,param)
        # sql_bp_translist_tb = 'INSERT INTO sundsbigdata.BP_TRANSLIST_TB (TASK_ID, FLOW_ID, TASK_NO, DOC_ID, DOC_VER, TELLER_NO, BEGIN_USERNO, BEGIN_ORGNO, TRANS_DATE, START_TIME, END_TIME, TRANS_TIME, START_ORGAN, CENTER_NO, AREACODE, "RESULT", REASON, TRANS_ID, TRANS_NO, VOUCH_GROUP, REVACTNUM, REVACTNAM, REVACTORG, DREACTNUM, DREACTNAM, DREACTORG, AMOUNT, CNY_TYPE, POINT, ADDPOINT, POINT_BITMAP, VOUCH_TYPE, VOUCH_NO, CHANNEL, REMARKS, LC_FLAGE)' + "VALUES(:TASK_ID, :FLOW_ID, '20210417034855300011652801', NULL, NULL, '300011', '300011', '0000001', '20190319', '20210417034855', NULL, 0, '000000', '000000', NULL, '01', '任务创建成功', '3000111', '300011', 'P00011', '622827199505104537', :revactnam, NULL, NULL, NULL, NULL, 0, '01', 0, 0, NULL, NULL, NULL, '00', NULL, NULL)"
        # print(sql_bp_translist_tb)
        # cur.executemany(sql_bp_translist_tb, param_bp_translist)
        db_conn.commit()
        end = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('结束时间：', end + '\n')
    print('本轮脚本共插入数据：%s条'%(count*rec_num))


if __name__=='__main__':

    getParam()