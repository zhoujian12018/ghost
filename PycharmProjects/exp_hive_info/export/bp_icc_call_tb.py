import cx_Oracle,datetime,random
from export.test.person_name import create_name
db_conn = cx_Oracle.connect('system', 'system', '192.168.9.21:1521/orcl', encoding="UTF-8")
cur=db_conn.cursor()

# 创建人id
def getWKI_ID(n):
    WKI_ID = 3001500002 + n
    return WKI_ID

def getWKI_PRIID(n):
    WKI_PRIID = 3000990001 + n
    return WKI_PRIID
def getWKI_STATE():
    head = random.randint(0,9)
    return head

def getWKI_USER(n):
    rs = 300000001 + n
    gp = str(rs)
    return gp
def gettaskid(n):
    rs = 30001 + n
    gp = str(rs)
    return gp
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
            WKIID = getWKI_ID(j)
            h = {'TASK_ID':TASK_ID}
            i+=1
            j+=1
            param.append(h)

        sql = "INSERT INTO cdc_repl.BP_ICC_CALL_TB(CREATE_DATE, MODIFY_DATE, CREATE_USERID, MODIFY_USERID, SESSION_ID, TASK_ID, POST_POSITION, POST_USERNO, CALL_NUMBER, CONTACT_NAME, CALL_TIME, RESULTTEXT, HANGMSG, CALL_TIMELENGTH, RING_TIMELENGTH, TRADECODE, DISPLAYNUM, SEQNUM, THROUGH_TIME, HANG_TIME, EXTNO) VALUES('2022-10-25 17:08:35', '2022-10-25 17:08:35', '91201', NULL, 'x:/10164/20220518/175528-15818181043.wav', :TASK_ID, '审核一岗', '91201', '15818181043', '呼延惧', '2022-05-18 17:55:28', '1', 'send_bye', '8', '10', '3000120', '81156157', '165286772836627742361', '2022-05-18 17:55:38', '2022-05-18 17:55:46', '10164')"
        print(sql)
        cur.executemany(sql,param)
        db_conn.commit()
        end = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('结束时间：', end + '\n')



if __name__=='__main__':

    getParam()