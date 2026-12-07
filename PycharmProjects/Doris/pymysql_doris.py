import hashlib
import random
import threading
import time
import pymysql
import string
import datetime
# 连接数据库
conn = pymysql.connect(
    host='10.1.48.116',
    port=6030,
    user='variable_calculation',
    password='variable_calculation@123',
    db='variable_calculation.variable_analysis_doris',
    charset='utf8'
)
# 游标对象：用于执行查询和获取结果
cur = conn.cursor()


# 产品编号
def getpay_appl_id(n):
    num_start = ['134', '135', '136', '137', '138', '139', '150', '151', '152', '158', '159', '157', '182', '187',
              '188', '147', '130', '131', '132', '155', '156', '185', '186', '133', '153', '180', '189', '170',
                  '171', '173', '177', '175', '178', '176', '198', '148', '166', '146', '199']
    phone_start = random.choice(num_start)
    phone_end = ''.join(random.sample(string.digits, 8))
    phoneNumber = phone_start + phone_end
    return str(phoneNumber)


def getcust_id_no(j):
    cust_id_no = 1000001 + j
    return cust_id_no

#型号状态'0:生产进件 1:场景回溯 2:切片回溯'
def getproduct_type():
    # return random.choice([1,2])
    return random.choice([2])

def getmark():
    return random.choice([1])

def getcust_id_no_md5(j):
    cust_id_no = str(5002341995540540 + j).encode("utf8")
    str_md5 = hashlib.md5(cust_id_no).hexdigest()
    return str_md5

def getParam():
    global count, product_type
    j = 1
    count = 10
    pre_sql = "set workload_group ='bigdata_test';"
    cur.execute(pre_sql)
    i = 0
    lock = threading.Lock()
    with lock:
        while i < count:
            apply_id = getcust_id_no(j)
            sql = "INSERT INTO variable_calculation.variable_analysis_doris.tmp_zengcong_doris(load_time, apply_id, product_no, scene, username, cert_no, cert_type, mobile, company_name, company_code, source_ip, create_date, remote_ip, dev_id, loc_lat, loc_lng, location, country, province, city, district, street, house_number, business, imei, imsi, idfv, mac, cst_id_of_ptf, modify_date, service_flow_no, apply_amount, apply_rate, incr_data_date)VALUES('2024-11-19 15:45:32', '%s', '1001001000', '050401', '黄*', '5c0f6b6879b65d32a60e37084d3fccb4', '', '95f6b804093d0081459f2bf750940485', '重庆测试网商小贷有限公司', '87654321', '192.168.1.1', '2021-11-30 10:43:22', '11', '2332', '324', '432', '4234', '423', '324', '234', '234', '2344', '6756', '67', '879', '987', '0890', '098', '098', '-09', '-09', '45', '456', '2024-11-19');" % (
                apply_id)
            cur.execute(sql)
            conn.commit()
            i += 1
            j += 1
            start = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
            print("开始写入第%s条数据,当前时间：%s"%(i,start))
        end = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('结束时间：', end + '\n')
    # print('本轮脚本共插入数据：%s条'%(count*rec_num))

def main():
    # 创建线程列表
    threads = []

    # 创建多个线程
    for i in range(40):
        print(i)
        t = threading.Thread(target=getParam(), args=(i,))
        threads.append(t)
        t.start()  # 启动线程

    # 等待所有线程完成
    for t in threads:
        t.join()

    print("All workers finished")

if __name__=='__main__':
    main()


