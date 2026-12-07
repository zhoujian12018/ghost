import datetime
import hashlib

import pandas as pd
import pyarrow as pa
import pyarrow.parquet as pq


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


load_time_list = []
cert_no_md5_list = []
member_no_list = []
sex_list = []
age_list = []
cert_province_list = []
frst_regst_src_chann_name_list = []
is_mbl_bank_register_list = []
cust_hist_hghs_lblt_level_list = []
cust_hq_lblt_level_list = []
cust_lblt_member_level_list = []
lst_mobile_bank_regst_date_list = []
lst_prd_clear_date_list = []
lst_open_date_list = []
is_fst_acct_list = []
lst_fst_acc_open_date_list = []
j = 0
rec_num = 200
for a in range(0, rec_num):  # 定义循环次数
    start = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
    print('开始第{0}批数据写入文件，开始时间：{1}'.format(a+1,start))
    i = 0
    count = 5000  # 每次插入数据条数
    while i < count:
        load_time = getcreate_date()
        cert_no_md5 = getMd5data("500234199404045471", j)
        member_no = "10000001"
        sex = "男"
        age = 31
        cert_province = "重庆市"
        frst_regst_src_chann_name = "1"
        is_mbl_bank_register = "1"
        cust_hist_hghs_lblt_level = "1"
        cust_hq_lblt_level = "1"
        cust_lblt_member_level = "1"
        lst_mobile_bank_regst_date = "2025-07-22"
        lst_prd_clear_date = "2025-07-22"
        lst_open_date = "2025-07-22"
        is_fst_acct = "Y"
        lst_fst_acc_open_date = "2025-07-22"

        load_time_list.append(load_time)
        cert_no_md5_list.append(cert_no_md5)
        member_no_list.append(member_no)
        sex_list.append(sex)
        age_list.append(age)
        cert_province_list.append(cert_province)
        frst_regst_src_chann_name_list.append(frst_regst_src_chann_name)
        is_mbl_bank_register_list.append(is_mbl_bank_register)
        cust_hist_hghs_lblt_level_list.append(cust_hist_hghs_lblt_level)
        cust_hq_lblt_level_list.append(cust_hq_lblt_level)
        cust_lblt_member_level_list.append(cust_lblt_member_level)
        lst_mobile_bank_regst_date_list.append(lst_mobile_bank_regst_date)
        lst_prd_clear_date_list.append(lst_prd_clear_date)
        lst_open_date_list.append(lst_open_date)
        is_fst_acct_list.append(is_fst_acct)
        lst_fst_acc_open_date_list.append(lst_fst_acc_open_date)

        i += 1
        j += 1
data = {'load_time': load_time_list,
        'cert_no_md5': cert_no_md5_list,
        'member_no': member_no_list,
        'sex': sex_list,
        'age': age_list,
        'cert_province': cert_province_list,
        'frst_regst_src_chann_name': frst_regst_src_chann_name_list,
        'is_mbl_bank_register': is_mbl_bank_register_list,
        'cust_hist_hghs_lblt_level': cust_hist_hghs_lblt_level_list,
        'cust_hq_lblt_level': cust_hq_lblt_level_list,
        'cust_lblt_member_level': cust_lblt_member_level_list,
        'lst_mobile_bank_regst_date': lst_mobile_bank_regst_date_list,
        'lst_prd_clear_date': lst_prd_clear_date_list,
        'lst_open_date': lst_open_date_list,
        'is_fst_acct': is_fst_acct_list,
        'lst_fst_acc_open_date': lst_fst_acc_open_date_list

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
df['age'] = df['age'].astype('int32')
table = pa.Table.from_pandas(df)
pq.write_table(table, 'example.parquet')
