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
    db='datagateway',
    charset='utf8'
)
# 游标对象：用于执行查询和获取结果
cur = conn.cursor()

# 网关sn
def getSn(n):
    snCount = 1009000001 + n
    return "%d" %(int(snCount))


def getHguId(n):
    head = "CIOT"
    macHead = 'CWMM'
    macCount = 70000001 + n
    HguId = head + '-' + macHead + str(macCount)
    return HguId


# 网关mac(mac1：rms、bms使用mac，Mac：飞思达、异网使用mac)
def getMac(n):
    macCount = 900000001 + n
    return macCount


# 获取gateWayPassword
def getGatewayPassword(n):
    rs = 200005001 + n
    gp = str(rs)
    return gp



# 网关区域
def getAreaCode():
    choice = [1101, 1103, 1104, 1105, 1106, 1107, 1208, 1209,
              1210, 1211, 1212, 1213, 1214, 1315, 1316, 1317, 1318, 1380, 1419, 1422, 1423, 1424, 1425, 1426, 1527,
              1528, 1529, 1530, 1531, 1532, 1576, 1632, 1633, 1634, 1635, 1636, 1637, 1677, 1678, 1738, 1740, 1741,
              1742, 1743, 1744, 1842, 1843, 1844, 1845, 1946, 1948, 1949, 2050, 2051, 2052, 2053, 2054, 2055, 2056,
              2157, 2158, 2159, 2160, 2161, 2175, 2262, 2263, 2264, 2265, 2266, 2267, 2268, 2269, 2370, 2371, 2372,
              2373, 2374, 2379]
    return random.choice(choice)


# 宽带账号
def getAdslAccount(n):
    num_start = ['134', '135', '136', '137', '138', '139', '150', '151', '152', '158', '159', '157', '182', '187',
              '188', '147', '130', '131', '132', '155', '156', '185', '186', '133', '153', '180', '189', '170',
                  '171', '173', '177', '175', '178', '176', '198', '148', '166', '146', '199']
    phone_start = random.choice(num_start)
    phone_end = ''.join(random.sample(string.digits, 8))
    phoneNumber = phone_start + phone_end
    return str(phoneNumber)


# 获取异网手机号码
def getelphoneNumber():
    num_start = ['134', '135', '136', '137', '138', '139', '150', '151', '152', '158', '159', '157', '182', '187',
                 '188', '147', '130', '131', '132', '155', '156', '185', '186', '133', '153', '180', '189', '170',
                 '171', '173', '177', '175', '178', '176', '198', '148', '166', '146', '199']
    phone_start = random.choice(num_start)
    phone_end = ''.join(random.sample(string.digits, 8))
    phoneNumber = phone_start + phone_end
    return str(phoneNumber)


# 工单执行时间
def getExecuteTime():
    time_now = datetime.datetime.now()
    time_info = time_now.strftime('%Y-%m-%d %H:%M:%S')
    return time_info


# 绑定时间
def getBindTime():
    time_now = datetime.datetime.now()
    time_info = time_now.strftime('%Y-%m-%d %H:%M:%S')
    return time_info

def getis_remote():
    return random.choice([1,0])

def getParam():
    j = 0
    for a in range(0,1):

        i = 0
        count = 10000
        param = []
        while i < count:
            id = int(j+1)
            create_userid = getMac(j)
            modify_userid = getMac(j)
            api_type = 'http'
            api_mehtod = 'POST'
            api_mehtod_comment = 'methos'
            modify_date = getBindTime()
            create_date = getBindTime()
            biz_no = getGatewayPassword(i)
            merchant_no = getelphoneNumber()
            channel_no = getelphoneNumber()
            scene_no = getAdslAccount(j)
            productno = getAdslAccount(j)
            is_remote = getis_remote()
            invokestatus = str(getis_remote())
            callstatus = str(getis_remote())
            is_remote_hit = getis_remote()
            findstatus = str(getis_remote())
            execution_time=int(time.time())
            query_type ='线上查询'
            apply_id = str(id)
            original_data_id = str(id)
            data_id = str(id)
            consumer_ip = getAdslAccount(j)
            file_no = getAdslAccount(j)
            is_test_counter = random.choice(['Y','N'])
            i += 1
            j += 1
            sql ="INSERT INTO risk_extinfo.risk_apply_center_info_1 (id, product_no, scene, client_flow_no, service_flow_no, request, ext_info, file_ext_info, create_date, modify_date, create_user_id, modify_user_id) VALUES(20, '8010110067', '010401', '1000018', '1000018', '{\"sex\": \"M\", \"uid\": \"3000001003818640\", \"email\": \"991826094@qq.com\", \"scene\": \"060401\", \"acctNo\": \"\", \"fileNo\": \"PlU510392580840673280\", \"idType\": \"IT01\", \"mobile\": \"15004620642\", \"applyId\": \"160220201109195500000076\", \"sceneNo\": \"DPRI1904100530100001\", \"employer\": \"55676333343\", \"idNumber\": \"622826197901015140\", \"industry\": \"\", \"marriage\": \"0\", \"platform\": \"IOS\", \"qqNumber\": \"991826094\", \"riskDate\": \"2020-11-09 09:57:57\", \"sourceIp\": \"10.1.48.16\", \"userName\": \"周建4\", \"education\": \"3\", \"houseInfo\": {\"housePrice\": \"null\", \"houseLoanMonthlyPay\": \"null\"}, \"hukouArea\": \"芦淞1\", \"hukouCity\": \"株洲1\", \"productNo\": \"8010110079\", \"cardNumber\": \"6228480310573786715\", \"contactList\": [{\"name\": \"杨再莲\", \"mobile\": \"13786346586\", \"relation\": \"3\"}], \"idValidDate\": \"2078-12-13\", \"carOwnerInfo\": {\"vin\": \"132gt68io907\", \"color\": \"黄色\", \"price\": \"158000.00\", \"saleId\": 0, \"buyDate\": \"2018-12-13\", \"carMiles\": 0, \"carUsage\": \"1\", \"engineNo\": \"1328966\", \"carLicense\": \"F34545\", \"driverLicense\": \"行驶征信息\", \"carBrandAndModel\": \"马自达  马自达CX-4  2018款 2.0L 自动两驱蓝天活力版\", \"carFinanceInfoList\": []}, \"clientFlowNo\": \"160220201109195500000076\", \"employerArea\": \"芦淞3\", \"employerCity\": \"株洲3\", \"employerName\": \"湖南观澜视觉展示有限责任公司\", \"employerType\": \"测试\", \"positionType\": \"01\", \"residentArea\": \"芦淞2\", \"residentCity\": \"株洲2\", \"authContactNo\": \"contrac2038031314201502760270000\", \"hukouProvince\": \" 湖南1\", \"productBaseNo\": \"8010110079\", \"serviceFlowNo\": \"510392596452843612640\", \"socialIdentity\": \"\", \"fingerprintMark\": \"\", \"hukouDetailAddr\": \"\", \"recommendedRate\": \"2.300000\", \"applyChannelType\": \"\", \"employerProvince\": \"湖南3\", \"hasDriverLicense\": \"Y\", \"housingCondition\": \"好\", \"residentProvince\": \"湖南2\", \"sourceOfCustomer\": \"\", \"recommendedAmount\": 110000, \"employerDetailAddr\": \"湖南株洲芦淞湖南省株洲市芦淞区白关镇宋家湾村玉堂坡组26号7\", \"residentDetailAddr\": \"\"}', '{\"carLoan\": \"26000.15\", \"periods\": \"24\", \"amortize\": \"2656\", \"carOutput\": \"1.8l\", \"vehicleAge\": \"3\", \"downPayment\": \"13200.85\", \"transferTimes\": \"1\", \"balancePayment\": \"26.33\", \"valuationPrice\": \"3\", \"vehicleMileage\": \"80000\", \"downPaymentRatio\": \"22\", \"evaluationInstitution\": \"30000\"}', '{\"idcard\": \"\", \"facephoto\": \"\", \"buslicense\": \"\", \"creditauth\": \"\", \"policyinfo\": \"\", \"businessCert\": \"\"}', '2024-12-31 14:39:31', '2025-02-26 09:05:03', 3, NULL);"%(id,create_date,create_userid,modify_date,modify_userid,api_type,api_mehtod,api_mehtod_comment,biz_no,merchant_no,channel_no,productno,scene_no,is_remote,invokestatus,callstatus,is_remote_hit, findstatus,execution_time, original_data_id, data_id, apply_id, query_type, consumer_ip, file_no,is_test_counter)
            cur.execute(sql)
            conn.commit()
        # 关闭指针，并释放资源
    cur.close()
        # 关闭数据库连接，并释放资源
    conn.close()

if __name__=='__main__':
    start = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
    print(start)
    getParam()
    end = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
    print(end)

