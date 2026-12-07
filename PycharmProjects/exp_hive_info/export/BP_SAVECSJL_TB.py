import cx_Oracle,datetime,random,string
import hashlib
import json
from export.test.person_name import create_name
db_conn = cx_Oracle.connect('system', 'system', '192.168.9.21:1521/orcl', encoding="UTF-8")
cur=db_conn.cursor()

# 创建人id
def getWKI_ID(n):
    WKI_ID = 2000000001 + n
    return str(WKI_ID)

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
    rs = 2000000 + n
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
            WKI_ID = getWKI_ID(j)
            js = '{"callState":"-未接通/挂机"}'
            h = {'WKI_ID':WKI_ID,'js':js}
            param.append(h)
            i+=1
            j+=1
        sql = 'INSERT INTO cdc_repl.BP_SAVECSJL_TB (TRADECODE, WORKITEM_ID, NAME,"PATH", VALUE, OPRE_TIME)' + " VALUES('300034', :WKI_ID, 'CSJL', 'ROOT/BODY/PRIVATE/ACT/SH1', :js, NULL)"
        print(sql)
        cur.executemany(sql,param)
        db_conn.commit()
        end = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('结束时间：', end + '\n')



if __name__=='__main__':

    getParam()