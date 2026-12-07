import random
import time
import pymysql
import string
import datetime
# 连接数据库
conn = pymysql.connect(
    host='10.1.48.78',
    port=3306,
    user='root',
    password='Fmyh@2021',
    db='risk_var_recall',
    charset='utf8'
)
# 游标对象：用于执行查询和获取结果
cur = conn.cursor()

# 创建人id
def getcreate_user_id(n):
    snCount = 1000000001 + n
    return "%d" %(int(snCount))

#进件流水号
def getapply_id(n):
    head = "CIOT"
    macCount = 70000001 + n
    HguId = head + '-'  + str(macCount)
    return HguId

#修改人id
def getmodify_user_id(n):
    macCount = 100000001 + n
    return macCount

#场景编号
def getscene(n):
    rs = 1000001 + n
    gp = 'scene' + str(rs)
    return gp


# 批次号
def getbatch_no(n):
    rs = 100000001 + n
    gp = str(rs)
    return gp

#风控系统内部生成的唯一编号
def getservice_flow_no(n):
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

# 证件号码
def getid_number(n):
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
    time_info = (time_now + datetime.timedelta(days=-0)).strftime('%Y-%m-%d %H:%M:%S')
    return time_info


# 修改时间
def getmodify_date():
    time_now = datetime.datetime.now()
    time_info = time_now.strftime('%Y-%m-%d %H:%M:%S')
    return time_info

#评分时间
def getscore_date():
    time_now = datetime.datetime.now()
    time_info = time_now.strftime('%Y-%m-%d %H:%M:%S')
    return time_info

#型号状态'0:生产进件 1:场景回溯 2:切片回溯'
def getmodel_status():
    return random.choice([1,0,2])

#状态
def getstatus():
    return random.choice([1, 0, 2])

#变量名
def getvariable_name(n):
    head = 'param_' + str(n)
    return head

#变量值
def getvariable_value(n):
    head = 'value_' + str(n)
    return head

#产品名称
def getproduct_name(n):
    head = 'product_' + str(n)
    return head

#产品名称
def getmodel_no(n):
    head = 'model_' + str(n)
    return head

def getParam():
    global count
    # sql = 'select max(id) from risk_var_recall.risk_model_score_variable_temp;' #查询自增id
    # cur.execute(sql)
    # j = cur.fetchone()[0]
    j = 0
    rec_num = 1
    for a in range(0, rec_num):  # 定义循环次数
        start = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('开始时间：',start)
        i = 0
        count = 600 #每次插入数据条数
        param = []
        while i < count:
            id_info = int(j+1)
            batch_no = getbatch_no(j)
            service_flow_no = getservice_flow_no(j)
            apply_id = getapply_id(j)
            scene = getscene(j)
            product_no = getproduct_no(j)
            product_name = getproduct_name(j)
            id_number = getid_number(j)
            model_no = getmodel_no(j)
            model_status = getmodel_status()
            status = getstatus()
            variable_name = getvariable_name(j)
            variable_value = getvariable_value(j)
            score_date = getscore_date()
            create_date = getcreate_date()
            modify_date = getmodify_date()
            create_user_id = getcreate_user_id(j)
            modify_user_id = getmodify_user_id(j)
            h = (batch_no,service_flow_no,apply_id,scene,product_no,product_name,id_number,model_no,model_status,status,variable_name,variable_value,score_date,create_date,modify_date,create_user_id,modify_user_id)
            i += 1
            j += 1
            param.append(h)
        print("开始插入第%s批数据,网关条数为：%s" % (a + 1, count))
        sql = "INSERT INTO risk_model_score_variable_temp (batch_no,service_flow_no,apply_id,scene,product_no,product_name,id_number,model_no,model_status,status,variable_name,variable_value,score_date,create_date,modify_date,create_user_id,modify_user_id) VALUES (%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s) "
        cur.executemany(sql, param)
        sql_update = "update risk_model_score_variable_temp set batch_no='2' where id = %d" % (j)
        print("更新id为{0}的数据".format(j))
        cur.execute(sql_update)
        sql_del = "delete from risk_model_score_variable_temp where id = %d" % (j)
        print("删除id为{0}的数据".format(j))
        cur.execute(sql_del)
        conn.commit()
        end = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('结束时间：', end + '\n')
        time.sleep(1)
    print('本轮脚本共插入数据：%s条, update数据：%s条, delete数据：%s条'%(count*rec_num,rec_num,rec_num))



if __name__=='__main__':

    getParam()


