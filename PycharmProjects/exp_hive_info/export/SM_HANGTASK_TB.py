import cx_Oracle,datetime,random
from export.test.person_name import create_name
db_conn = cx_Oracle.connect('system', 'system', '192.168.9.103:1521/utfdb', encoding="UTF-8")
cur=db_conn.cursor()

# 创建人id
def getWKI_ID(n):
    WKI_ID = 2000000001 + n
    return WKI_ID

def getWKI_PRIID(n):
    WKI_PRIID = 2000990001 + n
    return WKI_PRIID
def getWKI_STATE():
    head = random.randint(0,9)
    return head

def getWKI_USER(n):
    rs = 200000001 + n
    gp = str(rs)
    return gp
def gettaskid(n):
    rs = 10001 + n
    gp = str(rs)
    return gp
def getParam():
    global count, param
    j = 0
    rec_num = 10
    for a in range(0, rec_num):  # 定义循环次数
        start = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('开始时间：',start)
        i = 0
        count = 10000#每次插入数据条数
        param = []
        while i < count:
            TASK_ID = gettaskid(j)
            WKIID = getWKI_ID(j)
            h = {'TASK_ID':TASK_ID}
            param.append(h)
            i+=1
            j+=1
        # sql = "INSERT INTO cdc_repl.SM_HANGTASK_TB (TASK_ID, SUB_TASKID, FLOW_ID, WKIID, TRADECODE, TRADENAME, BRNO, SUSPEND_UDERID, SUSPEND_TIME, HANG_REASON, USERNAME, CARDNO) VALUES(:TASK_ID, NULL, '651679', :WKIID, '300008', '申请额度初审', '000000', '50025', '2022-01-30 20:08:40', '资料贷后审核挂起', '羊雅的', '450126198711116798')"
        sql_E_BATCH_TRAN_INFO = "INSERT INTO INTE.E_BATCH_TRAN_INFO(BATCH_SN, CUST_TYPE, CUST_NO, USER_NO, ACCT, SUM_NUM, SUM_AMT, REMARK, SHOULD_FEE, REAL_FEE, TRAN_DATE, TRAN_TIME, DEAL_DATE, DEAL_TIME, SEND_FILE, RCV_FILE, TRAN_RSP_CODE, TRAN_RSP_MSG, TRAN_STATE, APROV_SN, CHAN_NO, AUTH_TYPE, TRAN_TYPE, TRAN_IP, BATCH_NO, ACCT_NAME, SOURCE_FILE, REQUEST_NO, ORDER_NO, RESPONSE_STATUS, RESEND_FLAG, MODIFY_DATE, CSV_PATH, TRAN_MAC, SUBMIT_DATE)VALUES('ECT20180505100289786', 'E', :TASK_ID, '10075', NULL, 20, 2100, NULL, 0, 0, '2018-05-05', '17:19:39', NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL, NULL, '1', 'localhost', '1525511983729', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)"
        cur.executemany(sql_E_BATCH_TRAN_INFO,param)
        db_conn.commit()
        end = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('结束时间：', end + '\n')



if __name__=='__main__':

    getParam()