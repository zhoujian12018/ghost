import datetime
import hashlib
import random
import string

import pandas as pd
import pyarrow as pa
import pyarrow.parquet as pq
from export.test.person_name import first_name


# 创建时间
def getcreate_date():
    time_now = datetime.datetime.now()
    time_info = (time_now + datetime.timedelta(days=0)).strftime('%Y-%m-%d %H:%M:%S')
    return time_info


# 根据输入参数取MD5
def getMd5data(data, n):
    try:
        data_incre = int(data) + n
        data = str(data_incre).encode("utf8")
        b = hashlib.md5(data).hexdigest()
        return b
    except Exception as e:
        print(e)


def gettel_no(n):
    num_start = ['134', '135', '136', '137', '138', '139', '150', '151', '152', '158', '159', '157', '182', '187',
                 '188', '147', '130', '131', '132', '155', '156', '185', '186', '133', '153', '180', '189', '170',
                 '171', '173', '177', '175', '178', '176', '198', '148', '166', '146', '199']
    phone_start = random.choice(num_start)
    phone_end = ''.join(random.sample(string.digits, 8))
    phoneNumber = phone_start + phone_end
    return str(phoneNumber)


load_time_list = []
staff_cert_no_list = []
staff_name_list = []
staff_id_list = []
staff_department_list = []


j = 0
rec_num = 1
for a in range(0, rec_num):  # 定义循环次数
    start = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
    print('开始第{0}批数据写入文件，开始时间：{1}'.format(a + 1, start))
    i = 0
    count = 5000  # 每次插入数据条数
    while i < count:
        load_time = getcreate_date()
        staff_cert_no = str(500234199404045471 + j)
        staff_name = first_name()
        staff_id = gettel_no(j)
        staff_department = "研发部"
        load_time_list.append(load_time)
        staff_cert_no_list.append(staff_cert_no)
        staff_name_list.append(staff_name)
        staff_id_list.append(staff_id)
        staff_department_list.append(staff_department)
        i += 1
        j += 1
data = {'load_time': load_time_list,
        'staff_cert_no': staff_cert_no_list,
        'staff_name': staff_name_list,
        'staff_id': staff_id_list,
        'staff_department': staff_department_list
        }
# data = {
#     'apply_id': apply_id_list,
#     'apply_no': apply_no_list,
#     'id_number_md5': md5_cert_no_list,
#     'mobile_md5': md5_cert_no_list,
#     'product_no': risk_product_no_list,
#     'create_date': load_time_list,
#     'create_user': create_user_list,
#     'creditflag': create_user_list,
#     'loan_bal': create_user_list,
#     'id_number_sha256': sha256_cert_no_list,
#     'data_dt': data_dt_list,
#     'batch_no': batch_no_list
# }
# quota_apply_cust_mapping_dd = 'quota_apply_cust_mapping_dd.parquet'
# ls_srfc_jb_mpc_idlist_hs = 'ls_srfc_jb_mpc_idlist_hs.parquet'
df = pd.DataFrame(data)
# df['last_mnth_fxz'] = df['last_mnth_fxz'].astype('int32')
# df['cur_mnth_fxz'] = df['cur_mnth_fxz'].astype('int32')

table = pa.Table.from_pandas(df)
pq.write_table(table, 'sp_customdb_hymd_f.parquet')
