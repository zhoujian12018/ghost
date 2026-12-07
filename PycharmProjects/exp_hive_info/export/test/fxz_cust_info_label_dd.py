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
cust_id_no_list = []
last_name_list = []
tel_no_list = []
member_no_list = []
last_mnth_fxz_list = []
lst_rght_intr_level_list = []
cur_mnth_fxz_list = []
cm_rght_intr_level_list = []
birthday_date_list = []
is_sign_rights_list = []
is_use_rights_list = []
is_wechat_add_list = []
user_name_list = []

j = 0
rec_num = 1
for a in range(0, rec_num):  # 定义循环次数
    start = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
    print('开始第{0}批数据写入文件，开始时间：{1}'.format(a + 1, start))
    i = 0
    count = 12  # 每次插入数据条数
    while i < count:
        load_time = getcreate_date()
        cust_id_no = "500234199404045471"
        last_name = first_name()
        tel_no = gettel_no(j)
        member_no = "88000000001"
        last_mnth_fxz = 358882
        lst_rght_intr_level = "4"
        cur_mnth_fxz = 359666
        cm_rght_intr_level = "5"
        birthday = "1994-03"
        is_sign_rights = random.choice(["是", "否"])
        is_use_rights = random.choice(["是", "否"])
        is_wechat_add = random.choice(["是", "否"])
        user_name = random.choice(["富民财富富顾问-元宝", "Fumin"])
        load_time_list.append(load_time)
        cust_id_no_list.append(cust_id_no)
        last_name_list.append(last_name)
        tel_no_list.append(tel_no)
        member_no_list.append(member_no)
        last_mnth_fxz_list.append(last_mnth_fxz)
        lst_rght_intr_level_list.append(lst_rght_intr_level)
        cur_mnth_fxz_list.append(cur_mnth_fxz)
        cm_rght_intr_level_list.append(cm_rght_intr_level)
        birthday_date_list.append(birthday)
        is_sign_rights_list.append(is_sign_rights)
        is_use_rights_list.append(is_use_rights)
        is_wechat_add_list.append(is_wechat_add)
        user_name_list.append(user_name)

        i += 1
        j += 1
data = {'load_time': load_time_list,
        'cust_id_no': cust_id_no_list,
        'last_name': last_name_list,
        'tel_no': tel_no_list,
        'member_no': member_no_list,
        'last_mnth_fxz': last_mnth_fxz_list,
        'lst_rght_intr_level': lst_rght_intr_level_list,
        'cur_mnth_fxz': cur_mnth_fxz_list,
        'cm_rght_intr_level': cm_rght_intr_level_list,
        'birthday': birthday_date_list,
        'is_sign_rights': is_sign_rights_list,
        'is_use_rights': is_use_rights_list,
        'is_wechat_add': is_wechat_add_list,
        'user_name': user_name_list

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
df['last_mnth_fxz'] = df['last_mnth_fxz'].astype('int32')
df['cur_mnth_fxz'] = df['cur_mnth_fxz'].astype('int32')

table = pa.Table.from_pandas(df)
pq.write_table(table, 'fxz_cust_info_label_dd1.parquet')
