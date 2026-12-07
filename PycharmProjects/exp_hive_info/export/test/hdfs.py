from export.test.person_name import create_name
import random,string,datetime
def getcust_id_no(n):
    head = 500107199206011637 + n
    return head

def getelphoneNumber():
    num_start = ['134', '135', '136', '137', '138', '139', '150', '151', '152', '158', '159', '157', '182', '187',
                 '188', '147', '130', '131', '132', '155', '156', '185', '186', '133', '153', '180', '189', '170',
                 '171', '173', '177', '175', '178', '176', '198', '148', '166', '146', '199']
    phone_start = random.choice(num_start)
    phone_end = ''.join(random.sample(string.digits, 8))
    phoneNumber = phone_start + phone_end
    return phoneNumber

j = 1
for a in range(36):
    start = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
    print('开始时间：', start)
    with open('./loan_cust_info_d_hist_test/loan_cust_info_d_hist_test' + str(a+1) + '.txt','w',encoding='utf-8') as f:
        count = 500000  # 每次插入数据条数
        i = 0
        while i < count:
            load_time = datetime.datetime.now()
            load_time = load_time.strftime('%Y-%m-%d %H:%M:%S')
            cust_name = create_name()
            cust_id_no = getcust_id_no(j)
            telphoneNumber = getelphoneNumber()
            head = '%s\001%s\001%s\001%s\n'%(load_time,cust_id_no,cust_name,telphoneNumber)
            f.write(head)
            i+=1
            j+=1

        f.close()
    end = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
    print('结束：', end)