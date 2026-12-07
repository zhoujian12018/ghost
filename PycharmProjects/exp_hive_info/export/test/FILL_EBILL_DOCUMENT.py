import cx_Oracle, datetime, random
from export.test.person_name import create_name

db_conn = cx_Oracle.connect('system', 'system', '192.168.9.103:1521/utfdb', encoding="UTF-8")
cur = db_conn.cursor()


# 创建人id
def getCREATE_ORDER_NO(n):
    CREATE_ORDER_NO = 9300000001 + n
    return str(CREATE_ORDER_NO)


def getCERTID(n):
    WKI_PRIID = 8100000001 + n
    return str(WKI_PRIID)


def getWKI_STATE():
    head = random.randint(0, 9)
    return head


def getWKI_USER(n):
    rs = 300000001 + n
    gp = str(rs)
    return gp


def gettaskid(n):
    rs = 10001 + n
    gp = str(rs)
    return gp


def getParam():
    global count, param
    j = 0
    rec_num = 3000
    for a in range(0, rec_num):  # 定义循环次数
        start = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('第{0}批数据开始时间：{1}'.format(a + 1, start))
        i = 0
        count = 10000  # 每次插入数据条数
        param = []
        param_buy_details = []
        while i < count:
            ID = 60000 + i
            CREATE_ORDER_NO = getCREATE_ORDER_NO(j)
            CERTID = getCERTID(j)
            h = {'CREATE_ORDER_NO': CREATE_ORDER_NO, 'CERTID': CERTID}
            h1 = {'ID': ID}
            param.append(h)
            param_buy_details.append(h1)
            i += 1
            j += 1
        sql = "INSERT INTO INTE.FILL_EBILL_DOCUMENT (CREATE_ORDER_NO, ISSUECOUNTRY, CERTTYPE, CERTID, REGDATE, IDEXPIRY, STATUS, CNIDREGCITY, MAINFLAG, MODIFY_DATE) VALUES(:CREATE_ORDER_NO, 'CHN', 'Ent04', :CERTID, '2023/11/02', '9999/12/31', '1', '230622', '1', '2023-11-02 10:04:25')"
        cur.executemany(sql, param)
        if a < 1:
            sql_bill_buy_details = "INSERT INTO BILL.BUY_DETAILS (ID, TASK_TYPE, BUY_TYPE, BUY_CONTRACT_ID, DRAFT_ID, BUYBIZ_TYPE, CENTRAL_BANKFLG, INNER_FLAG, SAME_CITY_FLAG, VIRTUAL_FLAG, PREVIOUS_HAND, PAYMENT_DATE, POSTPONE_DAYS, PAYMENT_DAYS, BAN_ENDRSMT_MK, RPD_OPEN_DT, RPD_DUE_DT, RPD_INTRATE, INTRST_RATE, PAYMENT_MATURITY, INTR_OFFSET, STTLM_MK, REQ_REMARK, RCV_REMARK, PAYMENT_BY_BUYER, PAY_AMOUNT, RISK_FEES, CREDIT_LINE_ID, CREDIT_LINE, APPLY_DATE, AOACCNINF_ACTNO, AOACCNINF_UBANK, DSCNT_PROPS_ROLE, DSCNT_PROPS_NAME, DSCNT_PROPS_CMONID, DSCNT_PROPS_ACTNO, DSCNT_PROPS_UBANK, DSCNT_PROPS_AGCY_UBANK, DSCNT_ROLE, DSCNT_CMONID, DSCNT_NAME, DSCNT_ACTNO, DSCNT_UBANK, CONTRACTNO, INVC_NB, BTCH_NO, CREDIT_LINE_STATUS, ACCEPT_STATUS, CHECK_STATUS, QUERY_ORDER, QUERY_CONTENT, QUERY_TYPE, CHECK_RESULT, CHECK_CONTENT, QUERY_CHECK_ID, FLAW_STATUS, DISAFFIRM_STATUS, RCV_PRXY_SGNTR, ACCOUNT_DATE, ACCOUNT_FLAG, ACTLOG_ID, ACCOUNT, ENDST_DATE, CANCEL_DATE, INTEREST_STATUS, CALC_STATUS, BUY_STATUS, SIG_MK, CM_STATUS, CM_ERR_PROCD, ECDS_PRC_MSG, TRF_REF, TRF_ID, SWT_BIZ_ID, ENTITY_REGSTAT, ENTITY_REG_ID, VALUE1, MISC, LAST_UPD_OPER_ID, LAST_UPD_TIME, STORAGE_FLAG, STORAGE_DTL_ID, EBANK_DRAFT_POOL_ID, LIMIT_EMPLOY_FLAG, CREDIT_SOCKET_APPROVE_STATUS, CREDIT_CMSQNO, DKCUST, DKACNA, DKACCT, BACKRECID, EMPLOY_METHOD, PAY_FLAG, PRICE_RATE_TIME, QUICK_DISCOUNT_FLAG, ERROR_MESSAGE, SUCC_CHANNEL_NO, BALANCE_METHOD, OUT_CHANNEL_MSG, CHANNEL_NOTICE_RESULT, CHANNEL_NOTICES, DRAFT_TYPE, REFERENCES_RATE, WARN_MESSAGE, BASE_RATE, MODIFY_DATE, PRO_TYPE, SIGN_FLAG, OFFLINE_FLAG, ACT_STATUS) VALUES(:ID, '00', '03', 36875, 77926, 'RM00', '0', '0', '0', '0', '五矿二十三冶建设集团有限公司', '20231031', 0, 1, 'EM00', NULL, NULL, 0, 0.0233, 0.42, NULL, 'SM00', NULL, NULL, 0, 6548.58, 0, 0, 0, '20231030', '4564564564645657', '313651099999', 'RC01', '五矿二十三冶建设集团有限公司', '18376434-4', '4564564564645657', '313651099999', NULL, NULL, NULL, '重庆富民银行股份有限公司', '0', '323653010015', NULL, NULL, NULL, '1', '0', '0', 0, NULL, NULL, NULL, NULL, 0, '0', '0', 'PS01', '20231030', '2', 0, NULL, '20231030', NULL, '1', '0', '90', 'SU00', '02', '00000000', '处理成功!', '908290099998', '00487099', 337649, NULL, 0, NULL, NULL, NULL, '20231030143326', NULL, NULL, NULL, '1', NULL, NULL, NULL, NULL, NULL, NULL, '1', '3', '20231030143223', '1', '支付划款发送成功', '00000', '0', NULL, NULL, 1, '1', 0.0233, '该笔业务发生时已达所有企业当日贴现预警线[20000000]', 0.02, TIMESTAMP '2023-11-02 19:38:29.000000', '1', NULL, NULL, '00')"
            cur.executemany(sql_bill_buy_details, param_buy_details)
        db_conn.commit()
        end = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('结束时间：{0}\n'.format(end))


if __name__ == '__main__':
    getParam()
