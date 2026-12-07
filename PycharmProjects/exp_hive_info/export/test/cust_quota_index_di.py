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
crtf_md5_list = []
quota_apply_cnt_list = []
quota_apply_succ_cnt_list = []
quota_succ_limit_list = []
used_limit_list = []
available_limit_list = []
limit_used_rate_list = []
fst_quota_date_list = []
fst_quota_rate_list = []
fst_quota_apply_date_list = []
fst_quota_result_list = []

j = 0
rec_num = 6000
for a in range(0, rec_num):  # 定义循环次数
    start = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
    print('开始第{0}批数据写入文件，开始时间：{1}'.format(a+1,start))
    i = 0
    count = 5000  # 每次插入数据条数
    while i < count:
        load_time = getcreate_date()
        crtf_md5 = getMd5data("500234199404045471", j)
        load_time_list.append(load_time)
        crtf_md5_list.append(crtf_md5)
        quota_apply_cnt_list.append("1")
        quota_apply_succ_cnt_list.append("1")
        quota_succ_limit_list.append("[0,5]万")
        used_limit_list.append("[0,5]万")
        available_limit_list.append("[0,5]万")
        limit_used_rate_list.append("0%")
        fst_quota_date_list.append("2025-07-22 10:20:49")
        fst_quota_rate_list.append("16,18]%")
        fst_quota_apply_date_list.append("2025-07-16 10:20:48")
        fst_quota_result_list.append("通过")

        i += 1
        j += 1
data = {'load_time': load_time_list,
        'crtf_md5': crtf_md5_list,
        'quota_apply_cnt': quota_apply_cnt_list,
        'quota_apply_succ_cnt': quota_apply_succ_cnt_list,
        'quota_succ_limit': quota_succ_limit_list,
        'used_limit': used_limit_list,
        'available_limit': available_limit_list,
        'limit_used_rate': limit_used_rate_list,
        'fst_quota_date': fst_quota_date_list,
        'fst_quota_rate': fst_quota_rate_list,
        'fst_quota_apply_date': fst_quota_apply_date_list,
        'fst_quota_result': fst_quota_result_list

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
table = pa.Table.from_pandas(df)
pq.write_table(table, 'quota.parquet')
