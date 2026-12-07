import datetime

import pandas as pd
import pyarrow as pa
import pyarrow.parquet as pq


# 创建时间
def getcreate_date():
    time_now = datetime.datetime.now()
    time_info = (time_now + datetime.timedelta(days=0)).strftime('%Y-%m-%d %H:%M:%S')
    return time_info


load_time_list = []
risk_product_no_list = []
apply_id_list = []
md5_cert_no_list = []
sha256_cert_no_list = []
apply_no_list = []
create_date_list = []
create_user_list = []
data_dt_list = []
batch_no_list = []
serial_no_list = []
start_time_list = []
duration_list = []
end_time_list = []
member_no_list = []
cust_name_list = []
live_platform_list = []
live_score_list = []
live_result_list = []
error_msg_list = []
live_image_list = []
live_video_list = []
merchant_no_list = []
id_card_no_list = []
j = 0
rec_num = 20
for a in range(0, rec_num):  # 定义循环次数
    start = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
    print('开始时间：', start)
    i = 0
    count = 5000  # 每次插入数据条数
    while i < count:
        load_time = getcreate_date()
        risk_product_no = "8010110104"
        apply_id = "qq" + "%06d" % j
        apply_no = "%06d" % j
        md5_cert_no = "4775c772610f7570bd3f7720eb714d77"
        id_number_sha256 = 'f8f7e49309958e8056b69c9b228904f1408e91ead0312943f8b717929898cf' + str(80 + j)
        load_time_list.append(load_time)
        risk_product_no_list.append(risk_product_no)
        apply_id_list.append(apply_id)
        md5_cert_no_list.append(md5_cert_no)
        sha256_cert_no_list.append(id_number_sha256)
        create_user_list.append('1')
        data_dt_list.append('2024-06-13')
        batch_no_list.append('2')
        apply_no_list.append(apply_no)

        i += 1
        j += 1
data = {'load_time': load_time_list,
        'risk_product_no': risk_product_no_list,
        'apply_id': apply_id_list,
        'md5_cert_no': md5_cert_no_list,
        'sha256_cert_no': sha256_cert_no_list,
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
pq.write_table(table, 'example.parquet')
