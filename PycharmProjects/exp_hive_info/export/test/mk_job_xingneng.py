import random
import time
import pymysql
import string
import datetime
import hashlib
from export.test.person_name import create_name

# 连接数据库
conn = pymysql.connect(
    host='10.1.77.38',
    port=3306,
    user='root',
    password='Cqm4ycPb',
    db='fmrealtimedb',
    charset='utf8'
)
# conn = pymysql.connect(
#     host='10.1.48.203',
#     port=3306,
#     user='root',
#     password='Jtv4NE1l',
#     db='pbs',
#     charset='utf8'
# )
# 游标对象：用于执行查询和获取结果
cur = conn.cursor()


# 创建人id
def georder_id(n):
    snCount = 56000001 + n
    return "%s" % (str(snCount))


# 进件流水号
def getmerchant_no(n):
    head = "CIOT"
    macCount = 560001 + n
    HguId = head + '-' + str(macCount)
    return HguId


# 修改人id
def getmerchant_order_no(n):
    macCount = str(560000001 + n)
    return macCount


# 场景编号
def getchannel_order_code(n):
    rs = 56001 + n
    gp = 'scene' + str(rs)
    return gp


def getuser_id(n):
    macCount = 10000001 + n
    return str(macCount)


# 批次号
def getcustomer_id(n):
    rs = 60000000 + n
    gp = str(rs)
    return gp


# 风控系统内部生成的唯一编号
def getpartner_id(n):
    rs = 30000000001 + n
    gp = str(rs)
    return gp


def getinvite_partner_id(n):
    rs = 5600001 + n
    gp = 'invite_partner' + str(rs)
    return gp


def getincrePhone(n):
    tel = 15811006004 + n
    return str(tel)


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
    cust_id_no = 500234199415040471 + j
    return cust_id_no


# 型号状态'0:生产进件 1:场景回溯 2:切片回溯'
def getproduct_type():
    # return random.choice([1,2])
    return random.choice([2])


def getmark():
    return random.choice([1])


def getcust_id_no_md5(j):
    cust_id_no = str(500234199415040471 + j).encode("utf8")
    str_md5 = hashlib.md5(cust_id_no).hexdigest()
    return str_md5


def getreach_channel():
    return random.choice([])


def getrequest_id(n):
    request_id = 700000001 + n
    return str(request_id)


def getgroup_num(n):
    group_num = 90000001 + n
    return str(group_num)


def geterror_code():
    return random.choice(['000001', '000000', '999995'])


# 根据输入参数取MD5
def getMd5data(data, n):
    try:
        data_incre = int(data) + n
        data = str(data_incre).encode("utf8")
        b = hashlib.md5(data).hexdigest()
        return b
    except Exception as e:
        print(e)


# 随机生成本年度时间（）
def generate_random_datetime_within_current_year():
    # 获取当前时间
    now = datetime.datetime.now()
    current_year = now.year

    # 定义本年度的第一天
    start_of_year = datetime.datetime(current_year, 1, 1)

    # 计算从年初到当前时间的总秒数
    total_seconds = int((now - start_of_year).total_seconds())

    # 随机选择一个秒数偏移量
    random_seconds = random.randint(0, total_seconds)

    # 生成随机日期时间
    random_datetime = start_of_year + datetime.timedelta(seconds=random_seconds)

    return random_datetime.strftime("%Y-%m-%d %H:%M:%S")


def getParam():
    global count, product_type, svc_id, param_tmk_job_with_wx_crop, param_hive_cust_loan_index_dd, param_hive_cust_quota_index_dd
    j = 0

    rec_num = 6000
    for a in range(0, rec_num):  # 定义循环次数
        end = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('开始时间：', end + '\n')
        param_tmk_job_with_wx_crop = []
        param_hive_cust_loan_index_dd = []
        param_hive_cust_quota_index_dd = []
        k = 0
        while k < 5000:
            mt_cust_id = getcust_id_no(j)
            mt_cust_name = "周建"
            id_card_md5 = getcust_id_no_md5(j)
            crtf_md5 = id_card_md5
            batch_id = getcustomer_id(j)
            job_id = getuser_id(j)
            plan_id = getpartner_id(j)
            sale_id = random.choice(
                ['1','2','3','4','5','6','7','8','9','10','11','12','13','14','15','16','17','18','19','20','21','22','23','24','25','26','27','28','29','30','31','32','33','34','35','36','37','38','39','40','41','42','43','44','45','46','47','48','49','50','51','52','53','54','55','56','57','58','59','60','61','62','63','64','65','66','67','68','69','70','71','72','73','74','75','76','77','78','79','80','81','82','83','84','85','86','87','88','89','90','91','92','93','94','95','96','97','98','99','100','101','102','103','104','105','106','107','108','109','110','111','112','113','114','115','116','117','118','119','120','121','122','123','124','125','126','127','128','129','130','131','132','133','134','135','136','137','138','139','140','141','142','143','144','145','146','147','148','149','150','151','152','153','154','155','156','157','158','159','160','161','162','163','164','165','166','167','168','169','170','171','172','173','174','175','176','177','178','179','180','181','182','183','184','185','186','187','188','189','190','191','192','193','194','195','196','197','198','199','200','201','202','203','204','205','206','207','208','209','210','211','212','213','214','215','216','217','218','219','220','221','222','223','224','225','226','227','228','229','230','231','232','233','234','235','236','237','238','239','240','241','242','243','244','245','246','247','248','249','250','251','252','253','254','255','256','257','258','259','260','261','262','263','264','265','266','267','268','269','270','271','272','273','274','275','276','277','278','279','280','281','282','283','284','285','286','287','288','289','290','291','292','293','294','295','296','297','298','299','300','301','302','303','304','305','306','307','308','309','310','311','312','313','314','315','316','317','318','319','320','321','322','323','324','325','326','327','328','329','330','331','332','333','334','335','336','337','338','339','340','341','342','343','344','345','346','347','348','349','350','351','352','353','354','355','356','357','358','359','360','361','362','363','364','365','366','367','368','369','370','371','372','373','374','375','376','377','378','379','380','381','382','383','384','385','386','387','388','389','390','391','392','393','394','395','396','397','398','399','400','401','402','403','404','405','406','407','408','409','410','411','412','413','414','415','416','417','418','419','420','421','422','423','424','425','426','427','428','429','430','431','432','433','434','435','436','437','438','439','440','441','442','443','444','445','446','447','448','449','450','451','452','453','454','455','456','457','458','459','460','461','462','463','464','465','466','467','468','469','470','471','472','473','474','475','476','477','478','479','480','481','482','483','484','485','486','487','488','489','490','491','492','493','494','495','496','497','498','499','500'])
            sale_org_id = random.choice(
                ['1','2','3','4','5','6','7','8','9','10','11','12','13','14','15','16','17','18','19','20','21','22','23','24','25','26','27','28','29','30','31','32','33','34','35','36','37','38','39','40','41','42','43','44','45','46','47','48','49','50','51','52','53','54','55','56','57','58','59','60','61','62','63','64','65','66','67','68','69','70','71','72','73','74','75','76','77','78','79','80','81','82','83','84','85','86','87','88','89','90','91','92','93','94','95','96','97','98','99','100','101','102','103','104','105','106','107','108','109','110','111','112','113','114','115','116','117','118','119','120','121','122','123','124','125','126','127','128','129','130','131','132','133','134','135','136','137','138','139','140','141','142','143','144','145','146','147','148','149','150','151','152','153','154','155','156','157','158','159','160','161','162','163','164','165','166','167','168','169','170','171','172','173','174','175','176','177','178','179','180','181','182','183','184','185','186','187','188','189','190','191','192','193','194','195','196','197','198','199','200','201','202','203','204','205','206','207','208','209','210','211','212','213','214','215','216','217','218','219','220','221','222','223','224','225','226','227','228','229','230','231','232','233','234','235','236','237','238','239','240','241','242','243','244','245','246','247','248','249','250','251','252','253','254','255','256','257','258','259','260','261','262','263','264','265','266','267','268','269','270','271','272','273','274','275','276','277','278','279','280','281','282','283','284','285','286','287','288','289','290','291','292','293','294','295','296','297','298','299','300','301','302','303','304','305','306','307','308','309','310','311','312','313','314','315','316','317','318','319','320','321','322','323','324','325','326','327','328','329','330','331','332','333','334','335','336','337','338','339','340','341','342','343','344','345','346','347','348','349','350','351','352','353','354','355','356','357','358','359','360','361','362','363','364','365','366','367','368','369','370','371','372','373','374','375','376','377','378','379','380','381','382','383','384','385','386','387','388','389','390','391','392','393','394','395','396','397','398','399','400','401','402','403','404','405','406','407','408','409','410','411','412','413','414','415','416','417','418','419','420','421','422','423','424','425','426','427','428','429','430','431','432','433','434','435','436','437','438','439','440','441','442','443','444','445','446','447','448','449','450','451','452','453','454','455','456','457','458','459','460','461','462','463','464','465','466','467','468','469','470','471','472','473','474','475','476','477','478','479','480','481','482','483','484','485','486','487','488','489','490','491','492','493','494','495','496','497','498','499','500'])
            product_no = random.choice(['8010110066','8010110256','XWR','FYD','CFGENERAL','8010110157','MANUALPUBLIC','MANUALOTHER','020805001','MANUALACCOUN'])
            phone = getincrePhone(k)
            intention_status = random.choice(["1", "2"])
            job_status = random.choice(["1", "2", "4"])
            receive_time = generate_random_datetime_within_current_year()
            submit_time = generate_random_datetime_within_current_year()
            last_call_time = generate_random_datetime_within_current_year()
            first_call_time = generate_random_datetime_within_current_year()
            tmk_job_with_wx_crop = (
                job_id, batch_id, plan_id, sale_id, sale_org_id, mt_cust_id, mt_cust_name, id_card_md5, product_no,
                phone,
                intention_status, job_status, receive_time, submit_time, last_call_time, first_call_time)
            # hive_cust_loan_index_dd = (crtf_md5,)
            # hive_cust_quota_index_dd = (crtf_md5,)
            # param_hive_cust_quota_index_dd.append(hive_cust_quota_index_dd)
            param_tmk_job_with_wx_crop.append(tmk_job_with_wx_crop)
            # param_hive_cust_loan_index_dd.append(hive_cust_loan_index_dd)
            k += 1
            j += 1
        sql_tmk_job_with_wx_crop = "INSERT INTO fmrealtimedb.tmk_job_with_wx_crop (job_id, batch_id, plan_id, sale_id, sale_name, sale_org_id, mt_cust_id, mt_cust_name, id_card_md5, scene_no, scene_name, product_name, product_no, cust_link, phone, intention_status, job_status, job_type, receive_status, receive_time, priority, call_status, intention_degree, intention_comment, call_cust_exp, submit_time, last_call_time, last_remark, delay_data, create_user_id, modify_user_id, create_date, modify_date, data_date, discard_reason, is_click_outbound, intention_already, call_node, job_status_res, last_call_type, first_call_time, real_call_status, comment, phone_status, data_source, follow_up_type, follow_up_status, follow_up_next_time, with_wx_crop, crop_user_names, crop_user_ids, last_create_at, wx_event_time, order_state_code, order_state_name, stage_name, state_start_time, clue_apply_type, cloud_with_wx_crop, cloud_last_create_at, loan_completion_time) VALUES(%s,%s, %s, %s, '电销主管',%s, %s, %s, %s, '040401', '1', '车金融', %s, '1', %s, %s,  %s, '1', '1', %s, 1, '1', '1', '1', '1', %s, %s, '1', '1', '1', '1', '2025-07-09 09:56:34', '2025-07-09 09:56:34', '2025-07-09', '1', '1', '1', 1, '1', 1, %s, '1', '1', '1', '1', '1', '1', '2025-06-03 09:56:34', '已添加', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '已添加', NULL, '2025-07-09 10:33:13');"
        # sql_hive_cust_loan_index_dd = "INSERT INTO fmrealtimedb.hive_cust_loan_index_dd(create_user, create_date, modify_date, modify_user, load_time,crtf_md5, loan_apply_cnt, loan_apply_succ_cnt, high_rate, low_rate,weighted_rate, fst_loan_date, fst_loan_rate, fst_loan_apply_date,fst_loan_result) VALUES('1', '2025-07-09 15:15:21', '2025-07-09 15:15:21', '1','2025-07-09 15:03:14', %s, '2', '2', '<=6', '<=6', '<=6', '2025-05-28 14:45:40', '<=6', '2025-05-28 14:45:39', '通过');"
        # sql_hive_cust_quota_index_dd = "INSERT INTO fmrealtimedb.hive_cust_quota_index_dd(load_time, crtf_md5, quota_apply_cnt, quota_apply_succ_cnt, quota_succ_limit, used_limit, available_limit, limit_used_rate, fst_quota_date, fst_quota_rate, fst_quota_apply_date, fst_quota_result)VALUES('2025-07-09 09:49:12',%s, '6', '2', '(10,15]万', '[0,5]万', '(10,15]万', '2', '2025-06-11 17:45:32', '<=6', '2025-06-11 17:36:29', '通过');"
        if j < 11000001:
            cur.executemany(sql_tmk_job_with_wx_crop, param_tmk_job_with_wx_crop)
            # cur.executemany(sql_hive_cust_loan_index_dd, param_hive_cust_loan_index_dd)
        # cur.executemany(sql_hive_cust_quota_index_dd, param_hive_cust_quota_index_dd)
        conn.commit()
        end = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        print('结束时间：', end + '\n')
    # print('本轮脚本共插入数据：%s条'%(count*rec_num))


if __name__ == '__main__':
    getParam()
