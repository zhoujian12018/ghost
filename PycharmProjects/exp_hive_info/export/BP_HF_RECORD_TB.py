import cx_Oracle,datetime,random,string
import hashlib
from export.test.person_name import create_name
db_conn = cx_Oracle.connect('system', 'system', '192.168.9.21:1521/orcl', encoding="UTF-8")
cur=db_conn.cursor()

# 创建人id
def getWKI_ID(n):
    WKI_ID = 2000000001 + n
    return WKI_ID

def getWKI_PRIID(n):
    WKI_PRIID = 2000000001 + n
    return WKI_PRIID
def getWKI_STATE():
    head = random.randint(0,9)
    return head

def getWKI_USER(n):
    rs = 200000001 + n
    gp = str(rs)
    return gp
def gettaskid(n):
    rs = 10001  + n
    gp = str(rs)
    return gp

def getproduct_no(n):
    num_start = ['134', '135', '136', '137', '138', '139', '150', '151', '152', '158', '159', '157', '182', '187',
              '188', '147', '130', '131', '132', '155', '156', '185', '186', '133', '153', '180', '189', '170',
                  '171', '173', '177', '175', '178', '176', '198', '148', '166', '146', '199']
    phone_start = random.choice(num_start)
    phone_end = ''.join(random.sample(string.digits, 8))
    phoneNumber = phone_start + phone_end
    return str(phoneNumber)

def getcust_id_no(j):
    cust_id_no = str(5002341994040540 + j)
    return cust_id_no

def getcust_id_no_md5(j):
    cust_id_no = str(5002341994040540 + j).encode("utf8")
    str_md5 = hashlib.md5(cust_id_no).hexdigest()
    return str_md5

def getParam():
    global count, param
    j = 0
    rec_num = 1
    for a in range(0, rec_num):  # 定义循环次数
        start = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('开始时间：',start)
        i = 0
        count = 10 #每次插入数据条数
        param = []
        while i < count:
            TASK_ID = gettaskid(j)
            IN_USER_PHONE = getproduct_no(j)
            TM = datetime.datetime.now()

            h = {'TASK_ID':TASK_ID}
            param.append(h)
            i+=1
            j+=1
        sql = "INSERT INTO cdc_repl.BP_HF_RECORD_TB (CREATE_DATE, MODIFY_DATE, CREATE_USERID, MODIFY_USERID, TASK_ID, ONSTATE, INPERSON, UNLICENSED, EVALUATION, PROBLEM, HFRECORD, CREDITFLAG, SFYXGT, SFTJQW, KHYXQD, CZJC, MOBILE, TRADECODE) VALUES('20221024135843', NULL, NULL, NULL, :TASK_ID, '9', NULL, '否', '不需要', '不反感来电', '202210211859463000324060782022102118594630003240607820221021185946300032406078', NULL, '否', '否', '弱', '已注册未授信', '18800000048', '3000320')"
        print(sql)
        cur.executemany(sql,param)
        db_conn.commit()
        end = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('结束时间：', end + '\n')



if __name__=='__main__':

    getParam()