DROP TABLE IF EXISTS adm_sys.bh_bankcard_4ele_record;
CREATE TABLE IF NOT EXISTS `adm_sys.bh_bankcard_4ele_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `request_ref_id` string COMMENT '客户端请求唯一标识id（原样返回）', 
  `response_code` string COMMENT '第三方返回结果状态码', 
  `response_msg` string COMMENT '第三方返回结果状态码描述', 
  `response_ref_id` string COMMENT '百行征信生成的唯一流水号，与requestRefId一一对应', 
  `result` string COMMENT '结果标识（与responseCode相映射）', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `verify_status` string COMMENT '验证结果码')
COMMENT '百行征信银行卡四要素核验'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/bh_bankcard_4ele_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712825945')
;
DROP TABLE IF EXISTS adm_sys.bh_idcard_2check_record;
CREATE TABLE IF NOT EXISTS `adm_sys.bh_idcard_2check_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `request_ref_id` string COMMENT '客户端请求唯一标识id（原样返回）', 
  `response_code` string COMMENT '第三方返回结果状态码', 
  `response_msg` string COMMENT '第三方返回结果状态码描述', 
  `response_ref_id` string COMMENT '百行征信生成的唯一流水号，与requestRefId一一对应', 
  `result` string COMMENT '结果标识', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `verification_code` string COMMENT '认证结果码')
COMMENT '百行征信公安二要素认证'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/bh_idcard_2check_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717048987', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717048987')
;
DROP TABLE IF EXISTS adm_sys.bh_mobile_duration_record;
CREATE TABLE IF NOT EXISTS `adm_sys.bh_mobile_duration_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `in_net_period` string COMMENT '在网时长', 
  `request_ref_id` string COMMENT '请求唯一标识', 
  `response_code` string COMMENT '返回码', 
  `response_msg` string COMMENT '返回说明', 
  `response_ref_id` string COMMENT '百行征信处理流水号', 
  `result` string COMMENT '结果标识', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '百行征信手机在网时长核查'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/bh_mobile_duration_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717048988', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717048988')
;
DROP TABLE IF EXISTS adm_sys.bj_hui_yan_fen_22_record;
CREATE TABLE IF NOT EXISTS `adm_sys.bj_hui_yan_fen_22_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `comprs` string COMMENT '加密信息码', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `flag` string COMMENT '查得标识 0-查无 1-查得', 
  `fm_report_id` string COMMENT '行内报告id', 
  `psae_multriske17_cheat_risk_score` string COMMENT '欺诈风险分[0,10],未查得时为-1；', 
  `psae_multriske17_loan_risk_score` string COMMENT '借贷风险分[0,10],未查得时为-1；', 
  `psae_multriske17_pay_risk_score` string COMMENT '支付风险分[0,10],未查得时为-1；', 
  `psae_multriske17_score` string COMMENT '综合风险评分[300，850],未查得时为-1；', 
  `psae_multriske17_trade_risk_score` string COMMENT '交易风险分[0,10],未查得时为-1；', 
  `resp_body` string COMMENT '信息体', 
  `resp_cd` string COMMENT '返回码', 
  `resp_head` string COMMENT '信息头', 
  `resp_msg` string COMMENT '返回信息', 
  `rqst_id` string COMMENT '请求流水', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '冰鉴慧眼分22标准版'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/bj_hui_yan_fen_22_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717048988', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717048988')
;
DROP TABLE IF EXISTS adm_sys.br_anti_fraud_record;
CREATE TABLE IF NOT EXISTS `adm_sys.br_anti_fraud_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dc_fm_ae_m12_id_avg_monnum` string COMMENT '近12个月，通过身份证号查询，平均每月申请次数（有申请月份平均）', 
  `dc_fm_ae_m12_id_nbank_avg_monnum` string COMMENT '近12个月，通过身份证号查询，在非银机构平均每月申请次数（有申请月份平均）', 
  `dc_fm_ae_m12_id_nbank_orgnum_d` string COMMENT '近12个月，通过身份证号查询，在非银机构申请机构数（去重后）', 
  `dc_fm_ae_m3_id_nbank_avg_monnum` string COMMENT '近3个月，通过身份证号查询，在非银机构平均每月申请次数（有申请月份平均）', 
  `dc_fm_ae_m3_id_nbank_orgnum` string COMMENT '近3个月，通过身份证号查询，在非银机构申请机构数', 
  `dc_fm_ae_m6_id_nbank_orgnum` string COMMENT '近6个月，通过身份证号查询，在非银机构申请机构数', 
  `dc_fm_ae_m6_id_nbank_trans_allnum` string COMMENT '近6个月，通过身份证号查询，在非银-转型机构申请次数', 
  `dc_fm_ae_m6_id_nbank_trans_orgnum` string COMMENT '近6个月，通过身份证号查询，在非银-转型机构申请机构数', 
  `dc_fm_alf_apirisk_d15_mean` string COMMENT '最近15天申请的申请机构风险等级均值', 
  `dc_fm_alf_apirisk_d180_mean` string COMMENT '最近180天申请的申请机构风险等级均值', 
  `dc_fm_alf_apirisk_d30_mean` string COMMENT '最近30天申请的申请机构风险等级均值', 
  `dc_fm_alf_apirisk_d30_sum` string COMMENT '最近30天申请的申请机构风险等级求和', 
  `dc_fm_alf_apirisk_d360_mean` string COMMENT '最近360天申请的申请机构风险等级均值', 
  `dc_fm_alf_apirisk_d360_sum` string COMMENT '最近360天申请的申请机构风险等级求和', 
  `dc_fm_alf_apirisk_time_area_d30_sum` string COMMENT '最近30天申请的申请机构风险相邻算法取值的求和', 
  `dc_fm_alf_apirisk_time_area_d90_sum` string COMMENT '最近90天申请的申请机构风险相邻算法取值的求和', 
  `dc_fm_alf_apirisk_time_slope_d30_mean` string COMMENT '最近30天申请的申请机构风险趋势算法取值的均值', 
  `dc_fm_alf_time_intedays_d180_mean` string COMMENT '最近180天申请时间间隔均值', 
  `dc_fm_alf_time_intedays_d90_mean` string COMMENT '最近90天申请时间间隔均值', 
  `dc_fm_als_fst_cell_nbank_inteday` string COMMENT '按手机号查询，距最早在非银机构申请的间隔天数', 
  `dc_fm_als_fst_id_nbank_inteday` string COMMENT '按身份证号查询，距最早在非银行机构申请的间隔天数', 
  `dc_fm_als_m12_cell_max_inteday` string COMMENT '按手机号查询，近12个月申请最大间隔天数', 
  `dc_fm_als_m12_cell_nbank_min_inteday` string COMMENT '按手机号查询，近12个月在非银机构申请最小间隔天数', 
  `dc_fm_als_m12_id_max_inteday` string COMMENT '按身份证号查询，近12个月申请最大间隔天数', 
  `dc_fm_als_m12_id_nbank_avg_monnum` string COMMENT '按身份证号查询，近12个月在非银机构平均每月申请次数(有申请月份平均)', 
  `dc_fm_als_m3_id_max_inteday` string COMMENT '按身份证号查询，近3个月申请最大间隔天数', 
  `dc_fm_als_m6_id_caon_orgnum` string COMMENT '按身份证号查询，近6个月申请线上现金分期的机构数', 
  `dc_fm_als_m6_id_nbank_orgnum` string COMMENT '按身份证号查询，近6个月在非银机构申请机构数', 
  `dc_fm_frg_list_level` string COMMENT '查询人欺诈团伙等级', 
  `dc_fm_ir_allmatch_days` string COMMENT '身份证和手机号完全匹配的最近查询距今天数', 
  `dc_fm_mma_var210` string COMMENT '变量210', 
  `dc_fm_mma_var223` string COMMENT '变量223', 
  `dc_fm_mmb_var10` string COMMENT '变量10', 
  `dc_fm_mmb_var12` string COMMENT '变量12', 
  `dc_fm_mmb_var13` string COMMENT '变量13', 
  `dc_fm_pd_cell_city_old_house_sort` string COMMENT '手机号城市二手房购房压力指数', 
  `dc_fm_pd_cell_city_rent_sort` string COMMENT '手机号城市租房压力指数', 
  `dc_fm_pd_id_apply_age` string COMMENT '申请年龄', 
  `dc_fm_pef_nopaypower_lst_mons` string COMMENT '无业时长预测', 
  `dc_fm_pef_rcnt_paypower` string COMMENT '近期购买力预测', 
  `dc_fm_pef_regpaypower_sta` string COMMENT '稳定工作时间预测', 
  `dc_fm_pef_short_consumption_level` string COMMENT '短期购买力预测', 
  `dc_fm_tl_id_m9_nbank_passorg` string COMMENT '按身份证号查询，近9个月，在非银机构新增核准借贷机构数', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '百融反欺诈风险识别'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/br_anti_fraud_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712825951')
;
DROP TABLE IF EXISTS adm_sys.br_apply_feature_int_record;
CREATE TABLE IF NOT EXISTS `adm_sys.br_apply_feature_int_record`(
  `load_time` string COMMENT '数据加载时间', 
  `afi_apply_3m` string COMMENT '近3个月申请机构数', 
  `afi_apply_7d` string COMMENT '近7天申请机构数', 
  `afi_behavior_score_a` string COMMENT '客户行为评分A', 
  `afi_behavior_score_b` string COMMENT '客户行为评分B', 
  `afi_cell_x_id` string COMMENT 'cell_x_id', 
  `afi_classic_c_quality_customers` string COMMENT '客制化-客户识别-是否C类优质客户', 
  `afi_credit_factor_a` string COMMENT '风险变量A', 
  `afi_credit_factor_b` string COMMENT '风险变量B', 
  `afi_credit_level` string COMMENT '风险等级', 
  `afi_high_quality_user` string COMMENT '客制化-客户识别-是否高质量用户', 
  `afi_id_x_cell` string COMMENT 'id_x_cell', 
  `afi_model_factor_a` string COMMENT '入模变量A', 
  `afi_model_factor_b` string COMMENT '入模变量B', 
  `afi_model_factor_c` string COMMENT '入模变量C', 
  `afi_model_factor_d` string COMMENT '入模变量D', 
  `afi_model_factor_e` string COMMENT '入模变量E', 
  `afi_model_factor_f` string COMMENT '入模变量F', 
  `afi_model_score` string COMMENT '联合建模打分', 
  `afi_rs_bid_clear_org` string COMMENT '客制化-客户识别-是否B类优质客户', 
  `afi_rs_bid_loan_org` string COMMENT '客制化-客户识别-是否A类优质客户', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `flag_datacust_applyfeatureint` string COMMENT '输出标识', 
  `fm_report_id` string COMMENT '报告id', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '百融客制化数据-借贷意向衍生特征INT'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/br_apply_feature_int_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717048988', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717048988')
;
DROP TABLE IF EXISTS adm_sys.br_apply_loan_usury_record;
CREATE TABLE IF NOT EXISTS `adm_sys.br_apply_loan_usury_record`(
  `load_time` string COMMENT '数据加载时间', 
  `alu_d15_cell_allnum` int COMMENT '近15天，手机号查询的申请次数', 
  `alu_d15_cell_orgnum` int COMMENT '近15天，手机号查询的申请机构数', 
  `alu_d15_id_allnum` int COMMENT '近15天，身份证号查询的申请次数', 
  `alu_d15_id_orgnum` int COMMENT '近15天，身份证号查询的申请机构数', 
  `alu_d7_cell_allnum` int COMMENT '近7天，手机号查询的申请次数', 
  `alu_d7_cell_orgnum` int COMMENT '近7天，手机号查询的申请机构数', 
  `alu_d7_id_allnum` int COMMENT '近7天，身份证号查询的申请次数', 
  `alu_d7_id_orgnum` int COMMENT '近7天，身份证号查询的申请机构数', 
  `alu_fst_cell_inteday` int COMMENT '手机号查询，最近申请距今天数', 
  `alu_fst_id_inteday` int COMMENT '身份证号查询，最近申请距今天数', 
  `alu_lst_cell_inteday` int COMMENT '手机号查询，最早申请距今天数', 
  `alu_lst_id_inteday` int COMMENT '身份证号查询，最早申请距今天数', 
  `alu_m12_cell_allnum` int COMMENT '近12个月，手机号查询的申请次数', 
  `alu_m12_cell_avg_monnum` double COMMENT '近12个月，手机号查询有申请的月平均申请数', 
  `alu_m12_cell_max_monnum` int COMMENT '近12个月，手机号查询有申请的最大月申请次数', 
  `alu_m12_cell_min_monnum` int COMMENT '近12个月，手机号查询有申请的最小月申请次数', 
  `alu_m12_cell_orgnum` int COMMENT '近12个月，手机号查询的申请机构数', 
  `alu_m12_cell_tot_monnum` int COMMENT '近12个月，手机号查询有申请的月份数', 
  `alu_m12_id_allnum` int COMMENT '近12个月，身份证号查询的申请次数', 
  `alu_m12_id_avg_monnum` double COMMENT '近12个月，身份证号查询有申请的月平均申请数', 
  `alu_m12_id_max_monnum` int COMMENT '近12个月，身份证号查询有申请的最大月申请次数', 
  `alu_m12_id_min_monnum` int COMMENT '近12个月，身份证号查询有申请的最小月申请次数', 
  `alu_m12_id_orgnum` int COMMENT '近12个月，身份证号查询的申请机构数', 
  `alu_m12_id_tot_monnum` int COMMENT '近12个月，身份证号查询有申请的月份数', 
  `alu_m1_cell_allnum` int COMMENT '近1个月，手机号查询的申请次数', 
  `alu_m1_cell_orgnum` int COMMENT '近1个月，手机号查询的申请机构数', 
  `alu_m1_id_allnum` int COMMENT '近1个月，身份证号查询的申请次数', 
  `alu_m1_id_orgnum` int COMMENT '近1个月，身份证号查询的申请机构数', 
  `alu_m3_cell_allnum` int COMMENT '近3个月，手机号查询的申请次数', 
  `alu_m3_cell_avg_monnum` double COMMENT '近3个月，手机号查询有申请的月平均申请数', 
  `alu_m3_cell_max_monnum` int COMMENT '近3个月，手机号查询有申请的最大月申请次数', 
  `alu_m3_cell_min_monnum` int COMMENT '近3个月，手机号查询有申请的最小月申请次数', 
  `alu_m3_cell_orgnum` int COMMENT '近3个月，手机号查询的申请机构数', 
  `alu_m3_cell_tot_monnum` int COMMENT '近3个月，手机号查询有申请的月份数', 
  `alu_m3_id_allnum` int COMMENT '近3个月，身份证号查询的申请次数', 
  `alu_m3_id_avg_monnum` double COMMENT '近3个月，身份证号查询有申请的月平均申请数', 
  `alu_m3_id_max_monnum` int COMMENT '近3个月，身份证号查询有申请的最大月申请次数', 
  `alu_m3_id_min_monnum` int COMMENT '近3个月，身份证号查询有申请的最小月申请次数', 
  `alu_m3_id_orgnum` int COMMENT '近3个月，身份证号查询的申请机构数', 
  `alu_m3_id_tot_monnum` int COMMENT '近3个月，身份证号查询有申请的月份数', 
  `alu_m6_cell_allnum` int COMMENT '近6个月，手机号查询的申请次数', 
  `alu_m6_cell_avg_monnum` double COMMENT '近6个月，手机号查询有申请的月平均申请数', 
  `alu_m6_cell_max_monnum` int COMMENT '近6个月，手机号查询有申请的最大月申请次数', 
  `alu_m6_cell_min_monnum` int COMMENT '近6个月，手机号查询有申请的最小月申请次数', 
  `alu_m6_cell_orgnum` int COMMENT '近6个月，手机号查询的申请机构数', 
  `alu_m6_cell_tot_monnum` int COMMENT '近6个月，手机号查询有申请的月份数', 
  `alu_m6_id_allnum` int COMMENT '近6个月，身份证号查询的申请次数', 
  `alu_m6_id_avg_monnum` double COMMENT '近6个月，身份证号查询有申请的月平均申请数', 
  `alu_m6_id_max_monnum` int COMMENT '近6个月，身份证号查询有申请的最大月申请次数', 
  `alu_m6_id_min_monnum` int COMMENT '近6个月，身份证号查询有申请的最小月申请次数', 
  `alu_m6_id_orgnum` int COMMENT '近6个月，身份证号查询的申请机构数', 
  `alu_m6_id_tot_monnum` int COMMENT '近6个月，身份证号查询有申请的月份数', 
  `alu_y1_cell_allnum` int COMMENT '1年以前，手机号查询的申请次数', 
  `alu_y1_cell_orgnum` int COMMENT '1年以前，手机号查询的申请机构数', 
  `alu_y1_id_allnum` int COMMENT '1年以前，身份证号查询的申请次数', 
  `alu_y1_id_orgnum` int COMMENT '1年以前，身份证号查询的申请机构数', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `flag_applyloanusury` int COMMENT '借贷风险勘测输出标识', 
  `fm_report_id` string COMMENT '行内报告id', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '百融高风险借贷意向验证'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/br_apply_loan_usury_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049000', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049000')
;
DROP TABLE IF EXISTS adm_sys.br_biz_af_score_record;
CREATE TABLE IF NOT EXISTS `adm_sys.br_biz_af_score_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `code` decimal(38,8) COMMENT '第三方返回结果状态码', 
  `cost_time` decimal(38,8) COMMENT '返回时间', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `inquiry` decimal(38,8) COMMENT '产品输出标识', 
  `message` string COMMENT '第三方返回状态描述', 
  `result` string COMMENT '结果', 
  `status_flag` decimal(38,8) COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `task` string COMMENT '任务信息')
COMMENT '百融小微企业风险识别评分'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/br_biz_af_score_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049001', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049001')
;
DROP TABLE IF EXISTS adm_sys.br_debt_repay_stress_record;
CREATE TABLE IF NOT EXISTS `adm_sys.br_debt_repay_stress_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `drs_nodebtscore` int COMMENT '偿债压力指数', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `flag_debtrepaystress` int COMMENT '偿债压力指数产品输出标识', 
  `fm_report_id` string COMMENT '行内报告id', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '百融偿债压力指数'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/br_debt_repay_stress_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712825956')
;
DROP TABLE IF EXISTS adm_sys.br_scorecust8_record;
CREATE TABLE IF NOT EXISTS `adm_sys.br_scorecust8_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `code` string COMMENT '第三方返回结果状态码', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `flag_score` string COMMENT '1(输出成功), 0(未匹配上无输出), 98(用户输入信息不足), 99(系统异常)', 
  `fm_report_id` string COMMENT '行内报告id', 
  `product_no` string COMMENT '产品号', 
  `scorecust8` string COMMENT '定制评分结果 ', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `swift_number` string COMMENT '请求返回单条的操作流水号')
COMMENT '百融客制化评分8'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/br_scorecust8_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1713863753')
;
DROP TABLE IF EXISTS adm_sys.br_special_list_c_record;
CREATE TABLE IF NOT EXISTS `adm_sys.br_special_list_c_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `flag_special_list_c` string COMMENT '产品输出标识', 
  `fm_report_id` string COMMENT '行内报告id', 
  `sl_cell_abnormal` string COMMENT '通过手机号查询高危行为', 
  `sl_cell_bank_bad` string COMMENT '通过手机号查询银行(含信用卡)中风险', 
  `sl_cell_bank_fraud` string COMMENT '通过手机号查询银行(含信用卡)资信不佳', 
  `sl_cell_bank_lost` string COMMENT '通过手机号查询银行(含信用卡)高风险', 
  `sl_cell_bank_overdue` string COMMENT '通过手机号查询银行(含信用卡)一般风险', 
  `sl_cell_bank_refuse` string COMMENT '通过手机号查询银行(含信用卡)拒绝', 
  `sl_cell_nbank_ca_bad` string COMMENT '通过手机号查询非银-现金类分期中风险', 
  `sl_cell_nbank_ca_fraud` string COMMENT '通过手机号查询非银-现金类分期资信不佳', 
  `sl_cell_nbank_ca_lost` string COMMENT '通过手机号查询非银-现金类分期高风险', 
  `sl_cell_nbank_ca_overdue` string COMMENT '通过手机号查询非银-现金类分期一般风险', 
  `sl_cell_nbank_ca_refuse` string COMMENT '通过手机号查询非银-现金类分期拒绝', 
  `sl_cell_nbank_cf_bad` string COMMENT '通过手机号查询非银-消费类分期中风险', 
  `sl_cell_nbank_cf_fraud` string COMMENT '通过手机号查询非银-消费类分期资信不佳', 
  `sl_cell_nbank_cf_lost` string COMMENT '通过手机号查询非银-消费类分期高风险', 
  `sl_cell_nbank_cf_overdue` string COMMENT '通过手机号查询非银-消费类分期一般风险', 
  `sl_cell_nbank_cf_refuse` string COMMENT '通过手机号查询非银-消费类分期拒绝', 
  `sl_cell_nbank_com_bad` string COMMENT '通过手机号查询非银-代偿类分期中风险', 
  `sl_cell_nbank_com_fraud` string COMMENT '通过手机号查询非银-代偿类分期资信不佳', 
  `sl_cell_nbank_com_lost` string COMMENT '通过手机号查询非银-代偿类分期高风险', 
  `sl_cell_nbank_com_overdue` string COMMENT '通过手机号查询非银-代偿类分期一般风险', 
  `sl_cell_nbank_com_refuse` string COMMENT '通过手机号查询非银-代偿类分期拒绝', 
  `sl_cell_nbank_mc_bad` string COMMENT '通过手机号查询非银-小贷中风险', 
  `sl_cell_nbank_mc_fraud` string COMMENT '通过手机号查询非银-小贷资信不佳', 
  `sl_cell_nbank_mc_lost` string COMMENT '通过手机号查询非银-小贷高风险', 
  `sl_cell_nbank_mc_overdue` string COMMENT '通过手机号查询非银-小贷一般风险', 
  `sl_cell_nbank_mc_refuse` string COMMENT '通过手机号查询非银-小贷拒绝', 
  `sl_cell_nbank_other_bad` string COMMENT '通过手机号查询非银-其他中风险', 
  `sl_cell_nbank_other_fraud` string COMMENT '通过手机号查询非银-其他资信不佳', 
  `sl_cell_nbank_other_lost` string COMMENT '通过手机号查询非银-其他高风险', 
  `sl_cell_nbank_other_overdue` string COMMENT '通过手机号查询非银-其他一般风险', 
  `sl_cell_nbank_other_refuse` string COMMENT '通过手机号查询非银-其他拒绝', 
  `sl_cell_nbank_p2p_bad` string COMMENT '通过手机号查询非银-改制机构中风险', 
  `sl_cell_nbank_p2p_fraud` string COMMENT '通过手机号查询非银-改制机构资信不佳', 
  `sl_cell_nbank_p2p_lost` string COMMENT '通过手机号查询非银-改制机构高风险', 
  `sl_cell_nbank_p2p_overdue` string COMMENT '通过手机号查询非银-改制机构一般风险', 
  `sl_cell_nbank_p2p_refuse` string COMMENT '通过手机号查询非银-改制机构拒绝', 
  `sl_cell_p2p_bad` string COMMENT '通过手机号查询非银(含全部非银类型)中风险', 
  `sl_cell_p2p_fraud` string COMMENT '通过手机号查询非银(含全部非银类型)资信不佳', 
  `sl_cell_p2p_lost` string COMMENT '通过手机号查询非银(含全部非银类型)高风险', 
  `sl_cell_p2p_overdue` string COMMENT '通过手机号查询非银(含全部非银类型)一般风险', 
  `sl_cell_p2p_refuse` string COMMENT '通过手机号查询非银(含全部非银类型)拒绝', 
  `sl_cell_phone_overdue` string COMMENT '通过手机号查询电信欠费', 
  `sl_id_abnormal` string COMMENT '通过身份证号查询高危行为', 
  `sl_id_bank_bad` string COMMENT '通过身份证号查询银行(含信用卡)中风险', 
  `sl_id_bank_fraud` string COMMENT '通过身份证号查询银行(含信用卡)资信不佳', 
  `sl_id_bank_lost` string COMMENT '通过身份证号查询银行(含信用卡)高风险', 
  `sl_id_bank_overdue` string COMMENT '通过身份证号查询银行(含信用卡)一般风险', 
  `sl_id_bank_refuse` string COMMENT '通过身份证号查询银行(含信用卡)拒绝', 
  `sl_id_court_bad` string COMMENT '通过身份证号查询法院失信人', 
  `sl_id_court_executed` string COMMENT '通过身份证号查询法院被执行人', 
  `sl_id_nbank_ca_bad` string COMMENT '通过身份证号查询非银-现金类分期中风险', 
  `sl_id_nbank_ca_fraud` string COMMENT '通过身份证号查询非银-现金类分期资信不佳', 
  `sl_id_nbank_ca_lost` string COMMENT '通过身份证号查询非银-现金类分期高风险', 
  `sl_id_nbank_ca_overdue` string COMMENT '通过身份证号查询非银-现金类分期一般风险', 
  `sl_id_nbank_ca_refuse` string COMMENT '通过身份证号查询非银-现金类分期拒绝', 
  `sl_id_nbank_cf_bad` string COMMENT '通过身份证号查询非银-消费类分期中风险', 
  `sl_id_nbank_cf_fraud` string COMMENT '通过身份证号查询非银-消费类分期资信不佳', 
  `sl_id_nbank_cf_lost` string COMMENT '通过身份证号查询非银-消费类分期高风险', 
  `sl_id_nbank_cf_overdue` string COMMENT '通过身份证号查询非银-消费类分期一般风险', 
  `sl_id_nbank_cf_refuse` string COMMENT '通过身份证号查询非银-消费类分期拒绝', 
  `sl_id_nbank_com_bad` string COMMENT '通过身份证号查询非银-代偿类分期中风险', 
  `sl_id_nbank_com_fraud` string COMMENT '通过身份证号查询非银-代偿类分期资信不佳', 
  `sl_id_nbank_com_lost` string COMMENT '通过身份证号查询非银-代偿类分期高风险', 
  `sl_id_nbank_com_overdue` string COMMENT '通过身份证号查询非银-代偿类分期一般风险', 
  `sl_id_nbank_com_refuse` string COMMENT '通过身份证号查询非银-代偿类分期拒绝', 
  `sl_id_nbank_mc_bad` string COMMENT '通过身份证号查询非银-小贷中风险', 
  `sl_id_nbank_mc_fraud` string COMMENT '通过身份证号查询非银-小贷资信不佳', 
  `sl_id_nbank_mc_lost` string COMMENT '通过身份证号查询非银-小贷高风险', 
  `sl_id_nbank_mc_overdue` string COMMENT '通过身份证号查询非银-小贷一般风险', 
  `sl_id_nbank_mc_refuse` string COMMENT '通过身份证号查询非银-小贷拒绝', 
  `sl_id_nbank_other_bad` string COMMENT '通过身份证号查询非银-其他中风险', 
  `sl_id_nbank_other_fraud` string COMMENT '通过身份证号查询非银-其他资信不佳', 
  `sl_id_nbank_other_lost` string COMMENT '通过身份证号查询非银-其他高风险', 
  `sl_id_nbank_other_overdue` string COMMENT '通过身份证号查询非银-其他一般风险', 
  `sl_id_nbank_other_refuse` string COMMENT '通过身份证号查询非银-其他拒绝', 
  `sl_id_nbank_p2p_bad` string COMMENT '通过身份证号查询非银-改制机构中风险', 
  `sl_id_nbank_p2p_fraud` string COMMENT '通过身份证号查询非银-改制机构资信不佳', 
  `sl_id_nbank_p2p_lost` string COMMENT '通过身份证号查询非银-改制机构高风险', 
  `sl_id_nbank_p2p_overdue` string COMMENT '通过身份证号查询非银-改制机构一般风险', 
  `sl_id_nbank_p2p_refuse` string COMMENT '通过身份证号查询非银-改制机构拒绝', 
  `sl_id_p2p_bad` string COMMENT '通过身份证号查询非银(含全部非银类型)中风险', 
  `sl_id_p2p_fraud` string COMMENT '通过身份证号查询非银(含全部非银类型)资信不佳', 
  `sl_id_p2p_lost` string COMMENT '通过身份证号查询非银(含全部非银类型)高风险', 
  `sl_id_p2p_overdue` string COMMENT '通过身份证号查询非银(含全部非银类型)一般风险', 
  `sl_id_p2p_refuse` string COMMENT '通过身份证号查询非银(含全部非银类型)拒绝', 
  `sl_id_phone_overdue` string COMMENT '通过身份证号查询电信欠费', 
  `sl_lm_cell_abnormal` string COMMENT '通过联系人手机查询高危行为', 
  `sl_lm_cell_bank_bad` string COMMENT '通过联系人手机查询银行(含信用卡)中风险', 
  `sl_lm_cell_bank_fraud` string COMMENT '通过联系人手机查询银行(含信用卡)资信不佳', 
  `sl_lm_cell_bank_lost` string COMMENT '通过联系人手机查询银行(含信用卡)高风险', 
  `sl_lm_cell_bank_overdue` string COMMENT '通过联系人手机查询银行(含信用卡)一般风险', 
  `sl_lm_cell_bank_refuse` string COMMENT '通过联系人手机查询银行(含信用卡)拒绝', 
  `sl_lm_cell_nbank_ca_bad` string COMMENT '通过联系人手机查询非银-现金类分期中风险', 
  `sl_lm_cell_nbank_ca_fraud` string COMMENT '通过联系人手机查询非银-现金类分期资信不佳', 
  `sl_lm_cell_nbank_ca_lost` string COMMENT '通过联系人手机查询非银-现金类分期高风险', 
  `sl_lm_cell_nbank_ca_overdue` string COMMENT '通过联系人手机查询非银-现金类分期一般风险', 
  `sl_lm_cell_nbank_ca_refuse` string COMMENT '通过联系人手机查询非银-现金类分期拒绝', 
  `sl_lm_cell_nbank_cf_bad` string COMMENT '通过联系人手机查询非银-消费类分期中风险', 
  `sl_lm_cell_nbank_cf_fraud` string COMMENT '通过联系人手机查询非银-消费类分期资信不佳', 
  `sl_lm_cell_nbank_cf_lost` string COMMENT '通过联系人手机查询非银-消费类分期高风险', 
  `sl_lm_cell_nbank_cf_overdue` string COMMENT '通过联系人手机查询非银-消费类分期一般风险', 
  `sl_lm_cell_nbank_cf_refuse` string COMMENT '通过联系人手机查询非银-消费类分期拒绝', 
  `sl_lm_cell_nbank_com_bad` string COMMENT '通过联系人手机查询非银-代偿类分期中风险', 
  `sl_lm_cell_nbank_com_fraud` string COMMENT '通过联系人手机查询非银-代偿类分期资信不佳', 
  `sl_lm_cell_nbank_com_lost` string COMMENT '通过联系人手机查询非银-代偿类分期高风险', 
  `sl_lm_cell_nbank_com_overdue` string COMMENT '通过联系人手机查询非银-代偿类分期一般风险', 
  `sl_lm_cell_nbank_com_refuse` string COMMENT '通过联系人手机查询非银-代偿类分期拒绝', 
  `sl_lm_cell_nbank_mc_bad` string COMMENT '通过联系人手机查询非银-小贷中风险', 
  `sl_lm_cell_nbank_mc_fraud` string COMMENT '通过联系人手机查询非银-小贷资信不佳', 
  `sl_lm_cell_nbank_mc_lost` string COMMENT '通过联系人手机查询非银-小贷高风险', 
  `sl_lm_cell_nbank_mc_overdue` string COMMENT '通过联系人手机查询非银-小贷一般风险', 
  `sl_lm_cell_nbank_mc_refuse` string COMMENT '通过联系人手机查询非银-小贷拒绝', 
  `sl_lm_cell_nbank_other_bad` string COMMENT '通过联系人手机查询非银-其他中风险', 
  `sl_lm_cell_nbank_other_fraud` string COMMENT '通过联系人手机查询非银-其他资信不佳', 
  `sl_lm_cell_nbank_other_lost` string COMMENT '通过联系人手机查询非银-其他高风险', 
  `sl_lm_cell_nbank_other_overdue` string COMMENT '通过联系人手机查询非银-其他一般风险', 
  `sl_lm_cell_nbank_other_refuse` string COMMENT '通过联系人手机查询非银-其他拒绝', 
  `sl_lm_cell_nbank_p2p_bad` string COMMENT '通过联系人手机查询非银-改制机构中风险', 
  `sl_lm_cell_nbank_p2p_fraud` string COMMENT '通过联系人手机查询非银-改制机构资信不佳', 
  `sl_lm_cell_nbank_p2p_lost` string COMMENT '通过联系人手机查询非银-改制机构高风险', 
  `sl_lm_cell_nbank_p2p_overdue` string COMMENT '通过联系人手机查询非银-改制机构一般风险', 
  `sl_lm_cell_nbank_p2p_refuse` string COMMENT '通过联系人手机查询非银-改制机构拒绝', 
  `sl_lm_cell_p2p_fraud` string COMMENT '通过联系人手机号查询非银(含全部非银类型)资信不佳', 
  `sl_lm_cell_phone_overdue` string COMMENT '通过联系人手机查询电信欠费', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '百融特殊名单验证'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/br_special_list_c_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712825962')
;
DROP TABLE IF EXISTS adm_sys.dxm_factor_consc_record;
CREATE TABLE IF NOT EXISTS `adm_sys.dxm_factor_consc_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `models` string COMMENT '模型名称', 
  `ret_code` decimal(38,8) COMMENT '状态码', 
  `ret_msg` string COMMENT '状态码描述', 
  `score` decimal(38,8) COMMENT '分数', 
  `status_flag` int COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息')
COMMENT '度小满资质因子消金版（V2）'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/dxm_factor_consc_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049001', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049001')
;
DROP TABLE IF EXISTS adm_sys.dxm_factor_norm_record;
CREATE TABLE IF NOT EXISTS `adm_sys.dxm_factor_norm_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `models` string COMMENT '模型名称', 
  `ret_code` string COMMENT '状态码', 
  `ret_msg` string COMMENT '状态码描述', 
  `score` decimal(38,8) COMMENT '分数', 
  `status_flag` int COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息')
COMMENT '度小满资质因子标准版（V9）'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/dxm_factor_norm_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049002', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049002')
;
DROP TABLE IF EXISTS adm_sys.dxm_jiebei_customized_model_record;
CREATE TABLE IF NOT EXISTS `adm_sys.dxm_jiebei_customized_model_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `models` string COMMENT '借呗-模型名称', 
  `ret_code` string COMMENT '状态码', 
  `ret_msg` string COMMENT '状态码描述', 
  `score` decimal(38,8) COMMENT '借呗-评分', 
  `status_flag` int COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息')
COMMENT '度小满借呗定制模型'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/dxm_jiebei_customized_model_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049002', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049002')
;
DROP TABLE IF EXISTS adm_sys.dxm_small_full_score_v101_record;
CREATE TABLE IF NOT EXISTS `adm_sys.dxm_small_full_score_v101_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `models` string COMMENT '模型名称', 
  `ret_code` string COMMENT '状态码', 
  `ret_msg` string COMMENT '状态码描述', 
  `score` decimal(38,8) COMMENT '分数', 
  `status_flag` int COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息')
COMMENT '度小满小满分标准版V10.1'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/dxm_small_full_score_v101_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049002', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049002')
;
DROP TABLE IF EXISTS adm_sys.fh_ent_bgt_grid_list;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_ent_bgt_grid_list`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `body` string COMMENT '内容', 
  `company_name` string COMMENT '公司名称', 
  `data_type` string COMMENT '数据类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `entry_id` string COMMENT '唯一的标识', 
  `fm_report_id` string COMMENT '行内报告id', 
  `match_ratio` decimal(38,8) COMMENT '个人匹配度', 
  `sort_time` timestamp COMMENT '立案时间', 
  `sort_time_string` string COMMENT '立案时间', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `title` string COMMENT '标题', 
  `total_count` int COMMENT '所有信息数量')
COMMENT '法海企业曝光台主要信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_ent_bgt_grid_list'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049002', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049002')
;
DROP TABLE IF EXISTS adm_sys.fh_ent_bgt_other;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_ent_bgt_other`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `code` string COMMENT '返回code值', 
  `company_name` string COMMENT '公司名称', 
  `detail_remote_count` int COMMENT '详情远程条数', 
  `detail_success_count` int COMMENT '详情成功条数', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `grid_success_count` int COMMENT '网格成功条数', 
  `header_code` string COMMENT '返回code值', 
  `header_message` string COMMENT '信息', 
  `header_sign` string COMMENT '签名验证', 
  `query_max_count` int COMMENT '查询最大条数', 
  `query_remote_page` int COMMENT '查询远程页数', 
  `query_success_page` int COMMENT '查询成功页数', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `total_count` int COMMENT '所有信息数量', 
  `total_page_num` int COMMENT '所有信息总页码数')
COMMENT '法海企业曝光台其他信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_ent_bgt_other'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712825973')
;
DROP TABLE IF EXISTS adm_sys.fh_ent_cpws_detail_list;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_ent_cpws_detail_list`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `body` string COMMENT '内容', 
  `case_no` string COMMENT '案号', 
  `company_name` string COMMENT '公司名称', 
  `court` string COMMENT '法院', 
  `cpws_id` string COMMENT '裁判文书ID', 
  `data_type` string COMMENT '数据类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `judge` string COMMENT '审判员', 
  `judge_result` string COMMENT '判决结果', 
  `sort_time` timestamp COMMENT '审结日期', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `title` string COMMENT '标题', 
  `trial_procedure` string COMMENT '审理状态', 
  `yiju` string COMMENT '依据')
COMMENT '法海企业裁判文书详细列表'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_ent_cpws_detail_list'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049003', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049003')
;
DROP TABLE IF EXISTS adm_sys.fh_ent_cpws_detail_other;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_ent_cpws_detail_other`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `code` string COMMENT '返回code值', 
  `company_name` string COMMENT '公司名称', 
  `detail_remote_count` int COMMENT '详情远程条数', 
  `detail_success_count` int COMMENT '详情成功条数', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `grid_success_count` int COMMENT '网格成功条数', 
  `header_code` string COMMENT '返回code值', 
  `header_message` string COMMENT '信息', 
  `header_sign` string COMMENT '签名验证', 
  `query_max_count` int COMMENT '查询最大条数', 
  `query_remote_page` int COMMENT '查询远程页数', 
  `query_success_page` int COMMENT '查询成功页数', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `total_count` int COMMENT '所有信息数量', 
  `total_page_num` int COMMENT '所有信息总页码数')
COMMENT '法海企业裁判文书其他详细信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_ent_cpws_detail_other'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049004', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049004')
;
DROP TABLE IF EXISTS adm_sys.fh_ent_cpws_partys;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_ent_cpws_partys`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `birthday` timestamp COMMENT '律师事务所', 
  `bo_hui` string COMMENT '驳回标签', 
  `caf` double COMMENT '胜负关系', 
  `case_causet` string COMMENT '案由', 
  `case_no_kwordt` string COMMENT '代字', 
  `case_typet` string COMMENT '文书类型', 
  `cdk` string COMMENT '查冻扣标签', 
  `chai_chu` string COMMENT '拆除标签', 
  `che_su` string COMMENT '文书类型', 
  `company_name` string COMMENT '案由', 
  `court_rankt` string COMMENT '法院等级', 
  `court_typet` string COMMENT '代字', 
  `cpws_id` string COMMENT '裁判文书ID', 
  `diao_xiao` string COMMENT '吊销标签', 
  `dwh_seq_no` string COMMENT '当事人名称', 
  `fa_kuan` string COMMENT '罚款标签', 
  `fm_report_id` string COMMENT '行内报告id', 
  `guo_hu` string COMMENT '破产重整标签', 
  `jie_chucdk` string COMMENT '罚款标签', 
  `jing_gao` string COMMENT '驳回标签', 
  `ju_liu` string COMMENT '失信标签', 
  `law_office` string COMMENT '律师事务所', 
  `lawyer` string COMMENT '委托律师（辩护人）', 
  `mo_shou` string COMMENT '没收标签', 
  `party_feet` double COMMENT '没收标签', 
  `party_positiont` string COMMENT '诉讼地位（原审）', 
  `party_resultt` string COMMENT '胜负关系', 
  `party_titlet` string COMMENT '规则版本', 
  `party_type` string COMMENT '破产和解标签', 
  `piao_juwx` string COMMENT '规则编码', 
  `pname` string COMMENT '当事人名称', 
  `po_chancz` string COMMENT '破产重整标签', 
  `po_chanqs` string COMMENT '强制注销标签', 
  `pochanhj` string COMMENT '破产和解标签', 
  `qang_zhi` string COMMENT '强制执行标签', 
  `qang_zhizx` string COMMENT '强制注销标签', 
  `qian_chu` string COMMENT '迁出标签', 
  `que_renwf` string COMMENT '信号描述', 
  `que_renwx` string COMMENT '裁判文书ID', 
  `rule_main_type` string COMMENT '大类', 
  `rule_sub_type` string COMMENT '法院等级', 
  `shi_xin` string COMMENT '失信标签', 
  `signal_desc` string COMMENT '信号描述', 
  `signal_rating` string COMMENT '信号等级', 
  `signal_rule_no` string COMMENT '规则编码', 
  `signal_rule_version` string COMMENT '规则版本', 
  `status_flag` string COMMENT '查冻扣标签', 
  `status_msg` string COMMENT '拆除标签', 
  `ting_chanty` string COMMENT '停产停业标签', 
  `zhong_ben` int COMMENT '迁出标签', 
  `zhong_zhi` string COMMENT '中止执行标签', 
  `zjzx` string COMMENT '终结执行标签')
COMMENT '法海企业裁判文书当事人信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_ent_cpws_partys'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049005', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049005')
;
DROP TABLE IF EXISTS adm_sys.fh_ent_sxgg_grid_list;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_ent_sxgg_grid_list`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `body` string COMMENT '内容', 
  `company_name` string COMMENT '公司名称', 
  `data_type` string COMMENT '数据类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `entry_id` string COMMENT '唯一的标识', 
  `fm_report_id` string COMMENT '行内报告id', 
  `match_ratio` decimal(38,8) COMMENT '个人匹配度', 
  `sort_time` timestamp COMMENT '立案时间', 
  `sort_time_string` string COMMENT '立案时间', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `title` string COMMENT '标题', 
  `total_count` int COMMENT '所有信息数量')
COMMENT '法海企业失信公告主要信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_ent_sxgg_grid_list'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049005', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049005')
;
DROP TABLE IF EXISTS adm_sys.fh_ent_sxgg_other;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_ent_sxgg_other`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `code` string COMMENT '返回code值', 
  `company_name` string COMMENT '公司名称', 
  `detail_remote_count` int COMMENT '详情远程条数', 
  `detail_success_count` int COMMENT '详情成功条数', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `grid_success_count` int COMMENT '网格成功条数', 
  `header_code` string COMMENT '返回code值', 
  `header_message` string COMMENT '信息', 
  `header_sign` string COMMENT '签名验证', 
  `query_max_count` int COMMENT '查询最大条数', 
  `query_remote_page` int COMMENT '查询远程页数', 
  `query_success_page` int COMMENT '查询成功页数', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `total_count` int COMMENT '所有信息数量', 
  `total_page_num` int COMMENT '所有信息总页码数')
COMMENT '法海企业失信公告其他信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_ent_sxgg_other'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049007', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049007')
;
DROP TABLE IF EXISTS adm_sys.fh_ent_zxgg_detail_list;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_ent_zxgg_detail_list`(
  `load_time` string COMMENT '数据加载时间', 
  `address` string COMMENT '地址', 
  `apply_id` string COMMENT '申请单ID', 
  `body` string COMMENT '内容', 
  `case_no` string COMMENT '案号', 
  `close_date` timestamp COMMENT '终本日期', 
  `company_name` string COMMENT '公司名称', 
  `court` string COMMENT '法院名称', 
  `data_type` string COMMENT '数据类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `proposer` string COMMENT '申请人', 
  `sort_time` timestamp COMMENT '立案日期', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `title` string COMMENT '标题', 
  `yj_code` string COMMENT '依据文号', 
  `yjdw` string COMMENT '依据单位', 
  `zxgg_id` string COMMENT '执行公告ID')
COMMENT '法海企业执行公告统计详细列表'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_ent_zxgg_detail_list'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049007', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049007')
;
DROP TABLE IF EXISTS adm_sys.fh_ent_zxgg_detail_other;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_ent_zxgg_detail_other`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `code` string COMMENT '返回code值', 
  `company_name` string COMMENT '公司名称', 
  `detail_remote_count` int COMMENT '详情远程条数', 
  `detail_success_count` int COMMENT '详情成功条数', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `grid_success_count` int COMMENT '网格成功条数', 
  `header_code` string COMMENT '返回code值', 
  `header_message` string COMMENT '信息', 
  `header_sign` string COMMENT '签名验证', 
  `query_max_count` int COMMENT '查询最大条数', 
  `query_remote_page` int COMMENT '查询远程页数', 
  `query_success_page` int COMMENT '查询成功页数', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `total_count` int COMMENT '所有信息数量', 
  `total_page_num` int COMMENT '所有信息总页码数')
COMMENT '法海企业执行公告统计其他详细信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_ent_zxgg_detail_other'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712825988')
;
DROP TABLE IF EXISTS adm_sys.fh_ent_zxgg_partys;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_ent_zxgg_partys`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `case_no_kwordt` string COMMENT '代字', 
  `case_statet` string COMMENT '案件状态', 
  `company_name` string COMMENT '公司名称', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `exec_money` decimal(38,8) COMMENT '执行金额', 
  `fm_report_id` string COMMENT '行内报告id', 
  `idcard_no` string COMMENT '证件号', 
  `party_type` string COMMENT '主体类型', 
  `pname` string COMMENT '当事人名称', 
  `rule_main_type` string COMMENT '大类', 
  `rule_sub_type` string COMMENT '小类', 
  `signal_desc` string COMMENT '信号描述', 
  `signal_rating` string COMMENT '信号等级', 
  `signal_rule_no` string COMMENT '规则编码', 
  `signal_rule_version` string COMMENT '规则版本', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `zxgg_id` string COMMENT '执行公告ID')
COMMENT '法海企业执行公告统计当事人信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_ent_zxgg_partys'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712825992')
;
DROP TABLE IF EXISTS adm_sys.fh_pe_ajlc_grid_list;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_pe_ajlc_grid_list`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `body` string COMMENT '内容', 
  `data_type` string COMMENT '数据类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `entry_id` string COMMENT '唯一的标识', 
  `fm_report_id` string COMMENT '行内报告id', 
  `id_card` string COMMENT '身份证号', 
  `match_ratio` decimal(38,8) COMMENT '个人匹配度', 
  `name` string COMMENT '姓名', 
  `sort_time` timestamp COMMENT '案件时间', 
  `sort_time_string` string COMMENT '案件时间', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `title` string COMMENT '标题', 
  `total_count` int COMMENT '所有信息数量')
COMMENT '法海个人案件流程主要信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_pe_ajlc_grid_list'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049007', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049007')
;
DROP TABLE IF EXISTS adm_sys.fh_pe_bgt_detail_grid_list;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_pe_bgt_detail_grid_list`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `body` string COMMENT '内容', 
  `data_type` string COMMENT '数据类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `entry_id` string COMMENT '唯一的标识', 
  `fm_report_id` string COMMENT '行内报告id', 
  `id_card` string COMMENT '证件号', 
  `match_ratio` double COMMENT '个人匹配度', 
  `name` string COMMENT '姓名', 
  `sort_time` timestamp COMMENT '立案时间', 
  `sort_time_string` string COMMENT '立案时间', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `title` string COMMENT '标题', 
  `total_count` int COMMENT '所有信息数量')
COMMENT '法海个人曝光台详细主要信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_pe_bgt_detail_grid_list'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049008', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049008')
;
DROP TABLE IF EXISTS adm_sys.fh_pe_bgt_detail_list;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_pe_bgt_detail_list`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `bgt_id` string COMMENT '曝光台ID', 
  `body` string COMMENT '内容', 
  `case_no` string COMMENT '案号', 
  `court` string COMMENT '法院', 
  `data_type` string COMMENT '数据类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `id_card` string COMMENT '证件号', 
  `name` string COMMENT '姓名', 
  `proposer` string COMMENT '申请人', 
  `sort_time` timestamp COMMENT '立案时间', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `title` string COMMENT '标题', 
  `yiju` string COMMENT '依据', 
  `yj_code` string COMMENT '依据文书')
COMMENT '法海个人曝光台详细信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_pe_bgt_detail_list'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049008', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049008')
;
DROP TABLE IF EXISTS adm_sys.fh_pe_bgt_grid_list;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_pe_bgt_grid_list`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `body` string COMMENT '内容', 
  `data_type` string COMMENT '数据类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `entry_id` string COMMENT '唯一的标识', 
  `fm_report_id` string COMMENT '行内报告id', 
  `id_card` string COMMENT '证件号', 
  `match_ratio` decimal(38,8) COMMENT '个人匹配度', 
  `name` string COMMENT '姓名', 
  `sign` string COMMENT '下架标识 0 下架  1/2/空  在架', 
  `sort_time` timestamp COMMENT '立案时间', 
  `sort_time_string` string COMMENT '立案时间', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `title` string COMMENT '标题', 
  `total_count` int COMMENT '所有信息数量')
COMMENT '法海个人曝光台主要信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_pe_bgt_grid_list'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049008', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049008')
;
DROP TABLE IF EXISTS adm_sys.fh_pe_bgt_partys;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_pe_bgt_partys`(
  `load_time` string COMMENT '数据加载时间', 
  `address` string COMMENT '地址', 
  `apply_id` string COMMENT '申请单ID', 
  `bgt_id` string COMMENT '曝光台ID', 
  `case_causet` string COMMENT '案由', 
  `case_no_kwordt` string COMMENT '代字', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `exec_money` string COMMENT '标的金额', 
  `fm_report_id` string COMMENT '行内报告id', 
  `id_card` string COMMENT '证件号', 
  `idcard_no` string COMMENT '证件号', 
  `name` string COMMENT '姓名', 
  `party_type` string COMMENT '主体类型', 
  `pname` string COMMENT '当事人名称', 
  `rule_main_type` string COMMENT '大类', 
  `rule_sub_type` string COMMENT '小类', 
  `signal_desc` string COMMENT '信号描述', 
  `signal_rating` string COMMENT '信号等级', 
  `signal_rule_no` string COMMENT '规则编码', 
  `signal_rule_version` string COMMENT '规则版本', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '法海个人曝光台当事人信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_pe_bgt_partys'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712831444')
;
DROP TABLE IF EXISTS adm_sys.fh_pe_cpws_detail_grid_list;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_pe_cpws_detail_grid_list`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `body` string COMMENT '内容', 
  `data_type` string COMMENT '数据类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `entry_id` string COMMENT '唯一的标识', 
  `fm_report_id` string COMMENT '行内报告id', 
  `id_card` string COMMENT '证件号', 
  `match_ratio` double COMMENT '个人匹配度', 
  `name` string COMMENT '姓名', 
  `sort_time` timestamp COMMENT '审结日期', 
  `sort_time_string` string COMMENT '审结日期', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `title` string COMMENT '标题', 
  `total_count` int COMMENT '所有信息数量')
COMMENT '法海个人裁判文书详细主要信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_pe_cpws_detail_grid_list'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049009', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049009')
;
DROP TABLE IF EXISTS adm_sys.fh_pe_cpws_detail_list;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_pe_cpws_detail_list`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `body` string COMMENT '内容', 
  `case_no` string COMMENT '案号', 
  `court` string COMMENT '法院', 
  `cpws_id` string COMMENT '裁判文书ID', 
  `data_type` string COMMENT '数据类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `id_card` string COMMENT '证件号', 
  `judge` string COMMENT '审判员', 
  `judge_result` string COMMENT '判决结果', 
  `name` string COMMENT '姓名', 
  `sort_time` timestamp COMMENT '审结日期', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `title` string COMMENT '标题', 
  `trial_procedure` string COMMENT '审理状态', 
  `yiju` string COMMENT '依据')
COMMENT '法海个人裁判文书详细信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_pe_cpws_detail_list'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049009', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049009')
;
DROP TABLE IF EXISTS adm_sys.fh_pe_cpws_grid_list;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_pe_cpws_grid_list`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `body` string COMMENT '内容', 
  `data_type` string COMMENT '数据类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `entry_id` string COMMENT '唯一的标识', 
  `fm_report_id` string COMMENT '行内报告id', 
  `id_card` string COMMENT '证件号', 
  `match_ratio` double COMMENT '个人匹配度', 
  `name` string COMMENT '姓名', 
  `sort_time` timestamp COMMENT '审结日期', 
  `sort_time_string` string COMMENT '审结日期', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `title` string COMMENT '标题', 
  `total_count` int COMMENT '所有信息数量')
COMMENT '法海个人裁判文书主要信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_pe_cpws_grid_list'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049009', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049009')
;
DROP TABLE IF EXISTS adm_sys.fh_pe_cpws_partys;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_pe_cpws_partys`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `birthday` timestamp COMMENT '当事人出生日期', 
  `bo_hui` string COMMENT '驳回标签', 
  `caf` int COMMENT '受理费', 
  `case_causet` string COMMENT '案由', 
  `case_no_kwordt` string COMMENT '代字', 
  `case_typet` string COMMENT '文书类型', 
  `cdk` string COMMENT '查冻扣标签', 
  `chai_chu` string COMMENT '拆除标签', 
  `che_su` string COMMENT '撤诉标签', 
  `court_rankt` string COMMENT '法院等级', 
  `court_typet` string COMMENT '法院类型', 
  `cpws_id` string COMMENT '裁判文书ID', 
  `diao_xiao` string COMMENT '吊销标签', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fa_kuan` string COMMENT '罚款标签', 
  `fm_report_id` string COMMENT '行内报告id', 
  `guo_hu` string COMMENT '过户标签', 
  `id_card` string COMMENT '证件号', 
  `jie_chucdk` string COMMENT '解除查冻扣标签', 
  `jing_gao` string COMMENT '警告标签', 
  `ju_liu` string COMMENT '拘留标签', 
  `law_office` string COMMENT '律师事务所', 
  `lawyer` string COMMENT '委托律师（辩护人）', 
  `mo_shou` string COMMENT '没收标签', 
  `name` string COMMENT '姓名', 
  `party_feet` double COMMENT '判决金额', 
  `party_positiont` string COMMENT '诉讼地位（原审）', 
  `party_resultt` string COMMENT '胜负关系', 
  `party_titlet` string COMMENT '当前称号', 
  `party_type` string COMMENT '主体类型', 
  `piao_juwx` string COMMENT '票据无效标签', 
  `pname` string COMMENT '当事人名称', 
  `po_chancz` string COMMENT '破产重整标签', 
  `po_chanqs` string COMMENT '破产清算标签', 
  `pochanhj` string COMMENT '破产和解标签', 
  `qang_zhi` string COMMENT '强制执行标签', 
  `qang_zhizx` string COMMENT '强制注销标签', 
  `qian_chu` string COMMENT '迁出标签', 
  `que_renwf` string COMMENT '确认违法标签', 
  `que_renwx` string COMMENT '确认无效标签', 
  `rule_main_type` string COMMENT '大类', 
  `rule_sub_type` string COMMENT '小类', 
  `shi_xin` string COMMENT '失信标签', 
  `signal_desc` string COMMENT '信号描述', 
  `signal_rating` string COMMENT '信号等级', 
  `signal_rule_no` string COMMENT '规则编码', 
  `signal_rule_version` string COMMENT '规则版本', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `ting_chanty` string COMMENT '停产停业标签', 
  `zhong_ben` string COMMENT '终结本次执行程序标签', 
  `zhong_zhi` string COMMENT '中止执行标签', 
  `zjzx` string COMMENT '终结执行标签')
COMMENT '法海个人裁判文书当事人信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_pe_cpws_partys'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049010', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049010')
;
DROP TABLE IF EXISTS adm_sys.fh_pe_fygg_detail_grid_list;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_pe_fygg_detail_grid_list`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `body` string COMMENT '内容', 
  `data_type` string COMMENT '数据类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `entry_id` string COMMENT '唯一的标识', 
  `fm_report_id` string COMMENT '行内报告id', 
  `id_card` string COMMENT '证件号', 
  `match_ratio` double COMMENT '个人匹配度', 
  `name` string COMMENT '姓名', 
  `sort_time` timestamp COMMENT '立案时间', 
  `sort_time_string` string COMMENT '立案时间', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `title` string COMMENT '标题', 
  `total_count` int COMMENT '所有信息数量')
COMMENT '法海个人法院公告详细主要信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_pe_fygg_detail_grid_list'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049010', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049010')
;
DROP TABLE IF EXISTS adm_sys.fh_pe_fygg_detail_list;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_pe_fygg_detail_list`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `body` string COMMENT '内容', 
  `case_no` string COMMENT '案号', 
  `court` string COMMENT '法院', 
  `data_type` string COMMENT '数据类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `fygg_id` string COMMENT '法院公告ID', 
  `id_card` string COMMENT '证件号', 
  `layout` string COMMENT '版面', 
  `name` string COMMENT '姓名', 
  `sort_time` timestamp COMMENT '立案时间', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `title` string COMMENT '标题')
COMMENT '法海个人法院公告详细信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_pe_fygg_detail_list'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049011', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049011')
;
DROP TABLE IF EXISTS adm_sys.fh_pe_fygg_grid_list;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_pe_fygg_grid_list`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `body` string COMMENT '内容', 
  `data_type` string COMMENT '数据类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `entry_id` string COMMENT '唯一的标识', 
  `fm_report_id` string COMMENT '行内报告id', 
  `id_card` string COMMENT '证件号', 
  `match_ratio` double COMMENT '个人匹配度', 
  `name` string COMMENT '姓名', 
  `sort_time` timestamp COMMENT '立案时间', 
  `sort_time_string` string COMMENT '立案时间', 
  `status_flag` string COMMENT '数据源请求消息', 
  `status_msg` string COMMENT '数据源请求标识位', 
  `title` string COMMENT '标题', 
  `total_count` int COMMENT '所有信息数量')
COMMENT '法海个人法院公告主要信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_pe_fygg_grid_list'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049011', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049011')
;
DROP TABLE IF EXISTS adm_sys.fh_pe_fygg_partys;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_pe_fygg_partys`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `case_causet` string COMMENT '案由', 
  `case_no_kwordt` string COMMENT '代字', 
  `court_rankt` string COMMENT '法院等级', 
  `court_typet` string COMMENT '法院类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `fygg_id` string COMMENT '法院公告ID', 
  `gg_typet` string COMMENT '公告类型', 
  `id_card` string COMMENT '证件号', 
  `name` string COMMENT '姓名', 
  `party_positiont` string COMMENT '诉讼地位（原审）', 
  `party_titlet` string COMMENT '当前称号', 
  `party_type` string COMMENT '主体类型', 
  `pname` string COMMENT '当事人名称', 
  `rule_main_type` string COMMENT '大类', 
  `rule_sub_type` string COMMENT '小类', 
  `signal_desc` string COMMENT '信号描述', 
  `signal_rating` string COMMENT '信号等级', 
  `signal_rule_no` string COMMENT '规则编码', 
  `signal_rule_version` string COMMENT '规则版本', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '法海个人法院公告当事人信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_pe_fygg_partys'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712808140')
;
DROP TABLE IF EXISTS adm_sys.fh_pe_ktgg_detail_grid_list;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_pe_ktgg_detail_grid_list`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `body` string COMMENT '内容', 
  `data_type` string COMMENT '数据类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `entry_id` string COMMENT '唯一的标识', 
  `fm_report_id` string COMMENT '行内报告id', 
  `id_card` string COMMENT '证件号', 
  `match_ratio` double COMMENT '个人匹配度', 
  `name` string COMMENT '姓名', 
  `sort_time` timestamp COMMENT '开庭时间', 
  `sort_time_string` string COMMENT '开庭时间', 
  `title` string COMMENT '标题', 
  `total_count` int COMMENT '所有信息数量')
COMMENT '法海个人开庭公告详细主要信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_pe_ktgg_detail_grid_list'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049012', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049012')
;
DROP TABLE IF EXISTS adm_sys.fh_pe_ktgg_detail_list;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_pe_ktgg_detail_list`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `body` string COMMENT '内容', 
  `case_no` string COMMENT '案号', 
  `court` string COMMENT '法院', 
  `courtroom` string COMMENT '法庭', 
  `data_type` string COMMENT '数据类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `id_card` string COMMENT '证件号', 
  `judge` string COMMENT '法官', 
  `ktgg_id` string COMMENT '开庭公告ID', 
  `name` string COMMENT '姓名', 
  `organizer` string COMMENT '组织者', 
  `sort_time` timestamp COMMENT '开庭时间', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `title` string COMMENT '标题')
COMMENT '法海个人开庭公告详细信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_pe_ktgg_detail_list'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049014', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049014')
;
DROP TABLE IF EXISTS adm_sys.fh_pe_ktgg_grid_list;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_pe_ktgg_grid_list`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `body` string COMMENT '内容', 
  `data_type` string COMMENT '数据类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `entry_id` string COMMENT '唯一的标识', 
  `fm_report_id` string COMMENT '行内报告id', 
  `id_card` string COMMENT '证件号', 
  `match_ratio` double COMMENT '个人匹配度', 
  `name` string COMMENT '姓名', 
  `sort_time` timestamp COMMENT '开庭时间', 
  `sort_time_string` string COMMENT '开庭时间', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `title` string COMMENT '标题', 
  `total_count` int COMMENT '所有信息数量')
COMMENT '法海个人开庭公告主要信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_pe_ktgg_grid_list'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049014', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049014')
;
DROP TABLE IF EXISTS adm_sys.fh_pe_ktgg_partys;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_pe_ktgg_partys`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `case_causet` string COMMENT '案由', 
  `case_no_kwordt` string COMMENT '代字', 
  `court_rankt` string COMMENT '法院等级', 
  `court_typet` string COMMENT '法院类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `id_card` string COMMENT '证件号', 
  `ktgg_id` string COMMENT '开庭公共ID', 
  `name` string COMMENT '姓名', 
  `party_positiont` string COMMENT '诉讼地位（原审）', 
  `party_titlet` string COMMENT '当前称号', 
  `party_type` string COMMENT '主体类型', 
  `pname` string COMMENT '当事人名称', 
  `rule_main_type` string COMMENT '大类', 
  `rule_sub_type` string COMMENT '小类', 
  `signal_desc` string COMMENT '信号描述', 
  `signal_rating` string COMMENT '信号等级', 
  `signal_rule_no` string COMMENT '规则编码', 
  `signal_rule_version` string COMMENT '规则版本', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '法海个人开庭公告当事人信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_pe_ktgg_partys'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712810466')
;
DROP TABLE IF EXISTS adm_sys.fh_pe_pmgg_detail_grid_list;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_pe_pmgg_detail_grid_list`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `body` string COMMENT '内容', 
  `data_type` string COMMENT '数据类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `entry_id` string COMMENT '唯一的标识', 
  `fm_report_id` string COMMENT '行内报告id', 
  `id_card` string COMMENT '证件号', 
  `match_ratio` double COMMENT '个人匹配度', 
  `name` string COMMENT '姓名', 
  `sort_time` timestamp COMMENT '拍卖时间', 
  `sort_time_string` string COMMENT '拍卖时间', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `title` string COMMENT '标题', 
  `total_count` int COMMENT '所有信息数量')
COMMENT '法海个人拍卖公告详细主要信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_pe_pmgg_detail_grid_list'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049015', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049015')
;
DROP TABLE IF EXISTS adm_sys.fh_pe_pmgg_detail_list;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_pe_pmgg_detail_list`(
  `load_time` string COMMENT '数据加载时间', 
  `address` string COMMENT '地址', 
  `apply_id` string COMMENT '申请单ID', 
  `auction_amount` double COMMENT '标的物起拍价', 
  `auction_type` string COMMENT '标的物性质', 
  `body` string COMMENT '内容', 
  `court` string COMMENT '执行法院', 
  `data_type` string COMMENT '数据类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `id_card` string COMMENT '证件号', 
  `id_card_no` string COMMENT '证件号', 
  `lot` string COMMENT '标的物名称', 
  `lot_info` string COMMENT '拍卖标的物详细描述', 
  `measure` string COMMENT '标的物面积', 
  `name` string COMMENT '姓名', 
  `pmgg_id` string COMMENT '拍卖公告ID', 
  `pname` string COMMENT '拍卖标的所有权人', 
  `post_time` timestamp COMMENT '发布日期', 
  `power_no` string COMMENT '拍卖标的权证号', 
  `sort_time` timestamp COMMENT '拍卖时间', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `title` string COMMENT '标题')
COMMENT '法海个人拍卖公告详细信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_pe_pmgg_detail_list'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049015', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049015')
;
DROP TABLE IF EXISTS adm_sys.fh_pe_pmgg_grid_list;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_pe_pmgg_grid_list`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `body` string COMMENT '内容', 
  `data_type` string COMMENT '数据类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `entry_id` string COMMENT '唯一的标识', 
  `fm_report_id` string COMMENT '行内报告id', 
  `id_card` string COMMENT '证件号', 
  `match_ratio` decimal(38,8) COMMENT '个人匹配度', 
  `name` string COMMENT '姓名', 
  `sort_time` timestamp COMMENT '拍卖时间', 
  `sort_time_string` string COMMENT '拍卖时间', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `title` string COMMENT '标题', 
  `total_count` int COMMENT '所有信息数量')
COMMENT '法海个人拍卖公告主要信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_pe_pmgg_grid_list'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049016', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049016')
;
DROP TABLE IF EXISTS adm_sys.fh_pe_satparty_chufa_detail_list;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_pe_satparty_chufa_detail_list`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `authority` string COMMENT '局（政府单位）', 
  `body` string COMMENT '内容', 
  `data_type` string COMMENT '数据类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `event_name` string COMMENT '事件名称', 
  `event_result` string COMMENT '事件结果', 
  `fm_report_id` string COMMENT '行内报告id', 
  `id_card` string COMMENT '证件号', 
  `legal_representative` string COMMENT '企业法定代表人', 
  `lr_idcard` string COMMENT '法人身份证号码', 
  `money` double COMMENT '处罚金额', 
  `name` string COMMENT '姓名', 
  `pname` string COMMENT '企业名称', 
  `post_time` timestamp COMMENT '发布时间', 
  `rule_main_type` string COMMENT '大类', 
  `rule_sub_type` string COMMENT '小类', 
  `satparty_chufa_id` string COMMENT '涉税处罚公示ID', 
  `signal_desc` string COMMENT '信号描述', 
  `signal_rating` string COMMENT '信号等级', 
  `signal_rule_no` string COMMENT '规则编码', 
  `signal_rule_version` string COMMENT '规则版本', 
  `sort_time` timestamp COMMENT '处罚时间', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `taxpayer_id` string COMMENT '税务登记号', 
  `title` string COMMENT '标题')
COMMENT '法海个人涉税处罚公示详细信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_pe_satparty_chufa_detail_list'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049016', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049016')
;
DROP TABLE IF EXISTS adm_sys.fh_pe_satparty_chufa_grid_list;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_pe_satparty_chufa_grid_list`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `body` string COMMENT '内容', 
  `data_type` string COMMENT '数据类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `entry_id` string COMMENT '唯一的标识', 
  `fm_report_id` string COMMENT '行内报告id', 
  `id_card` string COMMENT '证件号', 
  `match_ratio` decimal(38,8) COMMENT '个人匹配度', 
  `name` string COMMENT '姓名', 
  `sort_time` timestamp COMMENT '处罚时间', 
  `sort_time_string` string COMMENT '处罚时间', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `title` string COMMENT '标题', 
  `total_count` int COMMENT '所有信息数量')
COMMENT '法海个人涉税处罚公示主要信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_pe_satparty_chufa_grid_list'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049016', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049016')
;
DROP TABLE IF EXISTS adm_sys.fh_pe_sfcd_detail_grid_list;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_pe_sfcd_detail_grid_list`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `body` string COMMENT '内容', 
  `data_type` string COMMENT '数据类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `entry_id` string COMMENT '唯一的标识', 
  `fm_report_id` string COMMENT '行内报告id', 
  `id_card` string COMMENT '证件号', 
  `match_ratio` double COMMENT '个人匹配度', 
  `name` string COMMENT '姓名', 
  `sort_time` timestamp COMMENT '审结时间', 
  `sort_time_string` string COMMENT '审结时间', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `title` string COMMENT '标题', 
  `total_count` int COMMENT '所有信息数量')
COMMENT '法海个人司法查冻扣详细主要信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_pe_sfcd_detail_grid_list'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049017', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049017')
;
DROP TABLE IF EXISTS adm_sys.fh_pe_sfcd_detail_list;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_pe_sfcd_detail_list`(
  `load_time` string COMMENT '数据加载时间', 
  `action` string COMMENT '处置类别', 
  `apply_id` string COMMENT '申请单ID', 
  `body` string COMMENT '内容', 
  `case_no` string COMMENT '案号', 
  `court` string COMMENT '审理法院', 
  `data_type` string COMMENT '数据类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `event_date` timestamp COMMENT '事件日期', 
  `fm_report_id` string COMMENT '行内报告id', 
  `id_card` string COMMENT '证件号', 
  `money` double COMMENT '金额（元）', 
  `name` string COMMENT '姓名', 
  `object_name` string COMMENT '标的名称', 
  `object_type` string COMMENT '标的类型', 
  `pname` string COMMENT '当事人名称', 
  `post_time` timestamp COMMENT '发布时间', 
  `sifacdk_id` string COMMENT '司法查冻扣ID', 
  `sort_time` timestamp COMMENT '审结时间', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `title` string COMMENT '标题')
COMMENT '法海个人司法查冻扣详细信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_pe_sfcd_detail_list'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049017', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049017')
;
DROP TABLE IF EXISTS adm_sys.fh_pe_sfcd_grid_list;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_pe_sfcd_grid_list`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `body` string COMMENT '内容', 
  `data_type` string COMMENT '数据类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `entry_id` string COMMENT '唯一的标识', 
  `fm_report_id` string COMMENT '行内报告id', 
  `id_card` string COMMENT '证件号', 
  `match_ratio` decimal(38,8) COMMENT '个人匹配度', 
  `name` string COMMENT '姓名', 
  `sort_time` timestamp COMMENT '审结时间', 
  `sort_time_string` string COMMENT '审结时间', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `title` string COMMENT '标题', 
  `total_count` int COMMENT '所有信息数量')
COMMENT '法海个人司法查冻扣主要信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_pe_sfcd_grid_list'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049018', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049018')
;
DROP TABLE IF EXISTS adm_sys.fh_pe_sfss_detail_other;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_pe_sfss_detail_other`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `code` string COMMENT '返回code值', 
  `detail_remote_count` int COMMENT '详情远程条数', 
  `detail_success_count` int COMMENT '详情成功条数', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `grid_success_count` int COMMENT '网格成功条数', 
  `header_code` string COMMENT '返回code值', 
  `header_message` string COMMENT '信息', 
  `header_sign` string COMMENT '签名验证', 
  `id_card` string COMMENT '证件号', 
  `name` string COMMENT '姓名', 
  `query_max_count` int COMMENT '查询最大条数', 
  `query_remote_page` int COMMENT '查询远程页数', 
  `query_success_page` int COMMENT '查询成功页数', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `total_count` int COMMENT '所有信息数量', 
  `total_page_num` int COMMENT '所有信息总页码数')
COMMENT '法海个人司法涉诉详情其他信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_pe_sfss_detail_other'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049019', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049019')
;
DROP TABLE IF EXISTS adm_sys.fh_pe_sfss_other;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_pe_sfss_other`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `code` string COMMENT '返回code值', 
  `detail_remote_count` int COMMENT '详情远程条数', 
  `detail_success_count` int COMMENT '详情成功条数', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `grid_success_count` int COMMENT '网格成功条数', 
  `header_code` string COMMENT '返回code值', 
  `header_message` string COMMENT '信息', 
  `header_sign` string COMMENT '签名验证', 
  `id_card` string COMMENT '证件号', 
  `name` string COMMENT '姓名', 
  `query_max_count` int COMMENT '查询最大条数', 
  `query_remote_page` int COMMENT '查询远程页数', 
  `query_success_page` int COMMENT '查询成功页数', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `total_count` int COMMENT '所有信息数量', 
  `total_page_num` int COMMENT '所有信息总页码数')
COMMENT '法海个人司法涉诉其他信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_pe_sfss_other'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826017')
;
DROP TABLE IF EXISTS adm_sys.fh_pe_sxgg_detail_grid_list;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_pe_sxgg_detail_grid_list`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `body` string COMMENT '内容', 
  `data_type` string COMMENT '数据类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `entry_id` string COMMENT '唯一的标识', 
  `fm_report_id` string COMMENT '行内报告id', 
  `id_card` string COMMENT '证件号', 
  `match_ratio` double COMMENT '个人匹配度', 
  `name` string COMMENT '姓名', 
  `sort_time` timestamp COMMENT '立案时间', 
  `sort_time_string` string COMMENT '立案时间', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `title` string COMMENT '标题', 
  `total_count` int COMMENT '所有信息数量')
COMMENT '法海个人失信公告详细主要信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_pe_sxgg_detail_grid_list'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049019', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049019')
;
DROP TABLE IF EXISTS adm_sys.fh_pe_sxgg_detail_list;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_pe_sxgg_detail_list`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `body` string COMMENT '内容', 
  `case_no` string COMMENT '案号', 
  `court` string COMMENT '法院名称', 
  `data_type` string COMMENT '数据类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `id_card` string COMMENT '证件号', 
  `name` string COMMENT '姓名', 
  `post_time` timestamp COMMENT '发布时间', 
  `shixin_id` string COMMENT '失信ID', 
  `sort_time` timestamp COMMENT '立案时间', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `yiwu` string COMMENT '义务', 
  `yj_code` string COMMENT '依据文号', 
  `yjdw` string COMMENT '依据单位')
COMMENT '法海个人失信公告详细信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_pe_sxgg_detail_list'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049020', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049020')
;
DROP TABLE IF EXISTS adm_sys.fh_pe_sxgg_grid_list;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_pe_sxgg_grid_list`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `body` string COMMENT '内容', 
  `data_type` string COMMENT '数据类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `entry_id` string COMMENT '唯一的标识', 
  `fm_report_id` string COMMENT '行内报告id', 
  `id_card` string COMMENT '证件号', 
  `match_ratio` double COMMENT '个人匹配度', 
  `name` string COMMENT '姓名', 
  `sort_time` timestamp COMMENT '立案时间', 
  `sort_time_string` string COMMENT '立案时间', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `title` string COMMENT '标题', 
  `total_count` int COMMENT '所有信息数量')
COMMENT '法海个人失信公告主要信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_pe_sxgg_grid_list'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049020', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049020')
;
DROP TABLE IF EXISTS adm_sys.fh_pe_sxgg_partys;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_pe_sxgg_partys`(
  `load_time` string COMMENT '数据加载时间', 
  `age` int COMMENT '年龄', 
  `apply_id` string COMMENT '申请单ID', 
  `case_no_kwordt` string COMMENT '代字', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `id_card` string COMMENT '证件号', 
  `idcard_no` string COMMENT '证件号', 
  `jtqx` string COMMENT '具体情形', 
  `lxqkt` string COMMENT '履行情况', 
  `money` double COMMENT '涉案金额', 
  `name` string COMMENT '姓名', 
  `party_type` string COMMENT '主体类型', 
  `pname` string COMMENT '当事人名称', 
  `province` string COMMENT '省份', 
  `rule_main_type` string COMMENT '大类', 
  `rule_sub_type` string COMMENT '小类', 
  `shixin_id` string COMMENT '失信公告ID', 
  `signal_desc` string COMMENT '信号描述', 
  `signal_rating` string COMMENT '信号等级', 
  `signal_rule_no` string COMMENT '规则编码', 
  `signal_rule_version` string COMMENT '规则版本', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '法海个人失信公告当事人信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_pe_sxgg_partys'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049020', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049020')
;
DROP TABLE IF EXISTS adm_sys.fh_pe_zxgg_detail_grid_list;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_pe_zxgg_detail_grid_list`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `body` string COMMENT '内容', 
  `data_type` string COMMENT '数据类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `entry_id` string COMMENT '唯一的标识', 
  `fm_report_id` string COMMENT '行内报告id', 
  `id_card` string COMMENT '证件号', 
  `match_ratio` double COMMENT '个人匹配度', 
  `name` string COMMENT '姓名', 
  `sort_time` timestamp COMMENT '立案日期', 
  `sort_time_string` string COMMENT '立案日期', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `title` string COMMENT '标题', 
  `total_count` int COMMENT '所有信息数量')
COMMENT '法海个人执行公告详细主要信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_pe_zxgg_detail_grid_list'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049021', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049021')
;
DROP TABLE IF EXISTS adm_sys.fh_pe_zxgg_detail_list;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_pe_zxgg_detail_list`(
  `load_time` string COMMENT '数据加载时间', 
  `address` string COMMENT '地址', 
  `apply_id` string COMMENT '申请单ID', 
  `body` string COMMENT '内容', 
  `case_no` string COMMENT '案号', 
  `close_date` timestamp COMMENT '终本日期', 
  `court` string COMMENT '法院名称', 
  `data_type` string COMMENT '数据类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `id_card` string COMMENT '证件号', 
  `name` string COMMENT '姓名', 
  `proposer` string COMMENT '申请人', 
  `sort_time` timestamp COMMENT '立案日期', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `title` string COMMENT '标题', 
  `yj_code` string COMMENT '依据文号', 
  `yjdw` string COMMENT '依据单位', 
  `zxgg_id` string COMMENT '执行公告ID')
COMMENT '法海个人执行公告详细信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_pe_zxgg_detail_list'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049021', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049021')
;
DROP TABLE IF EXISTS adm_sys.fh_pe_zxgg_grid_list;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_pe_zxgg_grid_list`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `body` string COMMENT '内容', 
  `data_type` string COMMENT '数据类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `entry_id` string COMMENT '唯一的标识', 
  `fm_report_id` string COMMENT '行内报告id', 
  `id_card` string COMMENT '证件号', 
  `match_ratio` double COMMENT '个人匹配度', 
  `name` string COMMENT '姓名', 
  `sort_time` timestamp COMMENT '立案日期', 
  `sort_time_string` string COMMENT '立案日期', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `title` string COMMENT '标题', 
  `total_count` int COMMENT '所有信息数量')
COMMENT '法海个人执行公告主要信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_pe_zxgg_grid_list'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049022', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049022')
;
DROP TABLE IF EXISTS adm_sys.fh_pe_zxgg_partys;
CREATE TABLE IF NOT EXISTS `adm_sys.fh_pe_zxgg_partys`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `case_no_kwordt` string COMMENT '代字', 
  `case_statet` string COMMENT '案件状态', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `exec_money` double COMMENT '执行金额', 
  `fm_report_id` string COMMENT '行内报告id', 
  `id_card` string COMMENT '证件号', 
  `idcard_no` string COMMENT '证件号', 
  `name` string COMMENT '姓名', 
  `party_type` string COMMENT '主体类型', 
  `pname` string COMMENT '当事人名称', 
  `rule_main_type` string COMMENT '大类', 
  `rule_sub_type` string COMMENT '小类', 
  `signal_desc` string COMMENT '信号描述', 
  `signal_rating` string COMMENT '信号等级', 
  `signal_rule_no` string COMMENT '规则编码', 
  `signal_rule_version` string COMMENT '规则版本', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `zxgg_id` string COMMENT '执行公告ID')
COMMENT '法海个人执行公告当事人信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/fh_pe_zxgg_partys'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049022', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049022')
;
DROP TABLE IF EXISTS adm_sys.hzph_credit_score_b1_record;
CREATE TABLE IF NOT EXISTS `adm_sys.hzph_credit_score_b1_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `create_date` timestamp COMMENT '创建时间', 
  `data` decimal(38,8) COMMENT '返回结果', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `error_code` string COMMENT '返回状态码', 
  `error_msg` string COMMENT '返回状态码信息', 
  `fm_report_id` string COMMENT '行内报告id', 
  `seq_no` string COMMENT '流水号', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '恒智普惠信用评分B1'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/hzph_credit_score_b1_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049022', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049022')
;
DROP TABLE IF EXISTS adm_sys.lygr_credit_score_record;
CREATE TABLE IF NOT EXISTS `adm_sys.lygr_credit_score_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `lr_fmyh_b` decimal(38,8) COMMENT '类型为B时返回', 
  `lr_fmyh_d` decimal(38,8) COMMENT '类型为D时返回', 
  `message` string COMMENT '第三方返回结果状态码描述', 
  `result_code` int COMMENT '第三方返回结果状态码', 
  `status_flag` int COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息', 
  `transaction_id` string COMMENT '事务id', 
  `xgb_fmyh_a` decimal(38,8) COMMENT '类型为A时返回', 
  `xgb_fmyh_c` decimal(38,8) COMMENT '类型为C时返回')
COMMENT '联洋国融定制信用评分'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/lygr_credit_score_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049023', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049023')
;
DROP TABLE IF EXISTS adm_sys.pd_bankcard4ele_record;
CREATE TABLE IF NOT EXISTS `adm_sys.pd_bankcard4ele_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `comprs` string COMMENT '响应报文体是否压缩：1压缩 0不压缩', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `flag` string COMMENT '取值范围：0和1；0：查无 1：查得；', 
  `fm_report_id` string COMMENT '行内报告id', 
  `pvbe_valid` string COMMENT '00:一致； 02：认证不一致，此卡已过期、卡号无效； 03：认证不一致，认证未通过； 04：认证不一致,当前提交数量过多,请降低提交频率； 08：认证不一致，持卡人信息有误或卡状态异常； 09：认证不一致，未开通无卡支付； 10：认证受限；', 
  `resp_cd` string COMMENT '第三方返回结果状态码', 
  `resp_msg` string COMMENT '第三方返回结果状态码描述', 
  `rqst_id` string COMMENT '请求报文头的rqst_id', 
  `status_flag` int COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息')
COMMENT '朴道银行卡四要素验证信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/pd_bankcard4ele_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826027')
;
DROP TABLE IF EXISTS adm_sys.pd_numbe_score_dz04_record;
CREATE TABLE IF NOT EXISTS `adm_sys.pd_numbe_score_dz04_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `pid` string COMMENT '电话邦产品码', 
  `resp_cd` string COMMENT '第三方返回结果状态码', 
  `resp_msg` string COMMENT '第三方返回结果状态码描述', 
  `score` int COMMENT '号码分,[0-999]', 
  `status` int COMMENT '电话邦单个分数产品结果状态码', 
  `status_flag` int COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息')
COMMENT '朴道号码定制分-模拟贷中标准分04（电话邦）'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/pd_numbe_score_dz04_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049024', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049024')
;
DROP TABLE IF EXISTS adm_sys.pd_port_apply_st_record;
CREATE TABLE IF NOT EXISTS `adm_sys.pd_port_apply_st_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `comprs` string COMMENT '响应报文体是否压缩：1压缩0不压缩', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `flag` string COMMENT '取值范围：0和1；0：查无；1：查得；', 
  `fm_report_id` string COMMENT '行内报告id', 
  `ppdi_d15_cell_allnum` decimal(38,8) COMMENT '通过手机号查询，近15天总申请次数', 
  `ppdi_d15_cell_bank_allnum` decimal(38,8) COMMENT '通过手机号查询，近15天在银行总申请次数', 
  `ppdi_d15_cell_bank_night_allnum` decimal(38,8) COMMENT '通过手机号查询，近15天在银行夜间（01：00-06：00）申请次数', 
  `ppdi_d15_cell_bank_night_orgnum` decimal(38,8) COMMENT '通过手机号查询，近15天在银行夜间（01：00-06：00）申请机构数', 
  `ppdi_d15_cell_bank_orgnum` decimal(38,8) COMMENT '通过手机号查询，近15天在银行总申请机构数', 
  `ppdi_d15_cell_bank_week_allnum` decimal(38,8) COMMENT '通过手机号查询，近15天在银行周末申请次数', 
  `ppdi_d15_cell_bank_week_orgnum` decimal(38,8) COMMENT '通过手机号查询，近15天在银行周末申请机构数', 
  `ppdi_d15_cell_nbank_allnum` decimal(38,8) COMMENT '通过手机号查询，近15天在非银行总申请次数', 
  `ppdi_d15_cell_nbank_auto_allnum` decimal(38,8) COMMENT '通过手机号查询，近15天在非银-持牌汽车金融申请次数', 
  `ppdi_d15_cell_nbank_auto_orgnum` decimal(38,8) COMMENT '通过手机号查询，近15天在非银-持牌汽车金融申请机构数', 
  `ppdi_d15_cell_nbank_cons_allnum` decimal(38,8) COMMENT '通过手机号查询，近15天在非银-持牌消费金融申请次数', 
  `ppdi_d15_cell_nbank_cons_orgnum` decimal(38,8) COMMENT '通过手机号查询，近15天在非银-持牌消费金融申请机构数', 
  `ppdi_d15_cell_nbank_fin_allnum` decimal(38,8) COMMENT '通过手机号查询，近15天在非银-持牌融资租赁申请次数', 
  `ppdi_d15_cell_nbank_fin_orgnum` decimal(38,8) COMMENT '通过手机号查询，近15天在非银-持牌融资租赁申请机构数', 
  `ppdi_d15_cell_nbank_loan_allnum` decimal(38,8) COMMENT '通过手机号查询，近15天在非银-持牌小贷申请次数', 
  `ppdi_d15_cell_nbank_loan_orgnum` decimal(38,8) COMMENT '通过手机号查询，近15天在非银-持牌小贷申请机构数', 
  `ppdi_d15_cell_nbank_night_allnum` decimal(38,8) COMMENT '通过手机号查询，近15天在非银夜间（01：00-06：00）申请次数', 
  `ppdi_d15_cell_nbank_night_orgnum` decimal(38,8) COMMENT '通过手机号查询，近15天在非银夜间（01：00-06：00）申请机构数', 
  `ppdi_d15_cell_nbank_nloan_allnum` decimal(38,8) COMMENT '通过手机号查询，近15天在非银-持牌网络小贷申请次数', 
  `ppdi_d15_cell_nbank_nloan_orgnum` decimal(38,8) COMMENT '通过手机号查询，近15天在非银-持牌网络小贷申请机构数', 
  `ppdi_d15_cell_nbank_orgnum` decimal(38,8) COMMENT '通过手机号查询，近15天在非银行总申请机构数', 
  `ppdi_d15_cell_nbank_other_allnum` decimal(38,8) COMMENT '通过手机号查询，近15天在非银-其他申请次数', 
  `ppdi_d15_cell_nbank_other_orgnum` decimal(38,8) COMMENT '通过手机号查询，近15天在非银-其他申请机构数', 
  `ppdi_d15_cell_nbank_safe_allnum` decimal(38,8) COMMENT '通过手机号查询，近15天在非银-持牌信托申请次数', 
  `ppdi_d15_cell_nbank_safe_orgnum` decimal(38,8) COMMENT '通过手机号查询，近15天在非银-持牌信托申请机构数', 
  `ppdi_d15_cell_nbank_week_allnum` decimal(38,8) COMMENT '通过手机号查询，近15天在非银行周末申请次数', 
  `ppdi_d15_cell_nbank_week_orgnum` decimal(38,8) COMMENT '通过手机号查询，近15天在非银行周末申请机构数', 
  `ppdi_d15_cell_orgnum` decimal(38,8) COMMENT '通过手机号查询，近15天总申请机构数', 
  `ppdi_d15_id_allnum` decimal(38,8) COMMENT '通过身份证号查询，近15天总申请次数', 
  `ppdi_d15_id_bank_allnum` decimal(38,8) COMMENT '通过身份证号查询，近15天在银行总申请次数', 
  `ppdi_d15_id_bank_night_allnum` decimal(38,8) COMMENT '通过身份证号查询，近15天在银行夜间（01：00-06：00）申请次数', 
  `ppdi_d15_id_bank_night_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近15天在银行夜间（01：00-06：00）申请机构数', 
  `ppdi_d15_id_bank_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近15天在银行总申请机构数', 
  `ppdi_d15_id_bank_week_allnum` decimal(38,8) COMMENT '通过身份证号查询，近15天在银行周末申请次数', 
  `ppdi_d15_id_bank_week_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近15天在银行周末申请机构数', 
  `ppdi_d15_id_nbank_allnum` decimal(38,8) COMMENT '通过身份证号查询，近15天在非银行总申请次数', 
  `ppdi_d15_id_nbank_auto_allnum` decimal(38,8) COMMENT '通过身份证号查询，近15天在非银-持牌汽车金融申请次数', 
  `ppdi_d15_id_nbank_auto_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近15天在非银-持牌汽车金融申请机构数', 
  `ppdi_d15_id_nbank_cons_allnum` decimal(38,8) COMMENT '通过身份证号查询，近15天在非银-持牌消费金融申请次数', 
  `ppdi_d15_id_nbank_cons_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近15天在非银-持牌消费金融申请机构数', 
  `ppdi_d15_id_nbank_fin_allnum` decimal(38,8) COMMENT '通过身份证号查询，近15天在非银-持牌融资租赁申请次数', 
  `ppdi_d15_id_nbank_fin_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近15天在非银-持牌融资租赁申请机构数', 
  `ppdi_d15_id_nbank_loan_allnum` decimal(38,8) COMMENT '通过身份证号查询，近15天在非银-持牌小贷申请次数', 
  `ppdi_d15_id_nbank_loan_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近15天在非银-持牌小贷申请机构数', 
  `ppdi_d15_id_nbank_night_allnum` decimal(38,8) COMMENT '通过身份证号查询，近15天在非银夜间（01：00-06：00）申请次数', 
  `ppdi_d15_id_nbank_night_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近15天在非银夜间（01：00-06：00）申请机构数', 
  `ppdi_d15_id_nbank_nloan_allnum` decimal(38,8) COMMENT '通过身份证号查询，近15天在非银-持牌网络小贷申请次数', 
  `ppdi_d15_id_nbank_nloan_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近15天在非银-持牌网络小贷申请机构数', 
  `ppdi_d15_id_nbank_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近15天在非银行总申请机构数', 
  `ppdi_d15_id_nbank_other_allnum` decimal(38,8) COMMENT '通过身份证号查询，近15天在非银-其他申请次数', 
  `ppdi_d15_id_nbank_other_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近15天在非银-其他申请机构数', 
  `ppdi_d15_id_nbank_safe_allnum` decimal(38,8) COMMENT '通过身份证号查询，近15天在非银-持牌信托申请次数', 
  `ppdi_d15_id_nbank_safe_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近15天在非银-持牌信托申请机构数', 
  `ppdi_d15_id_nbank_week_allnum` decimal(38,8) COMMENT '通过身份证号查询，近15天在非银行周末申请次数', 
  `ppdi_d15_id_nbank_week_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近15天在非银行周末申请机构数', 
  `ppdi_d15_id_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近15天总申请机构数', 
  `ppdi_d3_cell_allnum` decimal(38,8) COMMENT '通过手机号查询，近3天总申请次数', 
  `ppdi_d3_cell_bank_allnum` decimal(38,8) COMMENT '通过手机号查询，近3天在银行总申请次数', 
  `ppdi_d3_cell_bank_night_allnum` decimal(38,8) COMMENT '通过手机号查询，近3天在银行夜间（01：00-06：00）申请次数', 
  `ppdi_d3_cell_bank_night_orgnum` decimal(38,8) COMMENT '通过手机号查询，近3天在银行夜间（01：00-06：00）申请机构数', 
  `ppdi_d3_cell_bank_orgnum` decimal(38,8) COMMENT '通过手机号查询，近3天在银行总申请机构数', 
  `ppdi_d3_cell_bank_week_allnum` decimal(38,8) COMMENT '通过手机号查询，近3天在银行周末申请次数', 
  `ppdi_d3_cell_bank_week_orgnum` decimal(38,8) COMMENT '通过手机号查询，近3天在银行周末申请机构数', 
  `ppdi_d3_cell_nbank_allnum` decimal(38,8) COMMENT '通过手机号查询，近3天在非银行总申请次数', 
  `ppdi_d3_cell_nbank_auto_allnum` decimal(38,8) COMMENT '通过手机号查询，近3天在非银-持牌汽车金融申请次数', 
  `ppdi_d3_cell_nbank_auto_orgnum` decimal(38,8) COMMENT '通过手机号查询，近3天在非银-持牌汽车金融申请机构数', 
  `ppdi_d3_cell_nbank_cons_allnum` decimal(38,8) COMMENT '通过手机号查询，近3天在非银-持牌消费金融申请次数', 
  `ppdi_d3_cell_nbank_cons_orgnum` decimal(38,8) COMMENT '通过手机号查询，近3天在非银-持牌消费金融申请机构数', 
  `ppdi_d3_cell_nbank_fin_allnum` decimal(38,8) COMMENT '通过手机号查询，近3天在非银-持牌融资租赁申请次数', 
  `ppdi_d3_cell_nbank_fin_orgnum` decimal(38,8) COMMENT '通过手机号查询，近3天在非银-持牌融资租赁申请机构数', 
  `ppdi_d3_cell_nbank_loan_allnum` decimal(38,8) COMMENT '通过手机号查询，近3天在非银-持牌小贷申请次数', 
  `ppdi_d3_cell_nbank_loan_orgnum` decimal(38,8) COMMENT '通过手机号查询，近3天在非银-持牌小贷申请机构数', 
  `ppdi_d3_cell_nbank_night_allnum` decimal(38,8) COMMENT '通过手机号查询，近3天在非银夜间（01：00-06：00）申请次数', 
  `ppdi_d3_cell_nbank_night_orgnum` decimal(38,8) COMMENT '通过手机号查询，近3天在非银夜间（01：00-06：00）申请机构数', 
  `ppdi_d3_cell_nbank_nloan_allnum` decimal(38,8) COMMENT '通过手机号查询，近3天在非银-持牌网络小贷申请次数', 
  `ppdi_d3_cell_nbank_nloan_orgnum` decimal(38,8) COMMENT '通过手机号查询，近3天在非银-持牌网络小贷申请机构数', 
  `ppdi_d3_cell_nbank_orgnum` decimal(38,8) COMMENT '通过手机号查询，近3天在非银行总申请机构数', 
  `ppdi_d3_cell_nbank_other_allnum` decimal(38,8) COMMENT '通过手机号查询，近3天在非银-其他申请次数', 
  `ppdi_d3_cell_nbank_other_orgnum` decimal(38,8) COMMENT '通过手机号查询，近3天在非银-其他申请机构数', 
  `ppdi_d3_cell_nbank_safe_allnum` decimal(38,8) COMMENT '通过手机号查询，近3天在非银-持牌信托申请次数', 
  `ppdi_d3_cell_nbank_safe_orgnum` decimal(38,8) COMMENT '通过手机号查询，近3天在非银-持牌信托申请机构数', 
  `ppdi_d3_cell_nbank_week_allnum` decimal(38,8) COMMENT '通过手机号查询，近3天在非银行周末申请次数', 
  `ppdi_d3_cell_nbank_week_orgnum` decimal(38,8) COMMENT '通过手机号查询，近3天在非银行周末申请机构数', 
  `ppdi_d3_cell_orgnum` decimal(38,8) COMMENT '通过手机号查询，近3天总申请机构数', 
  `ppdi_d3_id_allnum` decimal(38,8) COMMENT '通过身份证号查询，近3天总申请次数', 
  `ppdi_d3_id_bank_allnum` decimal(38,8) COMMENT '通过身份证号查询，近3天在银行总申请次数', 
  `ppdi_d3_id_bank_night_allnum` decimal(38,8) COMMENT '通过身份证号查询，近3天在银行夜间（01：00-06：00）申请次数', 
  `ppdi_d3_id_bank_night_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近3天在银行夜间（01：00-06：00）申请机构数', 
  `ppdi_d3_id_bank_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近3天在银行总申请机构数', 
  `ppdi_d3_id_bank_week_allnum` decimal(38,8) COMMENT '通过身份证号查询，近3天在银行周末申请次数', 
  `ppdi_d3_id_bank_week_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近3天在银行周末申请机构数', 
  `ppdi_d3_id_nbank_allnum` decimal(38,8) COMMENT '通过身份证号查询，近3天在非银行总申请次数', 
  `ppdi_d3_id_nbank_auto_allnum` decimal(38,8) COMMENT '通过身份证号查询，近3天在非银-持牌汽车金融申请次数', 
  `ppdi_d3_id_nbank_auto_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近3天在非银-持牌汽车金融申请机构数', 
  `ppdi_d3_id_nbank_cons_allnum` decimal(38,8) COMMENT '通过身份证号查询，近3天在非银-持牌消费金融申请次数', 
  `ppdi_d3_id_nbank_cons_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近3天在非银-持牌消费金融申请机构数', 
  `ppdi_d3_id_nbank_fin_allnum` decimal(38,8) COMMENT '通过身份证号查询，近3天在非银-持牌融资租赁申请次数', 
  `ppdi_d3_id_nbank_fin_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近3天在非银-持牌融资租赁申请机构数', 
  `ppdi_d3_id_nbank_loan_allnum` decimal(38,8) COMMENT '通过身份证号查询，近3天在非银-持牌小贷申请次数', 
  `ppdi_d3_id_nbank_loan_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近3天在非银-持牌小贷申请机构数', 
  `ppdi_d3_id_nbank_night_allnum` decimal(38,8) COMMENT '通过身份证号查询，近3天在非银夜间（01：00-06：00）申请次数', 
  `ppdi_d3_id_nbank_night_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近3天在非银夜间（01：00-06：00）申请机构数', 
  `ppdi_d3_id_nbank_nloan_allnum` decimal(38,8) COMMENT '通过身份证号查询，近3天在非银-持牌网络小贷申请次数', 
  `ppdi_d3_id_nbank_nloan_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近3天在非银-持牌网络小贷申请机构数', 
  `ppdi_d3_id_nbank_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近3天在非银行总申请机构数', 
  `ppdi_d3_id_nbank_other_allnum` decimal(38,8) COMMENT '通过身份证号查询，近3天在非银-其他申请次数', 
  `ppdi_d3_id_nbank_other_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近3天在非银-其他申请机构数', 
  `ppdi_d3_id_nbank_safe_allnum` decimal(38,8) COMMENT '通过身份证号查询，近3天在非银-持牌信托申请次数', 
  `ppdi_d3_id_nbank_safe_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近3天在非银-持牌信托申请机构数', 
  `ppdi_d3_id_nbank_week_allnum` decimal(38,8) COMMENT '通过身份证号查询，近3天在非银行周末申请次数', 
  `ppdi_d3_id_nbank_week_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近3天在非银行周末申请机构数', 
  `ppdi_d3_id_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近3天总申请机构数', 
  `ppdi_d7_cell_allnum` decimal(38,8) COMMENT '通过手机号查询，近7天总申请次数', 
  `ppdi_d7_cell_bank_allnum` decimal(38,8) COMMENT '通过手机号查询，近7天在银行总申请次数', 
  `ppdi_d7_cell_bank_night_allnum` decimal(38,8) COMMENT '通过手机号查询，近7天在银行夜间（01：00-06：00）申请次数', 
  `ppdi_d7_cell_bank_night_orgnum` decimal(38,8) COMMENT '通过手机号查询，近7天在银行夜间（01：00-06：00）申请机构数', 
  `ppdi_d7_cell_bank_orgnum` decimal(38,8) COMMENT '通过手机号查询，近7天在银行总申请机构数', 
  `ppdi_d7_cell_bank_week_allnum` decimal(38,8) COMMENT '通过手机号查询，近7天在银行周末申请次数', 
  `ppdi_d7_cell_bank_week_orgnum` decimal(38,8) COMMENT '通过手机号查询，近7天在银行周末申请机构数', 
  `ppdi_d7_cell_nbank_allnum` decimal(38,8) COMMENT '通过手机号查询，近7天在非银行总申请次数', 
  `ppdi_d7_cell_nbank_auto_allnum` decimal(38,8) COMMENT '通过手机号查询，近7天在非银-持牌汽车金融申请次数', 
  `ppdi_d7_cell_nbank_auto_orgnum` decimal(38,8) COMMENT '通过手机号查询，近7天在非银-持牌汽车金融申请机构数', 
  `ppdi_d7_cell_nbank_cons_allnum` decimal(38,8) COMMENT '通过手机号查询，近7天在非银-持牌消费金融申请次数', 
  `ppdi_d7_cell_nbank_cons_orgnum` decimal(38,8) COMMENT '通过手机号查询，近7天在非银-持牌消费金融申请机构数', 
  `ppdi_d7_cell_nbank_fin_allnum` decimal(38,8) COMMENT '通过手机号查询，近7天在非银-持牌融资租赁申请次数', 
  `ppdi_d7_cell_nbank_fin_orgnum` decimal(38,8) COMMENT '通过手机号查询，近7天在非银-持牌融资租赁申请机构数', 
  `ppdi_d7_cell_nbank_loan_allnum` decimal(38,8) COMMENT '通过手机号查询，近7天在非银-持牌小贷申请次数', 
  `ppdi_d7_cell_nbank_loan_orgnum` decimal(38,8) COMMENT '通过手机号查询，近7天在非银-持牌小贷申请机构数', 
  `ppdi_d7_cell_nbank_night_allnum` decimal(38,8) COMMENT '通过手机号查询，近7天在非银夜间（01：00-06：00）申请次数', 
  `ppdi_d7_cell_nbank_night_orgnum` decimal(38,8) COMMENT '通过手机号查询，近7天在非银夜间（01：00-06：00）申请机构数', 
  `ppdi_d7_cell_nbank_nloan_allnum` decimal(38,8) COMMENT '通过手机号查询，近7天在非银-持牌网络小贷申请次数', 
  `ppdi_d7_cell_nbank_nloan_orgnum` decimal(38,8) COMMENT '通过手机号查询，近7天在非银-持牌网络小贷申请机构数', 
  `ppdi_d7_cell_nbank_orgnum` decimal(38,8) COMMENT '通过手机号查询，近7天在非银行总申请机构数', 
  `ppdi_d7_cell_nbank_other_allnum` decimal(38,8) COMMENT '通过手机号查询，近7天在非银-其他申请次数', 
  `ppdi_d7_cell_nbank_other_orgnum` decimal(38,8) COMMENT '通过手机号查询，近7天在非银-其他申请机构数', 
  `ppdi_d7_cell_nbank_safe_allnum` decimal(38,8) COMMENT '通过手机号查询，近7天在非银-持牌信托申请次数', 
  `ppdi_d7_cell_nbank_safe_orgnum` decimal(38,8) COMMENT '通过手机号查询，近7天在非银-持牌信托申请机构数', 
  `ppdi_d7_cell_nbank_week_allnum` decimal(38,8) COMMENT '通过手机号查询，近7天在非银行周末申请次数', 
  `ppdi_d7_cell_nbank_week_orgnum` decimal(38,8) COMMENT '通过手机号查询，近7天在非银行周末申请机构数', 
  `ppdi_d7_cell_orgnum` decimal(38,8) COMMENT '通过手机号查询，近7天总申请机构数', 
  `ppdi_d7_id_allnum` decimal(38,8) COMMENT '通过身份证号查询，近7天总申请次数', 
  `ppdi_d7_id_bank_allnum` decimal(38,8) COMMENT '通过身份证号查询，近7天在银行总申请次数', 
  `ppdi_d7_id_bank_night_allnum` decimal(38,8) COMMENT '通过身份证号查询，近7天在银行夜间（01：00-06：00）申请次数', 
  `ppdi_d7_id_bank_night_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近7天在银行夜间（01：00-06：00）申请机构数', 
  `ppdi_d7_id_bank_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近7天在银行总申请机构数', 
  `ppdi_d7_id_bank_week_allnum` decimal(38,8) COMMENT '通过身份证号查询，近7天在银行周末申请次数', 
  `ppdi_d7_id_bank_week_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近7天在银行周末申请机构数', 
  `ppdi_d7_id_nbank_allnum` decimal(38,8) COMMENT '通过身份证号查询，近7天在非银行总申请次数', 
  `ppdi_d7_id_nbank_auto_allnum` decimal(38,8) COMMENT '通过身份证号查询，近7天在非银-持牌汽车金融申请次数', 
  `ppdi_d7_id_nbank_auto_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近7天在非银-持牌汽车金融申请机构数', 
  `ppdi_d7_id_nbank_cons_allnum` decimal(38,8) COMMENT '通过身份证号查询，近7天在非银-持牌消费金融申请次数', 
  `ppdi_d7_id_nbank_cons_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近7天在非银-持牌消费金融申请机构数', 
  `ppdi_d7_id_nbank_fin_allnum` decimal(38,8) COMMENT '通过身份证号查询，近7天在非银-持牌融资租赁申请次数', 
  `ppdi_d7_id_nbank_fin_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近7天在非银-持牌融资租赁申请机构数', 
  `ppdi_d7_id_nbank_loan_allnum` decimal(38,8) COMMENT '通过身份证号查询，近7天在非银-持牌小贷申请次数', 
  `ppdi_d7_id_nbank_loan_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近7天在非银-持牌小贷申请机构数', 
  `ppdi_d7_id_nbank_night_allnum` decimal(38,8) COMMENT '通过身份证号查询，近7天在非银夜间（01：00-06：00）申请次数', 
  `ppdi_d7_id_nbank_night_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近7天在非银夜间（01：00-06：00）申请机构数', 
  `ppdi_d7_id_nbank_nloan_allnum` decimal(38,8) COMMENT '通过身份证号查询，近7天在非银-持牌网络小贷申请次数', 
  `ppdi_d7_id_nbank_nloan_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近7天在非银-持牌网络小贷申请机构数', 
  `ppdi_d7_id_nbank_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近7天在非银行总申请机构数', 
  `ppdi_d7_id_nbank_other_allnum` decimal(38,8) COMMENT '通过身份证号查询，近7天在非银-其他申请次数', 
  `ppdi_d7_id_nbank_other_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近7天在非银-其他申请机构数', 
  `ppdi_d7_id_nbank_safe_allnum` decimal(38,8) COMMENT '通过身份证号查询，近7天在非银-持牌信托申请次数', 
  `ppdi_d7_id_nbank_safe_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近7天在非银-持牌信托申请机构数', 
  `ppdi_d7_id_nbank_week_allnum` decimal(38,8) COMMENT '通过身份证号查询，近7天在非银行周末申请次数', 
  `ppdi_d7_id_nbank_week_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近7天在非银行周末申请机构数', 
  `ppdi_d7_id_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近7天总申请机构数', 
  `ppdi_m12_cell_allnum` decimal(38,8) COMMENT '通过手机号查询，近12个月总申请次数', 
  `ppdi_m12_cell_bank_allnum` decimal(38,8) COMMENT '通过手机号查询，近12个月在银行总申请次数', 
  `ppdi_m12_cell_bank_night_allnum` decimal(38,8) COMMENT '通过手机号查询，近12个月在银行夜间（01：00-06：00）申请次数', 
  `ppdi_m12_cell_bank_night_orgnum` decimal(38,8) COMMENT '通过手机号查询，近12个月在银行夜间（01：00-06：00）申请机构数', 
  `ppdi_m12_cell_bank_orgnum` decimal(38,8) COMMENT '通过手机号查询，近12个月在银行总申请机构数', 
  `ppdi_m12_cell_bank_week_allnum` decimal(38,8) COMMENT '通过手机号查询，近12个月在银行周末申请次数', 
  `ppdi_m12_cell_bank_week_orgnum` decimal(38,8) COMMENT '通过手机号查询，近12个月在银行周末申请机构数', 
  `ppdi_m12_cell_nbank_allnum` decimal(38,8) COMMENT '通过手机号查询，近12个月在非银行总申请次数', 
  `ppdi_m12_cell_nbank_auto_allnum` decimal(38,8) COMMENT '通过手机号查询，近12个月在非银-持牌汽车金融申请次数', 
  `ppdi_m12_cell_nbank_auto_orgnum` decimal(38,8) COMMENT '通过手机号查询，近12个月在非银-持牌汽车金融申请机构数', 
  `ppdi_m12_cell_nbank_cons_allnum` decimal(38,8) COMMENT '通过手机号查询，近12个月在非银-持牌消费金融申请次数', 
  `ppdi_m12_cell_nbank_cons_orgnum` decimal(38,8) COMMENT '通过手机号查询，近12个月在非银-持牌消费金融申请机构数', 
  `ppdi_m12_cell_nbank_fin_allnum` decimal(38,8) COMMENT '通过手机号查询，近12个月在非银-持牌融资租赁申请次数', 
  `ppdi_m12_cell_nbank_fin_orgnum` decimal(38,8) COMMENT '通过手机号查询，近12个月在非银-持牌融资租赁申请机构数', 
  `ppdi_m12_cell_nbank_loan_allnum` decimal(38,8) COMMENT '通过手机号查询，近12个月在非银-持牌小贷申请次数', 
  `ppdi_m12_cell_nbank_loan_orgnum` decimal(38,8) COMMENT '通过手机号查询，近12个月在非银-持牌小贷申请机构数', 
  `ppdi_m12_cell_nbank_night_allnum` decimal(38,8) COMMENT '通过手机号查询，近12个月在非银夜间（01：00-06：00）申请次数', 
  `ppdi_m12_cell_nbank_night_orgnum` decimal(38,8) COMMENT '通过手机号查询，近12个月在非银夜间（01：00-06：00）申请机构数', 
  `ppdi_m12_cell_nbank_nloan_allnum` decimal(38,8) COMMENT '通过手机号查询，近12个月在非银-持牌网络小贷申请次数', 
  `ppdi_m12_cell_nbank_nloan_orgnum` decimal(38,8) COMMENT '通过手机号查询，近12个月在非银-持牌网络小贷申请机构数', 
  `ppdi_m12_cell_nbank_orgnum` decimal(38,8) COMMENT '通过手机号查询，近12个月在非银行总申请机构数', 
  `ppdi_m12_cell_nbank_other_allnum` decimal(38,8) COMMENT '通过手机号查询，近12个月在非银-其他申请次数', 
  `ppdi_m12_cell_nbank_other_orgnum` decimal(38,8) COMMENT '通过手机号查询，近12个月在非银-其他申请机构数', 
  `ppdi_m12_cell_nbank_safe_allnum` decimal(38,8) COMMENT '通过手机号查询，近12个月在非银-持牌信托申请次数', 
  `ppdi_m12_cell_nbank_safe_orgnum` decimal(38,8) COMMENT '通过手机号查询，近12个月在非银-持牌信托申请机构数', 
  `ppdi_m12_cell_nbank_week_allnum` decimal(38,8) COMMENT '通过手机号查询，近12个月在非银行周末申请次数', 
  `ppdi_m12_cell_nbank_week_orgnum` decimal(38,8) COMMENT '通过手机号查询，近12个月在非银行周末申请机构数', 
  `ppdi_m12_cell_orgnum` decimal(38,8) COMMENT '通过手机号查询，近12个月总申请机构数', 
  `ppdi_m12_id_allnum` decimal(38,8) COMMENT '通过身份证号查询，近12个月总申请次数', 
  `ppdi_m12_id_bank_allnum` decimal(38,8) COMMENT '通过身份证号查询，近12个月在银行总申请次数', 
  `ppdi_m12_id_bank_night_allnum` decimal(38,8) COMMENT '通过身份证号查询，近12个月在银行夜间（01：00-06：00）申请次数', 
  `ppdi_m12_id_bank_night_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近12个月在银行夜间（01：00-06：00）申请机构数', 
  `ppdi_m12_id_bank_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近12个月在银行总申请机构数', 
  `ppdi_m12_id_bank_week_allnum` decimal(38,8) COMMENT '通过身份证号查询，近12个月在银行周末申请次数', 
  `ppdi_m12_id_bank_week_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近12个月在银行周末申请机构数', 
  `ppdi_m12_id_nbank_allnum` decimal(38,8) COMMENT '通过身份证号查询，近12个月在非银行总申请次数', 
  `ppdi_m12_id_nbank_auto_allnum` decimal(38,8) COMMENT '通过身份证号查询，近12个月在非银-持牌汽车金融申请次数', 
  `ppdi_m12_id_nbank_auto_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近12个月在非银-持牌汽车金融申请机构数', 
  `ppdi_m12_id_nbank_cons_allnum` decimal(38,8) COMMENT '通过身份证号查询，近12个月在非银-持牌消费金融申请次数', 
  `ppdi_m12_id_nbank_cons_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近12个月在非银-持牌消费金融申请机构数', 
  `ppdi_m12_id_nbank_fin_allnum` decimal(38,8) COMMENT '通过身份证号查询，近12个月在非银-持牌融资租赁申请次数', 
  `ppdi_m12_id_nbank_fin_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近12个月在非银-持牌融资租赁申请机构数', 
  `ppdi_m12_id_nbank_loan_allnum` decimal(38,8) COMMENT '通过身份证号查询，近12个月在非银-持牌小贷申请次数', 
  `ppdi_m12_id_nbank_loan_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近12个月在非银-持牌小贷申请机构数', 
  `ppdi_m12_id_nbank_night_allnum` decimal(38,8) COMMENT '通过身份证号查询，近12个月在非银夜间（01：00-06：00）申请次数', 
  `ppdi_m12_id_nbank_night_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近12个月在非银夜间（01：00-06：00）申请机构数', 
  `ppdi_m12_id_nbank_nloan_allnum` decimal(38,8) COMMENT '通过身份证号查询，近12个月在非银-持牌网络小贷申请次数', 
  `ppdi_m12_id_nbank_nloan_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近12个月在非银-持牌网络小贷申请机构数', 
  `ppdi_m12_id_nbank_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近12个月在非银行总申请机构数', 
  `ppdi_m12_id_nbank_other_allnum` decimal(38,8) COMMENT '通过身份证号查询，近12个月在非银-其他申请次数', 
  `ppdi_m12_id_nbank_other_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近12个月在非银-其他申请机构数', 
  `ppdi_m12_id_nbank_safe_allnum` decimal(38,8) COMMENT '通过身份证号查询，近12个月在非银-持牌信托申请次数', 
  `ppdi_m12_id_nbank_safe_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近12个月在非银-持牌信托申请机构数', 
  `ppdi_m12_id_nbank_week_allnum` decimal(38,8) COMMENT '通过身份证号查询，近12个月在非银行周末申请次数', 
  `ppdi_m12_id_nbank_week_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近12个月在非银行周末申请机构数', 
  `ppdi_m12_id_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近12个月总申请机构数', 
  `ppdi_m1_cell_allnum` decimal(38,8) COMMENT '通过手机号查询，近1个月总申请次数', 
  `ppdi_m1_cell_bank_allnum` decimal(38,8) COMMENT '通过手机号查询，近1个月在银行总申请次数', 
  `ppdi_m1_cell_bank_night_allnum` decimal(38,8) COMMENT '通过手机号查询，近1个月在银行夜间（01：00-06：00）申请次数', 
  `ppdi_m1_cell_bank_night_orgnum` decimal(38,8) COMMENT '通过手机号查询，近1个月在银行夜间（01：00-06：00）申请机构数', 
  `ppdi_m1_cell_bank_orgnum` decimal(38,8) COMMENT '通过手机号查询，近1个月在银行总申请机构数', 
  `ppdi_m1_cell_bank_week_allnum` decimal(38,8) COMMENT '通过手机号查询，近1个月在银行周末申请次数', 
  `ppdi_m1_cell_bank_week_orgnum` decimal(38,8) COMMENT '通过手机号查询，近1个月在银行周末申请机构数', 
  `ppdi_m1_cell_nbank_allnum` decimal(38,8) COMMENT '通过手机号查询，近1个月在非银行总申请次数', 
  `ppdi_m1_cell_nbank_auto_allnum` decimal(38,8) COMMENT '通过手机号查询，近1个月在非银-持牌汽车金融申请次数', 
  `ppdi_m1_cell_nbank_auto_orgnum` decimal(38,8) COMMENT '通过手机号查询，近1个月在非银-持牌汽车金融申请机构数', 
  `ppdi_m1_cell_nbank_cons_allnum` decimal(38,8) COMMENT '通过手机号查询，近1个月在非银-持牌消费金融申请次数', 
  `ppdi_m1_cell_nbank_cons_orgnum` decimal(38,8) COMMENT '通过手机号查询，近1个月在非银-持牌消费金融申请机构数', 
  `ppdi_m1_cell_nbank_fin_allnum` decimal(38,8) COMMENT '通过手机号查询，近1个月在非银-持牌融资租赁申请次数', 
  `ppdi_m1_cell_nbank_fin_orgnum` decimal(38,8) COMMENT '通过手机号查询，近1个月在非银-持牌融资租赁申请机构数', 
  `ppdi_m1_cell_nbank_loan_allnum` decimal(38,8) COMMENT '通过手机号查询，近1个月在非银-持牌小贷申请次数', 
  `ppdi_m1_cell_nbank_loan_orgnum` decimal(38,8) COMMENT '通过手机号查询，近1个月在非银-持牌小贷申请机构数', 
  `ppdi_m1_cell_nbank_night_allnum` decimal(38,8) COMMENT '通过手机号查询，近1个月在非银夜间（01：00-06：00）申请次数', 
  `ppdi_m1_cell_nbank_night_orgnum` decimal(38,8) COMMENT '通过手机号查询，近1个月在非银夜间（01：00-06：00）申请机构数', 
  `ppdi_m1_cell_nbank_nloan_allnum` decimal(38,8) COMMENT '通过手机号查询，近1个月在非银-持牌网络小贷申请次数', 
  `ppdi_m1_cell_nbank_nloan_orgnum` decimal(38,8) COMMENT '通过手机号查询，近1个月在非银-持牌网络小贷申请机构数', 
  `ppdi_m1_cell_nbank_orgnum` decimal(38,8) COMMENT '通过手机号查询，近1个月在非银行总申请机构数', 
  `ppdi_m1_cell_nbank_other_allnum` decimal(38,8) COMMENT '通过手机号查询，近1个月在非银-其他申请次数', 
  `ppdi_m1_cell_nbank_other_orgnum` decimal(38,8) COMMENT '通过手机号查询，近1个月在非银-其他申请机构数', 
  `ppdi_m1_cell_nbank_safe_allnum` decimal(38,8) COMMENT '通过手机号查询，近1个月在非银-持牌信托申请次数', 
  `ppdi_m1_cell_nbank_safe_orgnum` decimal(38,8) COMMENT '通过手机号查询，近1个月在非银-持牌信托申请机构数', 
  `ppdi_m1_cell_nbank_week_allnum` decimal(38,8) COMMENT '通过手机号查询，近1个月在非银行周末申请次数', 
  `ppdi_m1_cell_nbank_week_orgnum` decimal(38,8) COMMENT '通过手机号查询，近1个月在非银行周末申请机构数', 
  `ppdi_m1_cell_orgnum` decimal(38,8) COMMENT '通过手机号查询，近1个月总申请机构数', 
  `ppdi_m1_id_allnum` decimal(38,8) COMMENT '通过身份证号查询，近1个月总申请次数', 
  `ppdi_m1_id_bank_allnum` decimal(38,8) COMMENT '通过身份证号查询，近1个月在银行总申请次数', 
  `ppdi_m1_id_bank_night_allnum` decimal(38,8) COMMENT '通过身份证号查询，近1个月在银行夜间（01：00-06：00）申请次数', 
  `ppdi_m1_id_bank_night_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近1个月在银行夜间（01：00-06：00）申请机构数', 
  `ppdi_m1_id_bank_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近1个月在银行总申请机构数', 
  `ppdi_m1_id_bank_week_allnum` decimal(38,8) COMMENT '通过身份证号查询，近1个月在银行周末申请次数', 
  `ppdi_m1_id_bank_week_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近1个月在银行周末申请机构数', 
  `ppdi_m1_id_nbank_allnum` decimal(38,8) COMMENT '通过身份证号查询，近1个月在非银行总申请次数', 
  `ppdi_m1_id_nbank_auto_allnum` decimal(38,8) COMMENT '通过身份证号查询，近1个月在非银-持牌汽车金融申请次数', 
  `ppdi_m1_id_nbank_auto_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近1个月在非银-持牌汽车金融申请机构数', 
  `ppdi_m1_id_nbank_cons_allnum` decimal(38,8) COMMENT '通过身份证号查询，近1个月在非银-持牌消费金融申请次数', 
  `ppdi_m1_id_nbank_cons_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近1个月在非银-持牌消费金融申请机构数', 
  `ppdi_m1_id_nbank_fin_allnum` decimal(38,8) COMMENT '通过身份证号查询，近1个月在非银-持牌融资租赁申请次数', 
  `ppdi_m1_id_nbank_fin_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近1个月在非银-持牌融资租赁申请机构数', 
  `ppdi_m1_id_nbank_loan_allnum` decimal(38,8) COMMENT '通过身份证号查询，近1个月在非银-持牌小贷申请次数', 
  `ppdi_m1_id_nbank_loan_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近1个月在非银-持牌小贷申请机构数', 
  `ppdi_m1_id_nbank_night_allnum` decimal(38,8) COMMENT '通过身份证号查询，近1个月在非银夜间（01：00-06：00）申请次数', 
  `ppdi_m1_id_nbank_night_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近1个月在非银夜间（01：00-06：00）申请机构数', 
  `ppdi_m1_id_nbank_nloan_allnum` decimal(38,8) COMMENT '通过身份证号查询，近1个月在非银-持牌网络小贷申请次数', 
  `ppdi_m1_id_nbank_nloan_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近1个月在非银-持牌网络小贷申请机构数', 
  `ppdi_m1_id_nbank_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近1个月在非银行总申请机构数', 
  `ppdi_m1_id_nbank_other_allnum` decimal(38,8) COMMENT '通过身份证号查询，近1个月在非银-其他申请次数', 
  `ppdi_m1_id_nbank_other_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近1个月在非银-其他申请机构数', 
  `ppdi_m1_id_nbank_safe_allnum` decimal(38,8) COMMENT '通过身份证号查询，近1个月在非银-持牌信托申请次数', 
  `ppdi_m1_id_nbank_safe_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近1个月在非银-持牌信托申请机构数', 
  `ppdi_m1_id_nbank_week_allnum` decimal(38,8) COMMENT '通过身份证号查询，近1个月在非银行周末申请次数', 
  `ppdi_m1_id_nbank_week_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近1个月在非银行周末申请机构数', 
  `ppdi_m1_id_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近1个月总申请机构数', 
  `ppdi_m3_cell_allnum` decimal(38,8) COMMENT '通过手机号查询，近3个月总申请次数', 
  `ppdi_m3_cell_bank_allnum` decimal(38,8) COMMENT '通过手机号查询，近3个月在银行总申请次数', 
  `ppdi_m3_cell_bank_night_allnum` decimal(38,8) COMMENT '通过手机号查询，近3个月在银行夜间（01：00-06：00）申请次数', 
  `ppdi_m3_cell_bank_night_orgnum` decimal(38,8) COMMENT '通过手机号查询，近3个月在银行夜间（01：00-06：00）申请机构数', 
  `ppdi_m3_cell_bank_orgnum` decimal(38,8) COMMENT '通过手机号查询，近3个月在银行总申请机构数', 
  `ppdi_m3_cell_bank_week_allnum` decimal(38,8) COMMENT '通过手机号查询，近3个月在银行周末申请次数', 
  `ppdi_m3_cell_bank_week_orgnum` decimal(38,8) COMMENT '通过手机号查询，近3个月在银行周末申请机构数', 
  `ppdi_m3_cell_nbank_allnum` decimal(38,8) COMMENT '通过手机号查询，近3个月在非银行总申请次数', 
  `ppdi_m3_cell_nbank_auto_allnum` decimal(38,8) COMMENT '通过手机号查询，近3个月在非银-持牌汽车金融申请次数', 
  `ppdi_m3_cell_nbank_auto_orgnum` decimal(38,8) COMMENT '通过手机号查询，近3个月在非银-持牌汽车金融申请机构数', 
  `ppdi_m3_cell_nbank_cons_allnum` decimal(38,8) COMMENT '通过手机号查询，近3个月在非银-持牌消费金融申请次数', 
  `ppdi_m3_cell_nbank_cons_orgnum` decimal(38,8) COMMENT '通过手机号查询，近3个月在非银-持牌消费金融申请机构数', 
  `ppdi_m3_cell_nbank_fin_allnum` decimal(38,8) COMMENT '通过手机号查询，近3个月在非银-持牌融资租赁申请次数', 
  `ppdi_m3_cell_nbank_fin_orgnum` decimal(38,8) COMMENT '通过手机号查询，近3个月在非银-持牌融资租赁申请机构数', 
  `ppdi_m3_cell_nbank_loan_allnum` decimal(38,8) COMMENT '通过手机号查询，近3个月在非银-持牌小贷申请次数', 
  `ppdi_m3_cell_nbank_loan_orgnum` decimal(38,8) COMMENT '通过手机号查询，近3个月在非银-持牌小贷申请机构数', 
  `ppdi_m3_cell_nbank_night_allnum` decimal(38,8) COMMENT '通过手机号查询，近3个月在非银夜间（01：00-06：00）申请次数', 
  `ppdi_m3_cell_nbank_night_orgnum` decimal(38,8) COMMENT '通过手机号查询，近3个月在非银夜间（01：00-06：00）申请机构数', 
  `ppdi_m3_cell_nbank_nloan_allnum` decimal(38,8) COMMENT '通过手机号查询，近3个月在非银-持牌网络小贷申请次数', 
  `ppdi_m3_cell_nbank_nloan_orgnum` decimal(38,8) COMMENT '通过手机号查询，近3个月在非银-持牌网络小贷申请机构数', 
  `ppdi_m3_cell_nbank_orgnum` decimal(38,8) COMMENT '通过手机号查询，近3个月在非银行总申请机构数', 
  `ppdi_m3_cell_nbank_other_allnum` decimal(38,8) COMMENT '通过手机号查询，近3个月在非银-其他申请次数', 
  `ppdi_m3_cell_nbank_other_orgnum` decimal(38,8) COMMENT '通过手机号查询，近3个月在非银-其他申请机构数', 
  `ppdi_m3_cell_nbank_safe_allnum` decimal(38,8) COMMENT '通过手机号查询，近3个月在非银-持牌信托申请次数', 
  `ppdi_m3_cell_nbank_safe_orgnum` decimal(38,8) COMMENT '通过手机号查询，近3个月在非银-持牌信托申请机构数', 
  `ppdi_m3_cell_nbank_week_allnum` decimal(38,8) COMMENT '通过手机号查询，近3个月在非银行周末申请次数', 
  `ppdi_m3_cell_nbank_week_orgnum` decimal(38,8) COMMENT '通过手机号查询，近3个月在非银行周末申请机构数', 
  `ppdi_m3_cell_orgnum` decimal(38,8) COMMENT '通过手机号查询，近3个月总申请机构数', 
  `ppdi_m3_id_allnum` decimal(38,8) COMMENT '通过身份证号查询，近3个月总申请次数', 
  `ppdi_m3_id_bank_allnum` decimal(38,8) COMMENT '通过身份证号查询，近3个月在银行总申请次数', 
  `ppdi_m3_id_bank_night_allnum` decimal(38,8) COMMENT '通过身份证号查询，近3个月在银行夜间（01：00-06：00）申请次数', 
  `ppdi_m3_id_bank_night_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近3个月在银行夜间（01：00-06：00）申请机构数', 
  `ppdi_m3_id_bank_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近3个月在银行总申请机构数', 
  `ppdi_m3_id_bank_week_allnum` decimal(38,8) COMMENT '通过身份证号查询，近3个月在银行周末申请次数', 
  `ppdi_m3_id_bank_week_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近3个月在银行周末申请机构数', 
  `ppdi_m3_id_nbank_allnum` decimal(38,8) COMMENT '通过身份证号查询，近3个月在非银行总申请次数', 
  `ppdi_m3_id_nbank_auto_allnum` decimal(38,8) COMMENT '通过身份证号查询，近3个月在非银-持牌汽车金融申请次数', 
  `ppdi_m3_id_nbank_auto_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近3个月在非银-持牌汽车金融申请机构数', 
  `ppdi_m3_id_nbank_cons_allnum` decimal(38,8) COMMENT '通过身份证号查询，近3个月在非银-持牌消费金融申请次数', 
  `ppdi_m3_id_nbank_cons_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近3个月在非银-持牌消费金融申请机构数', 
  `ppdi_m3_id_nbank_fin_allnum` decimal(38,8) COMMENT '通过身份证号查询，近3个月在非银-持牌融资租赁申请次数', 
  `ppdi_m3_id_nbank_fin_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近3个月在非银-持牌融资租赁申请机构数', 
  `ppdi_m3_id_nbank_loan_allnum` decimal(38,8) COMMENT '通过身份证号查询，近3个月在非银-持牌小贷申请次数', 
  `ppdi_m3_id_nbank_loan_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近3个月在非银-持牌小贷申请机构数', 
  `ppdi_m3_id_nbank_night_allnum` decimal(38,8) COMMENT '通过身份证号查询，近3个月在非银夜间（01：00-06：00）申请次数', 
  `ppdi_m3_id_nbank_night_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近3个月在非银夜间（01：00-06：00）申请机构数', 
  `ppdi_m3_id_nbank_nloan_allnum` decimal(38,8) COMMENT '通过身份证号查询，近3个月在非银-持牌网络小贷申请次数', 
  `ppdi_m3_id_nbank_nloan_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近3个月在非银-持牌网络小贷申请机构数', 
  `ppdi_m3_id_nbank_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近3个月在非银行总申请机构数', 
  `ppdi_m3_id_nbank_other_allnum` decimal(38,8) COMMENT '通过身份证号查询，近3个月在非银-其他申请次数', 
  `ppdi_m3_id_nbank_other_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近3个月在非银-其他申请机构数', 
  `ppdi_m3_id_nbank_safe_allnum` decimal(38,8) COMMENT '通过身份证号查询，近3个月在非银-持牌信托申请次数', 
  `ppdi_m3_id_nbank_safe_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近3个月在非银-持牌信托申请机构数', 
  `ppdi_m3_id_nbank_week_allnum` decimal(38,8) COMMENT '通过身份证号查询，近3个月在非银行周末申请次数', 
  `ppdi_m3_id_nbank_week_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近3个月在非银行周末申请机构数', 
  `ppdi_m3_id_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近3个月总申请机构数', 
  `ppdi_m6_cell_allnum` decimal(38,8) COMMENT '通过手机号查询，近6个月总申请次数', 
  `ppdi_m6_cell_bank_allnum` decimal(38,8) COMMENT '通过手机号查询，近6个月在银行总申请次数', 
  `ppdi_m6_cell_bank_night_allnum` decimal(38,8) COMMENT '通过手机号查询，近6个月在银行夜间（01：00-06：00）申请次数', 
  `ppdi_m6_cell_bank_night_orgnum` decimal(38,8) COMMENT '通过手机号查询，近6个月在银行夜间（01：00-06：00）申请机构数', 
  `ppdi_m6_cell_bank_orgnum` decimal(38,8) COMMENT '通过手机号查询，近6个月在银行总申请机构数', 
  `ppdi_m6_cell_bank_week_allnum` decimal(38,8) COMMENT '通过手机号查询，近6个月在银行周末申请次数', 
  `ppdi_m6_cell_bank_week_orgnum` decimal(38,8) COMMENT '通过手机号查询，近6个月在银行周末申请机构数', 
  `ppdi_m6_cell_nbank_allnum` decimal(38,8) COMMENT '通过手机号查询，近6个月在非银行总申请次数', 
  `ppdi_m6_cell_nbank_auto_allnum` decimal(38,8) COMMENT '通过手机号查询，近6个月在非银-持牌汽车金融申请次数', 
  `ppdi_m6_cell_nbank_auto_orgnum` decimal(38,8) COMMENT '通过手机号查询，近6个月在非银-持牌汽车金融申请机构数', 
  `ppdi_m6_cell_nbank_cons_allnum` decimal(38,8) COMMENT '通过手机号查询，近6个月在非银-持牌消费金融申请次数', 
  `ppdi_m6_cell_nbank_cons_orgnum` decimal(38,8) COMMENT '通过手机号查询，近6个月在非银-持牌消费金融申请机构数', 
  `ppdi_m6_cell_nbank_fin_allnum` decimal(38,8) COMMENT '通过手机号查询，近6个月在非银-持牌融资租赁申请次数', 
  `ppdi_m6_cell_nbank_fin_orgnum` decimal(38,8) COMMENT '通过手机号查询，近6个月在非银-持牌融资租赁申请机构数', 
  `ppdi_m6_cell_nbank_loan_allnum` decimal(38,8) COMMENT '通过手机号查询，近6个月在非银-持牌小贷申请次数', 
  `ppdi_m6_cell_nbank_loan_orgnum` decimal(38,8) COMMENT '通过手机号查询，近6个月在非银-持牌小贷申请机构数', 
  `ppdi_m6_cell_nbank_night_allnum` decimal(38,8) COMMENT '通过手机号查询，近6个月在非银夜间（01：00-06：00）申请次数', 
  `ppdi_m6_cell_nbank_night_orgnum` decimal(38,8) COMMENT '通过手机号查询，近6个月在非银夜间（01：00-06：00）申请机构数', 
  `ppdi_m6_cell_nbank_nloan_allnum` decimal(38,8) COMMENT '通过手机号查询，近6个月在非银-持牌网络小贷申请次数', 
  `ppdi_m6_cell_nbank_nloan_orgnum` decimal(38,8) COMMENT '通过手机号查询，近6个月在非银-持牌网络小贷申请机构数', 
  `ppdi_m6_cell_nbank_orgnum` decimal(38,8) COMMENT '通过手机号查询，近6个月在非银行总申请机构数', 
  `ppdi_m6_cell_nbank_other_allnum` decimal(38,8) COMMENT '通过手机号查询，近6个月在非银-其他申请次数', 
  `ppdi_m6_cell_nbank_other_orgnum` decimal(38,8) COMMENT '通过手机号查询，近6个月在非银-其他申请机构数', 
  `ppdi_m6_cell_nbank_safe_allnum` decimal(38,8) COMMENT '通过手机号查询，近6个月在非银-持牌信托申请次数', 
  `ppdi_m6_cell_nbank_safe_orgnum` decimal(38,8) COMMENT '通过手机号查询，近6个月在非银-持牌信托申请机构数', 
  `ppdi_m6_cell_nbank_week_allnum` decimal(38,8) COMMENT '通过手机号查询，近6个月在非银行周末申请次数', 
  `ppdi_m6_cell_nbank_week_orgnum` decimal(38,8) COMMENT '通过手机号查询，近6个月在非银行周末申请机构数', 
  `ppdi_m6_cell_orgnum` decimal(38,8) COMMENT '通过手机号查询，近6个月总申请机构数', 
  `ppdi_m6_id_allnum` decimal(38,8) COMMENT '通过身份证号查询，近6个月总申请次数', 
  `ppdi_m6_id_bank_allnum` decimal(38,8) COMMENT '通过身份证号查询，近6个月在银行总申请次数', 
  `ppdi_m6_id_bank_night_allnum` decimal(38,8) COMMENT '通过身份证号查询，近6个月在银行夜间（01：00-06：00）申请次数', 
  `ppdi_m6_id_bank_night_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近6个月在银行夜间（01：00-06：00）申请机构数', 
  `ppdi_m6_id_bank_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近6个月在银行总申请机构数', 
  `ppdi_m6_id_bank_week_allnum` decimal(38,8) COMMENT '通过身份证号查询，近6个月在银行周末申请次数', 
  `ppdi_m6_id_bank_week_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近6个月在银行周末申请机构数', 
  `ppdi_m6_id_nbank_allnum` decimal(38,8) COMMENT '通过身份证号查询，近6个月在非银行总申请次数', 
  `ppdi_m6_id_nbank_auto_allnum` decimal(38,8) COMMENT '通过身份证号查询，近6个月在非银-持牌汽车金融申请次数', 
  `ppdi_m6_id_nbank_auto_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近6个月在非银-持牌汽车金融申请机构数', 
  `ppdi_m6_id_nbank_cons_allnum` decimal(38,8) COMMENT '通过身份证号查询，近6个月在非银-持牌消费金融申请次数', 
  `ppdi_m6_id_nbank_cons_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近6个月在非银-持牌消费金融申请机构数', 
  `ppdi_m6_id_nbank_fin_allnum` decimal(38,8) COMMENT '通过身份证号查询，近6个月在非银-持牌融资租赁申请次数', 
  `ppdi_m6_id_nbank_fin_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近6个月在非银-持牌融资租赁申请机构数', 
  `ppdi_m6_id_nbank_loan_allnum` decimal(38,8) COMMENT '通过身份证号查询，近6个月在非银-持牌小贷申请次数', 
  `ppdi_m6_id_nbank_loan_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近6个月在非银-持牌小贷申请机构数', 
  `ppdi_m6_id_nbank_night_allnum` decimal(38,8) COMMENT '通过身份证号查询，近6个月在非银夜间（01：00-06：00）申请次数', 
  `ppdi_m6_id_nbank_night_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近6个月在非银夜间（01：00-06：00）申请机构数', 
  `ppdi_m6_id_nbank_nloan_allnum` decimal(38,8) COMMENT '通过身份证号查询，近6个月在非银-持牌网络小贷申请次数', 
  `ppdi_m6_id_nbank_nloan_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近6个月在非银-持牌网络小贷申请机构数', 
  `ppdi_m6_id_nbank_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近6个月在非银行总申请机构数', 
  `ppdi_m6_id_nbank_other_allnum` decimal(38,8) COMMENT '通过身份证号查询，近6个月在非银-其他申请次数', 
  `ppdi_m6_id_nbank_other_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近6个月在非银-其他申请机构数', 
  `ppdi_m6_id_nbank_safe_allnum` decimal(38,8) COMMENT '通过身份证号查询，近6个月在非银-持牌信托申请次数', 
  `ppdi_m6_id_nbank_safe_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近6个月在非银-持牌信托申请机构数', 
  `ppdi_m6_id_nbank_week_allnum` decimal(38,8) COMMENT '通过身份证号查询，近6个月在非银行周末申请次数', 
  `ppdi_m6_id_nbank_week_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近6个月在非银行周末申请机构数', 
  `ppdi_m6_id_orgnum` decimal(38,8) COMMENT '通过身份证号查询，近6个月总申请机构数', 
  `resp_cd` string COMMENT '朴道返回结果状态码', 
  `resp_msg` string COMMENT '朴道返回结果状态码描述', 
  `rqst_id` string COMMENT '请求报文头的rqst_id', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '朴道借贷申请行为（标准版）信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/pd_port_apply_st_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049213', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049213')
;
DROP TABLE IF EXISTS adm_sys.pd_port_risk_lp_info_lite_st_record;
CREATE TABLE IF NOT EXISTS `adm_sys.pd_port_risk_lp_info_lite_st_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `epper_basic_info` string COMMENT '基础信息', 
  `epper_org_name` string COMMENT '查询⼈对应的企业名', 
  `epper_relationship` string COMMENT '查询⼈与这家企业的关联', 
  `epper_stock_holder_item` string COMMENT '股东项目', 
  `flag` string COMMENT '取值范围：0和1；0：查无；1：查得；', 
  `fm_report_id` string COMMENT '行内报告id', 
  `status_flag` int COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息')
COMMENT '朴道企业投资任职画像（标准版）信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/pd_port_risk_lp_info_lite_st_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826031')
;
DROP TABLE IF EXISTS adm_sys.pd_un_if_integrate_dev_score_ex_record;
CREATE TABLE IF NOT EXISTS `adm_sys.pd_un_if_integrate_dev_score_ex_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `code` string COMMENT '极光返回码', 
  `comprs` string COMMENT '响应报文体是否压缩：1压缩 0不压缩', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `flag` string COMMENT '标识', 
  `fm_report_id` string COMMENT '行内报告id', 
  `jg_cs1` decimal(38,8) COMMENT '极光信用评分', 
  `msg` string COMMENT '极光查询信息', 
  `req_id` string COMMENT '极光请求流水', 
  `resp_cd` string COMMENT '第三方返回结果状态码', 
  `resp_msg` string COMMENT '第三方返回结果状态码描述', 
  `rqst_id` string COMMENT '请求报文头的rqst_id', 
  `status_flag` int COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息')
COMMENT '朴道极光信用分'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/pd_un_if_integrate_dev_score_ex_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049214', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049214')
;
DROP TABLE IF EXISTS adm_sys.py_ent_registrationlnfo_corp_info_record;
CREATE TABLE IF NOT EXISTS `adm_sys.py_ent_registrationlnfo_corp_info_record`(
  `load_time` string COMMENT '导入时间', 
  `allow_manage_project` string COMMENT '经营许可项目', 
  `apply_id` string COMMENT '申请单ID', 
  `artificial_name` string COMMENT '法定代表人姓名', 
  `build_end_time` string COMMENT '报告生成结束时间', 
  `corp_name` string COMMENT '企业名称', 
  `corp_type_caption` string COMMENT '企业类型名称', 
  `corp_typeid` string COMMENT '企业类型ID', 
  `credit_code` string COMMENT '统一社会信用代码', 
  `currency_caption` string COMMENT '币种名称', 
  `currencyid` string COMMENT '币种ID', 
  `dwh_seq_no` string COMMENT '流水号', 
  `error_message` string COMMENT '错误信息', 
  `fm_report_id` string COMMENT '行内报告id', 
  `has_system_error` string COMMENT '有否系统错误', 
  `is_frozen` string COMMENT '该客户是否被冻结', 
  `last_check_date` string COMMENT '最后年检日期,格式：YYYYMMDD', 
  `last_check_year` string COMMENT '最后年检年度,格式：YYYY', 
  `logout_date` string COMMENT '注销日期,格式：YYYYMMDD', 
  `manage_begin_date` string COMMENT '经营开始日期(YYYYMMDD)', 
  `manage_end_date` string COMMENT '经营截止日期(YYYYMMDD),未查得经营截止日期时值为99991231', 
  `manage_range` string COMMENT '经营范围', 
  `org_code` string COMMENT '组织机构代码', 
  `query_reasonid` string COMMENT '查询原因ID', 
  `refid` string COMMENT '引用ID', 
  `regist_date` string COMMENT '注册日期(YYYYMMDD)', 
  `regist_fund` string COMMENT '注册资本单位：万元', 
  `register_department` string COMMENT '工商登记机关', 
  `register_no` string COMMENT '工商注册号', 
  `reportid` string COMMENT '报告编号', 
  `revoke_date` string COMMENT '吊销日期,格式：YYYYMMDD', 
  `status_caption` string COMMENT '企业状态名称', 
  `status_flag` string COMMENT '状态码', 
  `status_msg` string COMMENT '状态码说明', 
  `statusid` string COMMENT '企业状态ID', 
  `sub_report_type` string COMMENT '子报告ID', 
  `sub_report_type_cost` string COMMENT '收费子报告ID', 
  `sub_report_types` string COMMENT '查询的收费子报告ID', 
  `sub_report_types_short_caption` string COMMENT '查询的收费子报告id简称', 
  `trade_code` string COMMENT '所属行业代码', 
  `trade_name1` string COMMENT '所属行业小类', 
  `trade_name2` string COMMENT '所属行业中类', 
  `trade_name3` string COMMENT '所属行业大类', 
  `trade_name4` string COMMENT '所属行业门类', 
  `treat_error_code` string COMMENT '错误代码', 
  `treat_result` string COMMENT '子报告查询状态', 
  `url` string COMMENT '企业网址(多个网址以英文逗号分隔)', 
  `rec_cap` string COMMENT '实收资本，单位：万元', 
  `province` string COMMENT '注册地所在省份')
COMMENT '鹏元企业信用报告查询企业基本信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/py_ent_registrationlnfo_corp_info_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1715669372', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1715669372')
;
DROP TABLE IF EXISTS adm_sys.py_ent_registrationlnfo_corp_shareholder_info_record;
CREATE TABLE IF NOT EXISTS `adm_sys.py_ent_registrationlnfo_corp_shareholder_info_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `build_end_time` string COMMENT '报告生成结束时间', 
  `contributive_date` string COMMENT '出资日期格式：YYYYMMDD', 
  `contributive_fund` string COMMENT '认缴出资额(万元)，未查得认缴出资额时值为-99', 
  `contributive_percent` string COMMENT '出资比例(%)', 
  `currency` string COMMENT '币种ID', 
  `dwh_seq_no` string COMMENT '流水号', 
  `error_message` string COMMENT '错误信息', 
  `fm_report_id` string COMMENT '行内报告id', 
  `has_system_error` string COMMENT '有否系统错误', 
  `is_frozen` string COMMENT '该客户是否被冻结', 
  `name` string COMMENT '股东名称', 
  `query_reasonid` string COMMENT '查询原因ID', 
  `refid` string COMMENT '引用ID', 
  `reportid` string COMMENT '报告编号', 
  `status_flag` string COMMENT '状态码', 
  `status_msg` string COMMENT '状态码说明', 
  `sub_report_type` string COMMENT '子报告ID', 
  `sub_report_type_cost` string COMMENT '收费子报告ID', 
  `sub_report_types` string COMMENT '查询的收费子报告ID', 
  `sub_report_types_short_caption` string COMMENT '查询的收费子报告id简称', 
  `treat_error_code` string COMMENT '错误代码', 
  `treat_result` string COMMENT '子报告查询状态')
COMMENT '鹏元企业信用报告查询企业股东信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/py_ent_registrationlnfo_corp_shareholder_info_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826039')
;
DROP TABLE IF EXISTS adm_sys.py_ent_registrationlnfo_corp_top_manager_record;
CREATE TABLE IF NOT EXISTS `adm_sys.py_ent_registrationlnfo_corp_top_manager_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `build_end_time` string COMMENT '报告生成结束时间', 
  `dwh_seq_no` string COMMENT '流水号', 
  `error_message` string COMMENT '错误信息', 
  `fm_report_id` string COMMENT '行内报告id', 
  `has_system_error` string COMMENT '有否系统错误', 
  `is_frozen` string COMMENT '该客户是否被冻结', 
  `name` string COMMENT '姓名', 
  `position_caption` string COMMENT '职务名称', 
  `positionid` string COMMENT '职务ID', 
  `query_reasonid` string COMMENT '查询原因ID', 
  `refid` string COMMENT '引用ID', 
  `reportid` string COMMENT '报告编号', 
  `status_flag` string COMMENT '状态码', 
  `status_msg` string COMMENT '状态码说明', 
  `sub_report_type` string COMMENT '子报告ID', 
  `sub_report_type_cost` string COMMENT '收费子报告ID', 
  `sub_report_types` string COMMENT '查询的收费子报告ID', 
  `sub_report_types_short_caption` string COMMENT '查询的收费子报告id简称', 
  `treat_error_code` string COMMENT '错误代码', 
  `treat_result` string COMMENT '子报告查询状态')
COMMENT '鹏元企业信用报告查询企业高管信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/py_ent_registrationlnfo_corp_top_manager_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826043')
;
DROP TABLE IF EXISTS adm_sys.py_ent_registrationlnfo_register_info_record;
CREATE TABLE IF NOT EXISTS `adm_sys.py_ent_registrationlnfo_register_info_record`(
  `load_time` string COMMENT '导入时间', 
  `address` string COMMENT '注册地址', 
  `apply_id` string COMMENT '申请单ID', 
  `area_code` string COMMENT '行政区划代码', 
  `area_desc` string COMMENT '行政区划名称', 
  `build_end_time` string COMMENT '报告生成结束时间', 
  `dwh_seq_no` string COMMENT '流水号', 
  `error_message` string COMMENT '错误信息', 
  `fm_report_id` string COMMENT '行内报告id', 
  `has_system_error` string COMMENT '有否系统错误', 
  `is_frozen` string COMMENT '该客户是否被冻结', 
  `post_code` string COMMENT '邮编', 
  `query_reasonid` string COMMENT '查询原因ID', 
  `refid` string COMMENT '引用ID', 
  `reportid` string COMMENT '报告编号', 
  `status_flag` string COMMENT '状态码', 
  `status_msg` string COMMENT '状态码说明', 
  `sub_report_type` string COMMENT '子报告ID', 
  `sub_report_type_cost` string COMMENT '收费子报告ID', 
  `sub_report_types` string COMMENT '查询的收费子报告ID', 
  `sub_report_types_short_caption` string COMMENT '查询的收费子报告id简称', 
  `treat_error_code` string COMMENT '错误代码', 
  `treat_result` string COMMENT '子报告查询状态')
COMMENT '鹏元企业信用报告查询企业工商信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/py_ent_registrationlnfo_register_info_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826046')
;
DROP TABLE IF EXISTS adm_sys.py_ent_registrationlnfo_saic_alert_record;
CREATE TABLE IF NOT EXISTS `adm_sys.py_ent_registrationlnfo_saic_alert_record`(
  `load_time` string COMMENT '导入时间', 
  `alt_af` string COMMENT '变更后内容。', 
  `alt_be` string COMMENT '变更前内容。', 
  `alt_date` string COMMENT '变更日期 格式为yyyy-mm-dd。', 
  `altitem` string COMMENT '变更事项。', 
  `apply_id` string COMMENT '申请单ID', 
  `build_end_time` string COMMENT '报告生成结束时间，格式YYYY-MM-DD HH24:mm:ss', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `error_message` string COMMENT '错误信息。', 
  `fm_report_id` string COMMENT '行内报告id', 
  `has_system_error` string COMMENT '有否系统错误，true：有错误，false：无错误。', 
  `is_frozen` string COMMENT '该客户是否被冻结，true：被冻结，false：未被冻结。', 
  `query_reasonid` string COMMENT '查询原因ID。', 
  `qy_rows_id` int COMMENT '数据ID', 
  `refid` string COMMENT '引用ID，为查询申请条件中的引用ID。', 
  `reportid` string COMMENT '报告编号', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `sub_report_type` string COMMENT '子报告ID。', 
  `sub_report_type_cost` string COMMENT '收费子报告ID。', 
  `sub_report_types` string COMMENT '查询的收费子报告ID，多个收费子报告ID用逗号分隔。', 
  `sub_report_types_short_caption` string COMMENT '查询的收费子报告id简称，多个简称之间用空格分隔。', 
  `treat_error_code` string COMMENT '错误代码。', 
  `treat_result` string COMMENT '暂无特殊含义，可忽略。')
COMMENT '鹏元企业信用报告查询企业工商变更信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/py_ent_registrationlnfo_saic_alert_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826050')
;
DROP TABLE IF EXISTS adm_sys.py_ent_registrationlnfo_saic_case_record;
CREATE TABLE IF NOT EXISTS `adm_sys.py_ent_registrationlnfo_saic_case_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `build_end_time` string COMMENT '报告生成结束时间，格式YYYY-MM-DD HH24:mm:ss', 
  `case_reason` string COMMENT '案由。', 
  `case_result_caption` string COMMENT '案件结果。', 
  `case_time` string COMMENT '案发时间。', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `error_message` string COMMENT '错误信息。', 
  `exesort_caption` string COMMENT '执行类型。', 
  `fm_report_id` string COMMENT '行内报告id', 
  `has_system_error` string COMMENT '有否系统错误，true：有错误，false：无错误。', 
  `illeg_fact` string COMMENT '主要违法事实。', 
  `is_frozen` string COMMENT '该客户是否被冻结，true：被冻结，false：未被冻结。', 
  `pen_am` string COMMENT '处罚金额（单位：万元）。', 
  `pen_auth` string COMMENT '处罚机关。', 
  `pen_basis` string COMMENT '处罚依据。', 
  `pen_deciss_date` string COMMENT '处罚决定书签发日期，格式：yyyy-MM-dd。', 
  `pen_exest` string COMMENT '处罚执行情况。', 
  `pen_result_caption` string COMMENT '处罚结果。', 
  `pen_type_caption` string COMMENT '处罚种类。', 
  `query_reasonid` string COMMENT '查询原因ID。', 
  `qy_rows_id` int COMMENT '数据ID', 
  `refid` string COMMENT '引用ID，为查询申请条件中的引用ID。', 
  `reportid` string COMMENT '报告编号。', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `sub_report_type` string COMMENT '子报告ID。', 
  `sub_report_type_cost` string COMMENT '收费子报告ID。', 
  `sub_report_types` string COMMENT '查询的收费子报告ID，多个收费子报告ID用逗号分隔。', 
  `sub_report_types_short_caption` string COMMENT '查询的收费子报告id简称，多个简称之间用空格分隔。', 
  `treat_error_code` string COMMENT '错误代码。', 
  `treat_result` string COMMENT '子报告查询状态。')
COMMENT '鹏元企业信用报告查询企业工商案件信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/py_ent_registrationlnfo_saic_case_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826054')
;
DROP TABLE IF EXISTS adm_sys.py_legal_query_conditions_record;
CREATE TABLE IF NOT EXISTS `adm_sys.py_legal_query_conditions_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `bat_no` string COMMENT '查询批次号', 
  `build_end_time` timestamp COMMENT '报告生成结束时间', 
  `caption` string COMMENT '查询条件中文名称', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `has_system_error` string COMMENT '是否有系统错误，true：有错误，false：无错误', 
  `is_frozen` string COMMENT '该客户是否被冻结，true：被冻结，false，：未被冻结', 
  `name` string COMMENT '查询条件英文名称', 
  `query_count` decimal(38,8) COMMENT '查询请求数量', 
  `query_reasonid` string COMMENT '为查询条件中的查询原因ID', 
  `query_userid` string COMMENT '查询操作员登录名', 
  `receive_time` timestamp COMMENT '查询申请时间', 
  `refid` string COMMENT '引用ID，为查询申请条件中的引用ID', 
  `reportid` string COMMENT '报告编号', 
  `status_flag` int COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息', 
  `sub_organ` string COMMENT '分支机构名称', 
  `sub_report_types` string COMMENT '查询的收费子报告，多个收费子报告ID用逗号分隔', 
  `sub_report_types_short_caption` string COMMENT '查询的收费子报告id简称', 
  `treat_result` string COMMENT '子报告查询状态', 
  `unit_name` string COMMENT '查询单位名称', 
  `value` string COMMENT '查询条件值')
COMMENT '鹏元征信企业查询条件信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/py_legal_query_conditions_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049214', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049214')
;
DROP TABLE IF EXISTS adm_sys.py_person_artificial_check_record;
CREATE TABLE IF NOT EXISTS `adm_sys.py_person_artificial_check_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `bat_no` string COMMENT '查询批次号', 
  `build_end_time` timestamp COMMENT '报告生成结束时间', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `error_message` string COMMENT '错误信息', 
  `fm_report_id` string COMMENT '行内报告id', 
  `has_system_error` string COMMENT '是否有系统错误，true：有错误，false：无错误', 
  `is_frozen` string COMMENT '该客户是否被冻结，true：被冻结，false，：未被冻结', 
  `query_count` decimal(38,8) COMMENT '查询请求数量', 
  `query_reasonid` string COMMENT '为查询条件中的查询原因ID', 
  `query_userid` string COMMENT '查询操作员登录名', 
  `receive_time` timestamp COMMENT '查询申请时间', 
  `refid` string COMMENT '引用ID，为查询申请条件中的引用ID', 
  `reportid` string COMMENT '报告编号', 
  `result` string COMMENT '核查结果：一致/不一致', 
  `status_flag` int COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息', 
  `sub_organ` string COMMENT '分支机构名称', 
  `sub_report_type` string COMMENT '子报告ID', 
  `sub_report_type_cost` string COMMENT '收费子报告ID', 
  `sub_report_types` string COMMENT '查询的收费子报告，多个收费子报告ID用逗号分隔', 
  `sub_report_types_short_caption` string COMMENT '查询的收费子报告id简称', 
  `treat_result` string COMMENT '子报告查询状态', 
  `unit_name` string COMMENT '查询单位名称')
COMMENT '鹏元征信企业法人核查信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/py_person_artificial_check_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049214', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049214')
;
DROP TABLE IF EXISTS adm_sys.py_person_base_record;
CREATE TABLE IF NOT EXISTS `adm_sys.py_person_base_record`(
  `load_time` string COMMENT '导入时间', 
  `age` string COMMENT '年龄', 
  `apply_id` string COMMENT '申请单ID', 
  `bat_no` string COMMENT '查询批次号', 
  `birthday` timestamp COMMENT '出生日期', 
  `build_end_time` timestamp COMMENT '报告生成结束时间', 
  `doc_no` string COMMENT '规范化后的被查询者证件号码', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `error_message` string COMMENT '错误信息', 
  `fm_report_id` string COMMENT '行内报告id', 
  `genderid` string COMMENT '性别ID，1：男，2：女，3：不详', 
  `has_system_error` string COMMENT '是否有系统错误，true：有错误，false：无错误', 
  `is_frozen` string COMMENT '该客户是否被冻结，true：被冻结，false，：未被冻结', 
  `name` string COMMENT '规范化后的被查询者名称', 
  `original_address` string COMMENT '原始发证地区(从身份证号码中解析)，地区校验位未通过则返回空字符串', 
  `query_count` decimal(38,8) COMMENT '查询请求数量', 
  `query_reasonid` string COMMENT '为查询条件中的查询原因ID', 
  `query_userid` string COMMENT '查询操作员登录名', 
  `receive_time` timestamp COMMENT '查询申请时间', 
  `refid` string COMMENT '引用ID，为查询申请条件中的引用ID', 
  `reportid` string COMMENT '报告编号', 
  `status_flag` int COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息', 
  `sub_organ` string COMMENT '分支机构名称', 
  `sub_report_type` string COMMENT '子报告ID', 
  `sub_report_type_cost` string COMMENT '收费子报告ID', 
  `sub_report_types` string COMMENT '查询的收费子报告，多个收费子报告ID用逗号分隔', 
  `sub_report_types_short_caption` string COMMENT '查询的收费子报告id简称', 
  `treat_result` string COMMENT '子报告查询状态', 
  `unit_name` string COMMENT '查询单位名称', 
  `verify_result` string COMMENT '证件号码校验结果，1：通过，0：未通过')
COMMENT '鹏元征信企业法人股东高管核查基本信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/py_person_base_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049215', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049215')
;
DROP TABLE IF EXISTS adm_sys.py_person_shareholder_check_record;
CREATE TABLE IF NOT EXISTS `adm_sys.py_person_shareholder_check_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `bat_no` string COMMENT '查询批次号', 
  `build_end_time` timestamp COMMENT '报告生成结束时间', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `error_message` string COMMENT '错误信息', 
  `fm_report_id` string COMMENT '行内报告id', 
  `has_system_error` string COMMENT '是否有系统错误，true：有错误，false：无错误', 
  `is_frozen` string COMMENT '该客户是否被冻结，true：被冻结，false，：未被冻结', 
  `query_count` decimal(38,8) COMMENT '查询请求数量', 
  `query_reasonid` string COMMENT '为查询条件中的查询原因ID', 
  `query_userid` string COMMENT '查询操作员登录名', 
  `receive_time` timestamp COMMENT '查询申请时间', 
  `refid` string COMMENT '引用ID，为查询申请条件中的引用ID', 
  `reportid` string COMMENT '报告编号', 
  `result` string COMMENT '核查结果：一致/不一致', 
  `status_flag` int COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息', 
  `sub_organ` string COMMENT '分支机构名称', 
  `sub_report_type` string COMMENT '子报告ID', 
  `sub_report_type_cost` string COMMENT '收费子报告ID', 
  `sub_report_types` string COMMENT '查询的收费子报告，多个收费子报告ID用逗号分隔', 
  `sub_report_types_short_caption` string COMMENT '查询的收费子报告id简称', 
  `treat_result` string COMMENT '子报告查询状态', 
  `unit_name` string COMMENT '查询单位名称')
COMMENT '鹏元征信企业股东核查信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/py_person_shareholder_check_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049215', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049215')
;
DROP TABLE IF EXISTS adm_sys.py_person_top_manager_check_record;
CREATE TABLE IF NOT EXISTS `adm_sys.py_person_top_manager_check_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `bat_no` string COMMENT '查询批次号', 
  `build_end_time` timestamp COMMENT '报告生成结束时间', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `error_message` string COMMENT '错误信息', 
  `fm_report_id` string COMMENT '行内报告id', 
  `has_system_error` string COMMENT '是否有系统错误，true：有错误，false：无错误', 
  `is_frozen` string COMMENT '该客户是否被冻结，true：被冻结，false，：未被冻结', 
  `query_count` decimal(38,8) COMMENT '查询请求数量', 
  `query_reasonid` string COMMENT '为查询条件中的查询原因ID', 
  `query_userid` string COMMENT '查询操作员登录名', 
  `receive_time` timestamp COMMENT '查询申请时间', 
  `refid` string COMMENT '引用ID，为查询申请条件中的引用ID', 
  `reportid` string COMMENT '报告编号', 
  `result` string COMMENT '核查结果：一致/不一致', 
  `status_flag` int COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息', 
  `sub_organ` string COMMENT '分支机构名称', 
  `sub_report_type` string COMMENT '子报告ID', 
  `sub_report_type_cost` string COMMENT '收费子报告ID', 
  `sub_report_types` string COMMENT '查询的收费子报告，多个收费子报告ID用逗号分隔', 
  `sub_report_types_short_caption` string COMMENT '查询的收费子报告id简称', 
  `treat_result` string COMMENT '子报告查询状态', 
  `unit_name` string COMMENT '查询单位名称')
COMMENT '鹏元征信企业高管核查信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/py_person_top_manager_check_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049216', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049216')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_acct_loan_basic_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_acct_loan_basic_record`(
  `load_time` string COMMENT '数据加载时间', 
  `account_state` string COMMENT '账户活动状态', 
  `apply_id` string COMMENT '申请单ID', 
  `bm_org_number` string COMMENT '业务管理机构代码', 
  `bm_org_type` string COMMENT '业务管理机构类型', 
  `bus_category_min` string COMMENT '借贷业务种类细分', 
  `category_max` string COMMENT '借贷业务种类大类', 
  `cb_mark` string COMMENT '共同借款标识', 
  `close_date` string COMMENT '关闭日期', 
  `credit_loan` double COMMENT '信用额度', 
  `credit_number` string COMMENT '授信协议编号', 
  `currency` string COMMENT '币种', 
  `distribution` string COMMENT '发放形式', 
  `due_date` string COMMENT '到期日期', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `gua_mode` string COMMENT '担保方式', 
  `le_acc_number` string COMMENT '借贷账户编号', 
  `le_account_type` string COMMENT '借贷账户类型', 
  `loan_amount` double COMMENT '借款金额', 
  `loan_peroid` string COMMENT '借款期限', 
  `open_date` string COMMENT '开户日期', 
  `oth_gua_way` string COMMENT '其他还款保证方式', 
  `rel_key` int COMMENT '内部生成ID', 
  `repay_num` decimal(38,8) COMMENT '还款表现记录条数', 
  `report_inform_date` timestamp COMMENT '信息报告日期', 
  `spce_trans_num` decimal(38,8) COMMENT '特定交易个数', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '人行企业信贷交易息明细-借贷账户基本信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_acct_loan_basic_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049217', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049217')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_acct_loan_repay_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_acct_loan_repay_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `balance` int COMMENT '余额', 
  `balance_date` string COMMENT '余额变化日期', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `file_class` int COMMENT '五级分类', 
  `file_class_date` string COMMENT '五级分类认定日期', 
  `fm_report_id` string COMMENT '行内报告id', 
  `last_act_repay_date` string COMMENT '最近一次实际还款日期', 
  `last_act_repay_total` double COMMENT '最近一次实际还款总额', 
  `last_act_repay_type` string COMMENT '最近一次还款形式', 
  `last_app_repay_date` string COMMENT '最近一次约定还款日期', 
  `last_app_repay_total` double COMMENT '最近一次应还总额', 
  `over_month_num` int COMMENT '逾期月数', 
  `over_principal` double COMMENT '逾期本金', 
  `over_total` double COMMENT '逾期总额', 
  `rel_key` int COMMENT '内部生成ID', 
  `report_inform_date` timestamp COMMENT '信息报告日期', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `sur_month_num` int COMMENT '剩余还款月数')
COMMENT '人行企业信贷交易息明细-借贷账户还款表现信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_acct_loan_repay_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049219', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049219')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_acct_loan_spec_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_acct_loan_spec_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `due_date_month_num` int COMMENT '到期日期变更月数', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `rel_key` int COMMENT '内部生成ID', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `transaction_details` string COMMENT '交易明细信息', 
  `transation_date` timestamp COMMENT '交易日期', 
  `transation_money` double COMMENT '交易金额', 
  `transation_type` string COMMENT '交易类型')
COMMENT '人行企业信贷交易息明细-借贷账户特定交易信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_acct_loan_spec_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049220', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049220')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_basic_info_eiaa_act_contro_info_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_basic_info_eiaa_act_contro_info_record`(
  `load_time` string COMMENT '数据加载时间', 
  `act_contro_id_num` string COMMENT '实际控制人身份标识号码', 
  `act_contro_id_type` string COMMENT '实际控制人身份标识类型', 
  `act_contro_iden_type` string COMMENT '实际控制人身份类型', 
  `act_contro_name` string COMMENT '实际控制人名称', 
  `act_contro_num` string COMMENT '实际控制人个数', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `update_time` string COMMENT '更新日期 ')
COMMENT '人行企业企业基本信息-实际控制人信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_basic_info_eiaa_act_contro_info_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049220', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049220')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_basic_info_eicc_con_info_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_basic_info_eicc_con_info_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '企业基本信息-出资人信息', 
  `cap_ratio` int COMMENT '出资比例', 
  `con_id_num` string COMMENT '出资人身份标识号码', 
  `con_id_type` string COMMENT '出资人身份标识类型', 
  `con_iden_type` string COMMENT '出资人身份类别', 
  `con_name` string COMMENT '出资人名称', 
  `con_num` int COMMENT '主要出资人个数 ', 
  `con_type` string COMMENT '出资人类型', 
  `dwh_seq_no` string COMMENT '企业基本信息-出资人信息', 
  `fm_report_id` string COMMENT '行内报告id', 
  `regist_capital` int COMMENT '注册资本（折人民币合计） ', 
  `status_flag` int COMMENT '企业基本信息-出资人信息', 
  `status_msg` string COMMENT '企业基本信息-出资人信息', 
  `update_time` string COMMENT '更新日期 ')
COMMENT '人行企业企业基本信息-出资人信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_basic_info_eicc_con_info_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049221', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049221')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_basic_info_eipm_men_info_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_basic_info_eipm_men_info_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '企业基本-组成人员', 
  `docu_number` string COMMENT '证件号码 ', 
  `docu_type` string COMMENT '证件类型 ', 
  `dwh_seq_no` string COMMENT '企业基本-组成人员', 
  `fm_report_id` string COMMENT '行内报告id', 
  `job` string COMMENT '职位 ', 
  `mem_number` string COMMENT '主要组成人员个数', 
  `name` string COMMENT '姓名 ', 
  `status_flag` int COMMENT '企业基本-组成人员', 
  `status_msg` string COMMENT '企业基本-组成人员', 
  `update_time` string COMMENT '更新日期 ')
COMMENT '人行企业企业基本-组成人员'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_basic_info_eipm_men_info_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049221', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049221')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_basic_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_basic_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '企业基本信息-机构信息', 
  `dwh_seq_no` string COMMENT '企业基本信息-机构信息', 
  `econ_type` string COMMENT '经济类型 ', 
  `en_scale` string COMMENT '企业规模 ', 
  `est_year` string COMMENT '成立年份 ', 
  `fm_report_id` string COMMENT '行内报告id', 
  `high_org_id_num` string COMMENT '上级机构身份标识号码', 
  `high_org_id_type` string COMMENT '上级机构身份标识类型', 
  `high_org_name` string COMMENT '上级机构名称', 
  `high_org_type` string COMMENT '上级机构类型', 
  `industry` string COMMENT '所属行业 ', 
  `office_address` string COMMENT '办公/经营地址 ', 
  `org_type` string COMMENT '组织机构类型 ', 
  `regist_address` string COMMENT '登记地址 ', 
  `regist_date` string COMMENT '登记证书有效截止日期 ', 
  `status_flag` int COMMENT '企业基本信息-机构信息', 
  `status_msg` string COMMENT '企业基本信息-机构信息', 
  `sur_state` string COMMENT '存续状态', 
  `update_time` string COMMENT '更新日期 ')
COMMENT '人行企业企业基本信息-机构信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_basic_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049221', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049221')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_court_info_eecc_civil_judg_inf_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_court_info_eecc_civil_judg_inf_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '公共信息明细-民事判决信息', 
  `case_no` string COMMENT '案号', 
  `cause_act` string COMMENT '案由', 
  `civil_judginfno` string COMMENT '民事判决记录编号', 
  `clos_method` string COMMENT '结案方式', 
  `court_name` string COMMENT '立案法院名称', 
  `dwh_seq_no` string COMMENT '公共信息明细-民事判决信息', 
  `eff_date` string COMMENT '判决/调解生效日期', 
  `filing_date` string COMMENT '立案日期', 
  `fm_report_id` string COMMENT '行内报告id', 
  `judg_result` string COMMENT '判决/调解结果', 
  `litig_obj` string COMMENT '诉讼标的', 
  `litig_status` string COMMENT '诉讼地位', 
  `objact_amount` double COMMENT '诉讼标的金额', 
  `status_flag` int COMMENT '公共信息明细-民事判决信息', 
  `status_msg` string COMMENT '公共信息明细-民事判决信息', 
  `trial_pro` string COMMENT '审判程序')
COMMENT '人行企业公共信息明细-民事判决信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_court_info_eecc_civil_judg_inf_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049221', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049221')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_court_info_eeru_unit_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_court_info_eeru_unit_record`(
  `load_time` string COMMENT '数据加载时间', 
  `action_cause` string COMMENT '执行案由', 
  `apply_id` string COMMENT '申请单ID', 
  `case_no` string COMMENT '案号', 
  `case_status` string COMMENT '案件状态', 
  `create_case_date` string COMMENT '立案日期', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `end_cause_action` string COMMENT '结案方式', 
  `enforcement_court_name` string COMMENT '执行法院名称', 
  `executed_object` string COMMENT '已执行标的', 
  `executed_object_money` double COMMENT '已执行标的金额', 
  `fm_report_id` string COMMENT '行内报告id', 
  `record_no` string COMMENT '强制执行记录编号', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `subject_application` string COMMENT '申请执行标的', 
  `subject_application_money` double COMMENT '申请执行标的金额')
COMMENT '人行企业公共信息明细-法院信息-强制执行'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_court_info_eeru_unit_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049222', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049222')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_credit_agr_sun_inform_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_credit_agr_sun_inform_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `credit_line` double COMMENT '循环信用额度合计', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `is_incloud_limit` string COMMENT '是否包含授信限额', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `su_credit_line` double COMMENT '剩余可用的循环额度合计', 
  `su_un_credit_line` double COMMENT '剩余可用的非循环额度合计', 
  `un_credit_line` double COMMENT '非循环信用额度合计', 
  `use_credit_line` double COMMENT '已使用的循环信用额度合计', 
  `use_un_credit_line` double COMMENT '已使用的非循环信用额度合计')
COMMENT '人行企业信息概要-授信协议汇总'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_credit_agr_sun_inform_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049224', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049224')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_credit_agreement_info_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_credit_agreement_info_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `bus_manager_code` string COMMENT '业务管理机构代码', 
  `bus_manager_type` string COMMENT '业务管理机构类型', 
  `credit_agreement_num` string COMMENT '授信协议编号', 
  `credit_limit` double COMMENT '授信限额', 
  `credit_limit_number` string COMMENT '授信限额编号', 
  `credit_line` double COMMENT '授信额度', 
  `credit_line_type` string COMMENT '授信额度类型', 
  `currency` string COMMENT '币种', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `effective_date` string COMMENT '生效日期', 
  `end_date` string COMMENT '到期日期', 
  `fm_report_id` string COMMENT '行内报告id', 
  `quota_cycle_flag` string COMMENT '额度循环标志', 
  `report_date` string COMMENT '信息报告日期', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `used_quota` double COMMENT '已用额度')
COMMENT '人行企业信贷交易息明细-授信协议-授信协议信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_credit_agreement_info_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049224', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049224')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_debit_account_inform_edii_interest_info_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_debit_account_inform_edii_interest_info_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `balan_change_date` string COMMENT '余额变化日期', 
  `bus_manager_code` string COMMENT '业务管理机构代码', 
  `bus_manager_type` string COMMENT '业务管理机构类型', 
  `currency` string COMMENT '币种', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `interest_balan` double COMMENT '欠息余额', 
  `interest_mess_num` string COMMENT '欠息信息编号', 
  `interest_type` string COMMENT '欠息类型', 
  `messa_report_date` string COMMENT '信息报告日期', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '人行企业借贷账户信息-借贷账户信息单元-欠息信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_debit_account_inform_edii_interest_info_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049225', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049225')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_debit_account_inform_esdu_discount_unit_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_debit_account_inform_esdu_discount_unit_record`(
  `load_time` string COMMENT '数据加载时间', 
  `account_closed` int COMMENT '已结清账户数', 
  `apply_id` string COMMENT '申请单ID', 
  `business_type` string COMMENT '业务类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `five_categories` string COMMENT '五级分类', 
  `fm_report_id` string COMMENT '行内报告id', 
  `org_code` string COMMENT '业务管理机构代码', 
  `org_type` string COMMENT '组织机构类型 ', 
  `outstanding_account` int COMMENT '未结清账户数', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `total_balance` double COMMENT '余额合计', 
  `total_fund_closed` double COMMENT '已结清账户贴现金额合计', 
  `total_message_no` string COMMENT '汇总信息编号', 
  `total_overdue_amount` double COMMENT '逾期总额合计', 
  `total_principal_amount` double COMMENT '逾期本金合计')
COMMENT '人行企业借贷账户信息-借贷账户信息-贴现账户分机构汇总'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_debit_account_inform_esdu_discount_unit_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049226', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049226')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_etaa_adm_san_info_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_etaa_adm_san_info_record`(
  `load_time` string COMMENT '数据加载时间', 
  `adminidtration_result` string COMMENT '行政复议结果', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `llegal_beh` string COMMENT '违法行为', 
  `pun_date` string COMMENT '处罚日期', 
  `pun_descision` string COMMENT '处罚决定', 
  `pun_imp_sit` string COMMENT '处罚执行情况', 
  `pun_money` double COMMENT '处罚金额', 
  `pun_org_name` string COMMENT '处罚机构名称', 
  `pun_record_inform_numb` string COMMENT '行政处罚记录编号', 
  `pun_symbol` string COMMENT '处罚决定书文号', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '人行企业公共信息明细-行政处罚'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_etaa_adm_san_info_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049226', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049226')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_finan_balance_sheet_seven_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_finan_balance_sheet_seven_record`(
  `load_time` string COMMENT '数据加载时间', 
  `accou_payable` double COMMENT '应付账款', 
  `advance_receipt` double COMMENT '预付账款', 
  `apply_id` string COMMENT '申请单ID', 
  `assets_total` double COMMENT '资产总计', 
  `bill_payable` double COMMENT '应付票据', 
  `bonds_payable` double COMMENT '应付债券', 
  `bus_manag_organ_code` string COMMENT '业务管理机构代码', 
  `bus_manag_organ_type` string COMMENT '业务管理机构类型', 
  `capital_reserve` double COMMENT '资本公积', 
  `construc_in_progre` double COMMENT '在建工程', 
  `curre_ass_total` double COMMENT '流动资产合计', 
  `curre_liabilit_total` double COMMENT '流动负债合计', 
  `deferred_tax_ass` double COMMENT '递延所得税资产', 
  `deferred_tax_debt` double COMMENT '递延所得税负债', 
  `develop_expend` double COMMENT '开发支出', 
  `dividend_payable` double COMMENT '应付股利', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `engine_mater` double COMMENT '工程物资', 
  `estim_liabilit` double COMMENT '预计负债', 
  `fina_ass_ava_sale` double COMMENT '可供出售的金融资产', 
  `financ_state_num` string COMMENT '财务报表编号', 
  `fixed_ass` double COMMENT '固定资产', 
  `fixed_ass_clean_up` double COMMENT '固定资产清理', 
  `fm_report_id` string COMMENT '行内报告id', 
  `goodwill` double COMMENT '商誉', 
  `held_to_mat_invest` double COMMENT '持有至到期投资', 
  `intang_assents` double COMMENT '无形资产', 
  `interest_payable` double COMMENT '应付利息', 
  `invest_real_estate` double COMMENT '投资性房地产', 
  `less_stock` double COMMENT '减：库存股', 
  `lia_and_own_equ_total` double COMMENT '负债和所有者权益总计', 
  `liabilit_total` double COMMENT '负债合计', 
  `long_prepaid_expen` double COMMENT '长期待摊费用', 
  `long_receivables` double COMMENT '长期应收款', 
  `long_term_equ_invest` double COMMENT '长期股权投资', 
  `long_term_loan` double COMMENT '长期借款', 
  `long_term_payables` double COMMENT '长期应付款', 
  `money_funds` double COMMENT '货币资金', 
  `non_curr_ass_due_ayear` double COMMENT '一年内到期的非流动资产', 
  `non_curr_debt_ayear` double COMMENT '一年内到期的非流动负债', 
  `oil_and_gas_ass` double COMMENT '油气资产', 
  `other_curr_ass` double COMMENT '其他非流动资产', 
  `other_curr_debt` double COMMENT '其他非流动负债', 
  `other_curre_ass` double COMMENT '其他流动资产', 
  `other_curre_liabilit` double COMMENT '其他流动负债', 
  `other_pay` double COMMENT '其他应付款', 
  `other_receivable` double COMMENT '其他应收款', 
  `owner_equ_total` double COMMENT '所有者权益合计', 
  `paid_in_capital` double COMMENT '实收资本', 
  `payroll_payable` double COMMENT '应付职工薪酬', 
  `prepayments` double COMMENT '预付账款', 
  `product_biolog_ass` double COMMENT '生产性生物资产', 
  `receivable_account` double COMMENT '应收账款', 
  `receivable_bill` double COMMENT '应收票据', 
  `receivable_dividend` double COMMENT '应收股利', 
  `receivable_interest` double COMMENT '应收利息', 
  `report_type` string COMMENT '报表类型', 
  `report_year` string COMMENT '报表年份', 
  `short_term_loan` double COMMENT '短期借款', 
  `special_payable` double COMMENT '专项应付款', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `stock` double COMMENT '存货', 
  `surplus_reserve` double COMMENT '盈余公积', 
  `taxes_payable` double COMMENT '应交税费', 
  `trans_final_ass` double COMMENT '交易性金融资产', 
  `trans_finan_debt` double COMMENT '交易性金融负债', 
  `uncurr_ass_total` double COMMENT '非流动资产合计', 
  `uncurr_debt_total` double COMMENT '非流动负债合计', 
  `undistrib_profit` double COMMENT '未分配利润')
COMMENT '人行企业财务信息明细-企业资产负债表（2007版）-资产负债表（2007版）段'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_finan_balance_sheet_seven_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049240', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049240')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_finan_balance_sheet_two_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_finan_balance_sheet_two_record`(
  `load_time` string COMMENT '数据加载时间', 
  `accou_payable` double COMMENT '应付账款', 
  `accrued_expens` double COMMENT '预提费用', 
  `accumul_deprecia` double COMMENT '累计折旧', 
  `advance_receipt` double COMMENT '预付账款', 
  `apply_id` string COMMENT '申请单ID', 
  `assets_total` double COMMENT '资产总计', 
  `benefit_wages` double COMMENT '应付福利费', 
  `bill_payable` double COMMENT '应付票据', 
  `bonds_payable` double COMMENT '应付债券', 
  `bus_manag_organ_code` string COMMENT '业务管理机构代码', 
  `bus_manag_organ_type` string COMMENT '业务管理机构类型', 
  `capital_reserve` double COMMENT '资本公积', 
  `col_cor_cap_cor` double COMMENT '（法人资本科目下）集体法人资本', 
  `collect_capital` double COMMENT '集体资本', 
  `comm_fund_sur` double COMMENT '（盈余公积科目下）公益金', 
  `consolid_spread` double COMMENT '合并价差', 
  `construc_in_progre` double COMMENT '在建工程', 
  `corporate_capital` double COMMENT '法人资本', 
  `curre_ass_total` double COMMENT '流动资产合计', 
  `curre_liabilit_total` double COMMENT '流动负债合计', 
  `deferred_assents` double COMMENT '递延资产', 
  `deferred_tax` double COMMENT '递延税款借项', 
  `deferred_tax_credit` double COMMENT '递延税款贷项', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `engine_mater` double COMMENT '工程物资', 
  `estim_liabilit` double COMMENT '预计负债', 
  `financ_state_num` string COMMENT '财务报表编号', 
  `fixed_ass_clean_up` double COMMENT '固定资产清理', 
  `fixed_ass_impa_prepa` double COMMENT '固定资产值减值准备', 
  `fixed_ass_impexp_def` double COMMENT '（递延资产科目下）固定资产改良支出', 
  `fixed_ass_net` double COMMENT '固定资产净额', 
  `fixed_ass_net_worth` double COMMENT '固定资产净值', 
  `fixed_ass_repa_def` double COMMENT '（递延资产科目下）固定资产修理', 
  `fixed_ass_total` double COMMENT '固定资产合计', 
  `fixed_assets` double COMMENT '固定资产原价', 
  `fm_report_id` string COMMENT '行内报告id', 
  `fore_curr_trans_diff` double COMMENT '外币报表折算差额', 
  `foreign_capital` double COMMENT '外商资本', 
  `futures_deposit` double COMMENT '期货保证金', 
  `intang_and_oth_ass_tot` double COMMENT '无形及其他资产合计', 
  `intang_assents` double COMMENT '无形资产', 
  `lang_use_intangiass` double COMMENT '（无形资产科目下）土地使用权', 
  `lia_and_own_equ_total` double COMMENT '负债和所有者权益总计', 
  `liabilit_total` double COMMENT '负债合计', 
  `long_liabilit_ayear` double COMMENT '一年内到期的长期负债', 
  `long_liabilit_total` double COMMENT '长期负债合计', 
  `long_term_debt_invest` double COMMENT '长期债权投资', 
  `long_term_equ_invest` double COMMENT '长期股权投资', 
  `long_term_invest` double COMMENT '长期投资', 
  `long_term_invest_total` double COMMENT '长期投资合计', 
  `long_term_loan` double COMMENT '长期借款', 
  `long_term_payables` double COMMENT '长期应付款', 
  `longinvest_withayear` double COMMENT '一年内到期的长期债权投资', 
  `mino_sharehold_equ` double COMMENT '少数股东权益', 
  `money_funds` double COMMENT '货币资金', 
  `other_curre_ass` double COMMENT '其他流动资产', 
  `other_curre_liabilit` double COMMENT '其他流动负债', 
  `other_long_ass` double COMMENT '其他长期资产', 
  `other_long_liabilit` double COMMENT '其他长期负债', 
  `other_pay` double COMMENT '其他应付款', 
  `other_payable` double COMMENT '其他应交款', 
  `other_receivable` double COMMENT '其他应收款', 
  `owner_equ_total` double COMMENT '所有者权益合计', 
  `paid_in_capital` double COMMENT '实收资本（或股本）', 
  `pend_fixed_asset_loss` double COMMENT '待处理固定资产净损失', 
  `pend_liqu_ass_loss` double COMMENT '待处理流动资产净损失', 
  `personal_capital` double COMMENT '个人资本', 
  `prepaid_expenses` double COMMENT '待摊费用', 
  `prepayments` double COMMENT '预付账款', 
  `profit_wages` double COMMENT '应付利润', 
  `receivable_account` double COMMENT '应收账款', 
  `receivable_bill` double COMMENT '应收票据', 
  `receivable_dividend` double COMMENT '应收股利', 
  `receivable_export_tax` double COMMENT '应收出口退税', 
  `receivable_interest` double COMMENT '应收利息', 
  `receivables` double COMMENT '应收补贴款', 
  `report_type` string COMMENT '报表类型', 
  `report_type_segment` string COMMENT '报表类型细分', 
  `report_year` string COMMENT '报表年份', 
  `short_term_invest` double COMMENT '短期投资', 
  `short_term_loan` double COMMENT '短期借款', 
  `spe_res_fund_oth_lia` double COMMENT '（其他长期负债科目下）特准储备基金', 
  `spe_res_mat_oth` double COMMENT '（其他长期资产科目下）特准储备物资', 
  `special_payable` double COMMENT '专项应付款', 
  `state_capital` double COMMENT '国家资本', 
  `state_cor_cap_cor` double COMMENT '（法人资本科目下）国有法人资本', 
  `statu_surp_res_sur` double COMMENT '（盈余公积科目下）法定盈余公积', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `stock` double COMMENT '存货', 
  `stock_finish_produ` double COMMENT '存货产成品', 
  `stock_raw_mater` double COMMENT '存货原材料', 
  `supp_work_cap_sur` double COMMENT '（盈余公积科目下）补充流动资本', 
  `surplus_reserve` double COMMENT '盈余公积', 
  `tax_payable` double COMMENT '应付税金', 
  `unconfirm_inverst_loss` double COMMENT '未确认的投资损失', 
  `undistrib_profit` double COMMENT '未分配利润', 
  `wages_payable` double COMMENT '应付工资')
COMMENT '人行企业财务信息明细-企业资产负债表（2002版）信息-资产负债表（2002版）段所含数据项'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_finan_balance_sheet_two_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049260', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049260')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_finan_contr_enff_financ_control_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_finan_contr_enff_financ_control_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `financ_control_type` string COMMENT '融资控制类型', 
  `fm_report_id` string COMMENT '行内报告id', 
  `info_id` string COMMENT '信息编号', 
  `own_direct` string COMMENT '所属名录', 
  `scale` double COMMENT '规模', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `year` string COMMENT '年度')
COMMENT '人行企业公共信息明细-融资规模控制信息-融资规模控制信息段'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_finan_contr_enff_financ_control_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049260', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049260')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_finan_efab_busine_2002_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_finan_efab_busine_2002_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `assest_ready` double COMMENT '计提的资产减值准备
  `balance_end` double COMMENT '现金等价物的期末余额
  `balance_start` double COMMENT '现金等价物的期初余额
  `bb_number` string COMMENT '财务报表编号', 
  `bb_type` string COMMENT '报表类型', 
  `bb_type_xf` string COMMENT '报表类型细分', 
  `bb_year` string COMMENT '报表年份', 
  `bond_one_year` double COMMENT '一年内到期的可转换公司债券
  `buy_money` double COMMENT '购买商品、接受劳务支付的现金
  `capital` double COMMENT '债务转为资本
  `cost_add` double COMMENT '预提费用增加
  `cost_loss` double COMMENT '待摊费用减少
  `cost_term` double COMMENT '长期待摊费用摊销
  `cz_assest_money` double COMMENT '处置固定资产无形资产和其他长期资产所收回的现金净额
  `debt_money` double COMMENT '偿还债务所支付的现金
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fiance_mon_clean` double COMMENT '筹集活动产生的现金流量净额
  `fiance_mon_in_total` double COMMENT '筹资活动现金流入小计
  `fiance_mon_out_total` double COMMENT '筹资活动现金流出小计
  `finance_cost` double COMMENT '财务费用
  `fm_report_id` string COMMENT '行内报告id', 
  `gd_assest` double COMMENT '固定资产拆旧
  `gd_assest_loss` double COMMENT '固定资产报废损失
  `gd_capital` double COMMENT '融资租入固定资产
  `gd_oth_money` double COMMENT '购建固定资产无形资产和其他长期资产所支付的现金
  `influence` double COMMENT '汇率变动对现金的影响
  `interest_money` double COMMENT '分配股利、利润或偿付利息所支付的现金
  `invest_cost` double COMMENT '投资损失
  `invest_money` double COMMENT '投资所支付的现金
  `invest_money_clean` double COMMENT '投资活动产生的现金流量净额
  `invest_money_total` double COMMENT '投资活动现金流入小计
  `invests_money_total` double COMMENT '投资活动现金流出小计
  `loan_money` double COMMENT '借款所收到的现金
  `manage_money` double COMMENT '经营活动产生的现金流量净额
  `manage_money2` double COMMENT '经营活动产生的现金流量净额
  `manage_org_code` string COMMENT '业务管理机构代码', 
  `manage_org_type` string COMMENT '业务管理机构类型', 
  `money_add_clean` double COMMENT '现金及现金等价物净增加额
  `money_add_clean2` double COMMENT '现金及现金等价物净增加额
  `money_end` double COMMENT '现金的期末余额
  `money_start` double COMMENT '现金的期初余额
  `money_total` double COMMENT '经营活动现金流入小计
  `net_profit` double COMMENT '净利润
  `oth_fiance_money` double COMMENT '收到的其他与筹资活动有关的现金
  `oth_invest_money` double COMMENT '收到的其他与投资活动有关的现金
  `oth_invests_money` double COMMENT '支付的其他与投资活动有关的现金
  `oth_money` double COMMENT '支付的其他与经营活动有关的现金
  `oth_sale_money` double COMMENT '收到的其他与经营活动有关的现金
  `other` double COMMENT '（净利润调节为经营活动现金流量科目下）其他', 
  `other2` double COMMENT '（不涉及现金收支的投资和筹资活动科目下）其他
  `pay_tax` double COMMENT '支付的各项税费
  `project_add` double COMMENT '经营性应付项目的增加
  `project_loss` double COMMENT '经营性应收项目的减少
  `qd_invest_money` double COMMENT '取得投资收益所收到的现金
  `sale_lw_money` double COMMENT '销售商品和提供劳务收到的现金
  `sale_money_total` double COMMENT '经营活动现金流出小计
  `sh_invest_money` double COMMENT '收回投资所收到的现金
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `stock_loss` double COMMENT '存货的减少
  `tax_refund` double COMMENT '收到的税费返还
  `taxes` double COMMENT '递延税款贷项
  `term_assest_loss` double COMMENT '处置固定资产无形资产和其他长期资产的损失
  `worker_money` double COMMENT '支付给职工以及为职工支付的现金
  `wx_assest` double COMMENT '无形资产摊销
  `xs_invest_money` double COMMENT '吸收投资所收到的现金
  `zf_fiance_money_total` double COMMENT '支付的其他与筹资活动有关的现金
COMMENT '人行企业财务信息明细-企业现金流量表（2002版）信息-基础段所包含数据项'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_finan_efab_busine_2002_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049275', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049275')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_finan_efab_busine_2007_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_finan_efab_busine_2007_record`(
  `load_time` string COMMENT '数据加载时间', 
  `absorb_investmentcash` double COMMENT '吸收投资收到的现金
  `activity_flow` double COMMENT '经营活动产生的现金流量净额
  `advance_costincrease` double COMMENT '预提费用增加
  `amortization` double COMMENT '待摊费用减少
  `annual_convertiblebond` double COMMENT '债务转为资本
  `apply_id` string COMMENT '申请单ID', 
  `asset_impairmentpreparation` double COMMENT '资产减值准备
  `available_cash` double COMMENT '取得借款收到的现金
  `balance_cash` double COMMENT '融资租入固定资产
  `business_project` double COMMENT '存货的减少
  `cash_balance` double COMMENT '现金的期末余额
  `cash_cashequivalents` double COMMENT '期初现金及现金等价物余额
  `cash_equivalency` double COMMENT '现金的期初余额
  `cash_equivalents` double COMMENT '现金及现金等价物净增加额
  `cash_financing` double COMMENT '现金等价物的期初余额
  `cash_financingactivities` double COMMENT '收到其他与筹资活动有关的现金
  `cash_flow` double COMMENT '经营活动现金流入小计', 
  `cash_investment` double COMMENT '支付其他与投资活动有关的现金
  `cash_moneyinventory` double COMMENT '筹资活动现金流入小计
  `cashflow_investmentfinancing` double COMMENT '现金及现金等价物净增加额
  `debt_capital` double COMMENT '经营活动产生的现金流量净额
  `deferred_liability` double COMMENT '递延所得税资产减少
  `depreciation_assets` double COMMENT '固定资产折旧、油气资产折耗、生产性生物资产折旧
  `dividend_payments` double COMMENT '分配股利、利润或偿付利息所支付的现金
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `exchange_rateinfluence` double COMMENT '汇率变动对现金及现金等价物的影响
  `final_cashequivalents` double COMMENT '期末现金及现金等价物余额
  `financial_cost` double COMMENT '公允价值变动损失
  `financial_statement` string COMMENT '财务报表编号', 
  `financing_fixedassets` double COMMENT '一年内到期的可转换公司债券
  `fixed_assetloss` double COMMENT '处置固定资产无形资产和其他长期资产的损失
  `fixed_assetsintangible` double COMMENT '处置固定资产无形资产和其他长期资产所收回的现金净额
  `fixed_intangible` double COMMENT '购建固定资产无形资产和其他长期资产所支付的现金
  `fm_report_id` string COMMENT '行内报告id', 
  `initial_balancecash` double COMMENT '（不涉及现金收支的投资和筹资活动科目下）其他
  `intangible_amortization` double COMMENT '无形资产摊销
  `inventory_fundraisingactivities` double COMMENT '筹资活动现金流出小计
  `inventory_reduction` double COMMENT '递延所得税负债增加
  `investment_activitiescash` double COMMENT '收到其他与投资活动有关的现金
  `investment_activitycash` double COMMENT '投资活动现金流入小计
  `investment_activitymicrometer` double COMMENT '投资活动现金流出小计
  `investment_income` double COMMENT '取得投资收益所收到的现金
  `investment_loss` double COMMENT '财务费用
  `investment_paymentcash` double COMMENT '投资所支付的现金
  `labor_cash` double COMMENT '购买laborCash、接受劳务支付的现金', 
  `longtime_amortization` double COMMENT '长期待摊费用摊销
  `loss_ofvalue` double COMMENT '固定资产报废损失
  `management_institutions` string COMMENT '业务管理机构类型', 
  `merchandise_service_cash` double COMMENT '销售商品和提供劳务收到的现金', 
  `net_cash` double COMMENT '取得子公司及其他营业单位支付的现金净额
  `net_cashgain` double COMMENT '现金等价物的期末余额
  `net_cashraised` double COMMENT '筹集活动产生的现金流量净额
  `net_investmentactivity` double COMMENT '投资活动产生的现金流量净额
  `net_profit` double COMMENT '净利润
  `net_profitoperation` double COMMENT '经营性应付项目的增加
  `operating_cashsubtotal` double COMMENT '经营活动现金流出小计
  `operation_generatescash` double COMMENT '（净利润调节为经营活动现金流量科目下）其他
  `operation_handlingproject` double COMMENT '经营性应收项目的减少
  `organization_code` string COMMENT '业务管理机构代码', 
  `other_fundraisingactivities` double COMMENT '支付其他与筹资活动有关的现金
  `pay_staff_cash` double COMMENT '支付给职工以及为职工支付的现金', 
  `payment_operation` double COMMENT '支付其他与经营活动有关的现金', 
  `receive_cashrelatedcash` double COMMENT '收到其他与经营活动有关的现金', 
  `recovery_investment` double COMMENT '收回投资所收到的现金
  `reduced_assets` double COMMENT '投资损失
  `repayment_debtpayments` double COMMENT '偿还债务所支付的现金
  `report_date` string COMMENT '报表年份', 
  `report_type` string COMMENT '报表类型', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `subsidiary_businessunit` double COMMENT '处置子公司及其他营业单位收到的现金净额
  `tax_return` double COMMENT '收到的税费返还
  `taxes_paid` double COMMENT '支付的各项税费', 
  `types_segmentation` string COMMENT '报表类型细分')
COMMENT '人行企业财务信息明细-企业现金流量表（2007版）信息单元-现金流量表（2007版）段'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_finan_efab_busine_2007_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049294', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049294')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_finan_efmc_company_profit_2002_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_finan_efmc_company_profit_2002_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `ava_profit` double COMMENT '可供投资者分配的利润
  `busine_out_income` double COMMENT '营业外收入
  `busine_out_sale` double COMMENT '营业外支出
  `busine_profit` double COMMENT '营业利润
  `busine_sale` double COMMENT '营业费用
  `busines_org` string COMMENT '业务管理机构类型', 
  `busines_org_code` string COMMENT '业务管理机构代码', 
  `buy_income` double COMMENT '代购代销收入
  `distribute_profit` double COMMENT '可供分配的利润
  `dividen` double COMMENT '应付优先股股利
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `dx_profit` double COMMENT '单项留用的利润
  `finan_sale` double COMMENT '财务费用
  `finance_number` string COMMENT '财务报表编号', 
  `flow_money` double COMMENT '补充流动资本
  `fm_report_id` string COMMENT '行内报告id', 
  `futur_profit` double COMMENT '期货收益
  `income_fhb_profit` double COMMENT '（营业外收入科目下）非货币性交易收益
  `income_fk_profit` double COMMENT '（营业外收入科目下）罚款净收入
  `income_gd_profit` double COMMENT '（营业外收入科目下）处置固定资产净收益
  `income_tax` double COMMENT '所得税
  `income_wx_profit` double COMMENT '（营业外收入科目下）出售无形资产收益
  `invest_profit` double COMMENT '投资收益
  `main_busine_income` double COMMENT '主营业务收入
  `main_cost` double COMMENT '主营业务成本
  `main_in_income` double COMMENT '（主营业务收入科目下）进口产品销售收入
  `main_inicome` double COMMENT '主营业务收入净额
  `main_out_income` double COMMENT '（主营业务收入科目下）出口产品销售收入
  `main_profit` double COMMENT '主营业务利润
  `main_taxe` double COMMENT '主营业务税金及附加
  `manage_cost` double COMMENT '经营费用
  `manage_sale` double COMMENT '管理费用
  `net_profit` double COMMENT '净利润
  `oth_factor` double COMMENT '其他调整因素
  `other` double COMMENT '（可供分配的利润科目下）其他', 
  `other_cost` double COMMENT '其他（业务成本）
  `other_income` double COMMENT '其他（收入）
  `other_lr_profit` double COMMENT '其他（利润）
  `other_profit` double COMMENT '其他业务利润
  `other_sale` double COMMENT '其他（费用）
  `other_zc` double COMMENT '其他支出
  `out_sale_cost` double COMMENT '（主营业务成本科目下）出口产品销售成本
  `profit` double COMMENT '递延收益
  `profit_invest` double COMMENT '利润归还投资
  `profit_total` double COMMENT '利润总额
  `report_type` string COMMENT '报表类型', 
  `report_type_xf` string COMMENT '报表类型细分', 
  `report_year` string COMMENT '报表年份', 
  `sale_discount` double COMMENT '销售折扣与折让
  `sale_gd_fk` double COMMENT '（营业外支出科目下）罚款支出
  `sale_gd_jz` double COMMENT '（营业外支出科目下）捐赠支出
  `sale_gd_loss` double COMMENT '（营业外支出科目下）债务重组损失
  `sale_gd_sale` double COMMENT '（营业外支出科目下）处置固定资产净损失
  `share_pro_loss` double COMMENT '少数股东损益
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `sub_ks_sub_income` double COMMENT '（补贴收入科目下）补贴前亏损的企业补贴收入
  `subsy_income` double COMMENT '补贴收入
  `supple_loss` double COMMENT '盈余公积补亏
  `tq_accumu` double COMMENT '提取法定盈余公积
  `tq_cb_fund` double COMMENT '提取储备基金
  `tq_fund` double COMMENT '提取职工奖励及福利基金
  `tq_money` double COMMENT '提取法定公益金
  `tq_qy_fund` double COMMENT '提取企业发展基金
  `tq_ry_accumu` double COMMENT '提取任意盈余公积
  `tz_other` double COMMENT '（可供投资者分配的利润科目下）其他
  `un_fp_profit` double COMMENT '未分配利润
  `un_loss` double COMMENT '未确认的投资损失
  `un_profit` double COMMENT '年初未分配利润
  `wages_profit` double COMMENT '（其他科目下）用以前年度含量工资节余弥补利润
  `wages_save` double COMMENT '（其他支出）结转的含量工资包干节余
  `year_after_loss` double COMMENT '（未分配利润科目下）应由以后年度税前利润弥补的亏损
  `yf_dividen` double COMMENT '应付普通股股利
  `zz_dividen` double COMMENT '转作资本的普通股股利
COMMENT '人行企业财务信息明细-企业利润表及利润分配表（2002版）信息-利润及利润分配表（2002版）段所包含的数据项'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_finan_efmc_company_profit_2002_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049309', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049309')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_finan_efmc_company_profit_2007_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_finan_efmc_company_profit_2007_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `base_one_income` double COMMENT '基本每股收益
  `bb_number` string COMMENT '财务报表编号', 
  `bb_type` string COMMENT '报表类型', 
  `bb_type_xf` string COMMENT '报表类型细分', 
  `bb_year` string COMMENT '报表年份', 
  `busine_cost` double COMMENT '营业成本
  `busine_income` double COMMENT '营业收入
  `busine_out_cost` double COMMENT '营业外支出
  `busine_out_income` double COMMENT '营业外收入
  `busine_profit` double COMMENT '营业利润
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `finan_sale` double COMMENT '财务费用
  `fm_report_id` string COMMENT '行内报告id', 
  `fmanage_sale` double COMMENT '管理费用
  `gyjz_profit` double COMMENT '公允价值变动净收益
  `income_tax` double COMMENT '所得税费用
  `main_taxe` double COMMENT '营业税金及附加
  `manage_org_code` string COMMENT '业务管理机构代码', 
  `manage_org_type` string COMMENT '业务管理机构类型', 
  `net_profit` double COMMENT '净利润
  `out_tz_income` double COMMENT '对联营企业和合营企业的投资收益
  `profit_total` double COMMENT '利润总额
  `sale_cost` double COMMENT '销售费用
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `tz_profit` double COMMENT '投资净收益
  `un_ld_loss` double COMMENT '非流动资产损失（其中：非流动资产处置损失）
  `xs_one_income` double COMMENT '稀释每股收益
  `zc_loss` double COMMENT '资产减值损失
COMMENT '人行企业财务信息明细-企业利润表及利润分配表（2007版）信息单元-利润及利润分配（2007版）表段所包含的数据项'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_finan_efmc_company_profit_2007_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049312', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049312')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_finan_efpb_basic_1997_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_finan_efpb_basic_1997_record`(
  `load_time` string COMMENT '数据加载时间', 
  `accident_income` double COMMENT '预算外资金收入
  `accident_spending` double COMMENT '预算外资金支出
  `apply_id` string COMMENT '申请单ID', 
  `back_previous_business_out` double COMMENT '收回以前年度事业支出
  `balance_allocation` double COMMENT '结余分配
  `business_balance` double COMMENT '事业结余
  `business_income` double COMMENT '事业收入
  `business_income_subtotal` double COMMENT '事业收入小计
  `business_spending` double COMMENT '事业支出
  `business_spending_subtotal` double COMMENT '事业支出小计
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `eb_construction_funds` double COMMENT '结转自筹基建
  `financial_statement_no` string COMMENT '财务报表编号', 
  `financial_subsidy_spending` double COMMENT '财政补助支出
  `fiscal_subsidy_income` double COMMENT '财政补助收入
  `fm_report_id` string COMMENT '行内报告id', 
  `income_tax` double COMMENT '应交所得税
  `manage_balance` double COMMENT '经营结余
  `manage_spending` double COMMENT '经营支出
  `manage_spending_subtotal` double COMMENT '经营支出小计
  `management_org_code` string COMMENT '业务管理机构代码', 
  `management_org_type` string COMMENT '业务管理机构类型', 
  `normal_income_balance` double COMMENT '正常收入结余
  `operating_income` double COMMENT '经营收入
  `operating_income_subtotal` double COMMENT '经营收入小计
  `other_balance_allocation` double COMMENT '其他结余分配
  `other_income` double COMMENT '其他（收入）
  `previous_manage_losses` double COMMENT '以前年度经营亏损
  `report_date` string COMMENT '报表年份', 
  `report_type` string COMMENT '报表类型', 
  `report_type_segmentation` string COMMENT '报表类型细分', 
  `sales_tax` double COMMENT '销售税金
  `sales_tax_two` double COMMENT '销售税金
  `set_aside_fund` double COMMENT '拨出经费
  `set_aside_special_fund` double COMMENT '拨出专款
  `special_fund` double COMMENT '专用基金
  `special_fund_spending` double COMMENT '专款支出
  `special_fund_subtotal` double COMMENT '拨入专款小计
  `special_money_subtotal` double COMMENT '专款小计
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `subsidiary_unit_money` double COMMENT '附属单位缴款
  `subsidiary_unit_spending` double COMMENT '对附属单位补助
  `super_subsidy_income` double COMMENT '上级补助收入
  `total_income` double COMMENT '收入总计
  `total_spending` double COMMENT '支出总计
  `transfer_business_fund` double COMMENT '转入事业基金
  `up_super_spending` double COMMENT '上缴上级支出
  `withdrawal_fund` double COMMENT '提取专用基金
COMMENT '人行企业财务信息明细-事业单位收入支出表（1997版）信息单元-事业单位收入支出表（1997版）段所包含的数据项'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_finan_efpb_basic_1997_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049320', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049320')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_finan_efpb_basic_2013_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_finan_efpb_basic_2013_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `bb_number` string COMMENT '财务报表编号', 
  `bb_type` string COMMENT '报表类型', 
  `bb_type_xf` string COMMENT '', 
  `bb_year` string COMMENT '报表年份', 
  `busine_balance` double COMMENT '弥补以前年度亏损后的经营结余
  `busine_cost` double COMMENT '经营支出
  `busines_balance` double COMMENT '本期经营结余
  `busines_income` double COMMENT '经营收入
  `bz_balance` double COMMENT '本期财政补助结转结余
  `bz_cost` double COMMENT '对附属单位补助支出
  `bz_income` double COMMENT '财政补助收入
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `high_bz_income` double COMMENT '上级补助收入
  `jz_income` double COMMENT '（其他收入科目下）捐赠收入
  `manage_org_code` string COMMENT '业务管理机构代码', 
  `manage_org_type` string COMMENT '业务管理机构类型', 
  `oth_cost` double COMMENT '其他支出
  `oth_income` double COMMENT '其他收入
  `sj_income` double COMMENT '附属单位上缴收入
  `sjsj_cost` double COMMENT '上缴上级支出
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `sy_balance` double COMMENT '本期事业结转结余
  `sy_cost` double COMMENT '事业支出（财政补助支出）
  `sy_income` double COMMENT '事业收入
  `syl_cost` double COMMENT '事业类支出
  `syl_income` double COMMENT '事业类收入
  `tax` double COMMENT '应缴企业所得税
  `tq_fund` double COMMENT '提取专用基金
  `un_cz_balance` double COMMENT '非财政补助结转
  `un_sy_cost` double COMMENT '事业支出（非财政补助支出）
  `year_balance` double COMMENT '本年非财政补助结转结余
  `year_uncz_balance` double COMMENT '本年非财政补助结余
  `zr_fund` double COMMENT '转入事业基金
COMMENT '人行企业财务信息明细-事业单位收入支出表（2013版）信息单元-事业单位收入支出表（2013版）段所包含的数据项'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_finan_efpb_basic_2013_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049326', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049326')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_finan_efsa_ass_liabily_1997_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_finan_efsa_ass_liabily_1997_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `ass_class_total` double COMMENT '资产部类总计
  `ass_total` double COMMENT '资产合计
  `bank_money` double COMMENT '银行存款
  `bc_ek_money` double COMMENT '拨出专款
  `bc_fund` double COMMENT '拨出经费
  `buss_manage_org` string COMMENT '业务管理机构类型', 
  `buss_manage_org_code` string COMMENT '业务管理机构代码', 
  `career_balance` double COMMENT '事业结余
  `career_fund` double COMMENT '事业基金
  `career_income` double COMMENT '事业收入
  `cash` double COMMENT '现金
  `cause_ex` double COMMENT '事业支出
  `commy_bund` double COMMENT '一般基金
  `construction` double COMMENT '结转自筹基建
  `cost` double COMMENT '成本费用
  `debit_money` double COMMENT '借记款项
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `ek_money_ex` double COMMENT '专款支出
  `ex_total` double COMMENT '支出合计
  `fin_report_number` string COMMENT '财务报表编号', 
  `fix_ass` double COMMENT '无形资产
  `fixed_bund` double COMMENT '固定基金
  `fm_report_id` string COMMENT '行内报告id', 
  `gd_money` double COMMENT '固定资产
  `higher_grant` double COMMENT '上级补助收入
  `income_total` double COMMENT '收入合计
  `invest_bund` double COMMENT '投资基金
  `liabily_class_total` double COMMENT '负债部类总计
  `liabily_total` double COMMENT '负债合计
  `manage_balance` double COMMENT '经营结余
  `manage_ex` double COMMENT '经营支出
  `manage_income` double COMMENT '经营收入
  `net_acc_total` double COMMENT '净资产合计
  `oth_income` double COMMENT '其他收入
  `oth_yis_money` double COMMENT '其他应付款
  `oth_ys_money` double COMMENT '其他应收款
  `out_inverst` double COMMENT '对外投资
  `product` double COMMENT '产成品
  `report_type` string COMMENT '报表类型', 
  `report_type_xf` string COMMENT '报表类型细分', 
  `report_year` string COMMENT '报表年份', 
  `restr_money` double COMMENT '拨入专款
  `sj_sj_ex` double COMMENT '上缴上级支出
  `special_bund` double COMMENT '专用基金
  `state_grant` double COMMENT '财政补助收入
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `stuff` double COMMENT '材料
  `subsidy` double COMMENT '对附属单位补助
  `sus_pay` double COMMENT '附属单位缴款
  `tax` double COMMENT '销售税金
  `tax_payable` double COMMENT '应付税金', 
  `yf_acc_money` double COMMENT '预付账款
  `yif_acc_money` double COMMENT '应付账款
  `yif_bill` double COMMENT '应付票据
  `yis_acc_money` double COMMENT '预收账款
  `yj_acc_money` double COMMENT '应缴财政专户款
  `yj_budget` double COMMENT '应缴预算款
  `ys_acc_money` double COMMENT '应收账款
  `ys_bill` double COMMENT '应收票据
COMMENT '人行企业财务信息明细-事业单位资产负债表（1997版）信息单元-事业单位资产负债表（1997版）段所包含的数据项'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_finan_efsa_ass_liabily_1997_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049336', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049336')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_finan_efsa_ass_liabily_2013_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_finan_efsa_ass_liabily_2013_record`(
  `load_time` string COMMENT '数据加载时间', 
  `accounts_receivable` double COMMENT '应收账款
  `accumulated_depreciation` double COMMENT '累计折旧
  `accumulative_amortization` double COMMENT '累计摊销
  `advance_payment` double COMMENT '预付账款
  `apply_id` string COMMENT '申请单ID', 
  `business_balance` double COMMENT '经营结余
  `business_organization` string COMMENT '业务管理机构代码', 
  `deferred_revenue` double COMMENT '预收账款
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `enterprise_balance` double COMMENT '事业结余
  `enterprise_funds` double COMMENT '事业基金
  `finance_returnquota` double COMMENT '财政应返还额度
  `financial_balance` double COMMENT '财政补助结余
  `financial_forward` double COMMENT '财政补助结转
  `financial_statementnumber` string COMMENT '财务报表编号', 
  `fixed_assets` double COMMENT '固定资产原价', 
  `fm_report_id` string COMMENT '行内报告id', 
  `intangible_assets` double COMMENT '无形资产
  `inventory` double COMMENT '存货
  `longterm_borrowing` double COMMENT '长期借款
  `longterm_investment` double COMMENT '长期投资
  `longterm_payables` double COMMENT '长期应付款
  `lossoverflow_disposed` double COMMENT '待处置资产损溢
  `monetary_resources` double COMMENT '货币资金
  `noncurrent_fund` double COMMENT '非流动资产基金
  `nonfinancial_balance` double COMMENT '非财政补助结余
  `nonfinancial_forward` double COMMENT '非财政补助结转
  `notes_receivable` double COMMENT '应收票据
  `originalprice_fixedassets` double COMMENT '固定资产原价
  `originalprice_intangibleassets` double COMMENT '无形资产原价
  `other_payables` double COMMENT '其他应付款
  `other_receivables` double COMMENT '其他应收款
  `othercurrent_assets` double COMMENT '其他流动资产
  `othercurrent_liabilities` double COMMENT '其他流动负债
  `pay_fiscalrevenue` double COMMENT '应缴财政专户款
  `pay_taxes` double COMMENT '应缴税费
  `pay_treasury` double COMMENT '应缴国库款
  `payable_accounts` double COMMENT '应付账款
  `payable_employee` double COMMENT '应付职工薪酬
  `payable_notes` double COMMENT '应付票据
  `projects_underconstruction` double COMMENT '在建工程
  `report_date` string COMMENT '报表年份', 
  `report_type` string COMMENT '报表类型', 
  `report_typebreakdown` string COMMENT '报表类型细分', 
  `shortterm_investments` double COMMENT '短期投资
  `special_fund` double COMMENT '专用基金
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `total_assets` double COMMENT '资产总计
  `total_liabilities` double COMMENT '负债合计
  `total_liabilities_netassets` double COMMENT '负债和净资产总计
  `total_netassets` double COMMENT '净资产合计
  `totalcurrent_assets` double COMMENT '流动资产合计
  `totalnon_current` double COMMENT '非流动资产合计
  `totlecurrent_liabilities` double COMMENT '流动负债合计
  `totlenoncurrent_liabilities` double COMMENT '非流动负债合计
  `type_businessorganization` string COMMENT '业务管理机构类型')
COMMENT '人行企业财务信息明细-事业单位资产负债表（2013版）信息单元-事业单位资产负债表（2013版）段所包含的数据项'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_finan_efsa_ass_liabily_2013_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049347', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049347')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_get_inf_ejax_xk_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_get_inf_ejax_xk_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `jz_date` string COMMENT '截止日期', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `xk_content` string COMMENT '许可内容', 
  `xk_date` string COMMENT '许可日期', 
  `xk_dept_name` string COMMENT '许可部门名称', 
  `xk_number` string COMMENT '许可记录编号', 
  `xk_type` string COMMENT '许可类型')
COMMENT '人行企业公共信息明细-获得认证 /奖励相关信息-获得许可记录信息段所含数据项'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_get_inf_ejax_xk_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049347', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049347')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_get_inf_enaa_authenticate_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_get_inf_enaa_authenticate_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `authenticate_content` string COMMENT '认证内容', 
  `authenticate_id` string COMMENT '认证记录编号', 
  `authenticate_orgname` string COMMENT '认证部门名称', 
  `authenticate_time` string COMMENT '认证日期', 
  `authenticate_type` string COMMENT '认证类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `expire_time` string COMMENT '截止日期', 
  `fm_report_id` string COMMENT '行内报告id', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '人行企业公共信息明细-获得认证 /奖励相关信息-获得认证记录信息段所含数据项'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_get_inf_enaa_authenticate_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049348', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049348')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_get_inf_enpp_patent_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_get_inf_enpp_patent_record`(
  `load_time` string COMMENT '数据加载时间', 
  `applicat_date` string COMMENT '申请日期', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `grant_date` string COMMENT '授予日期', 
  `info_id` string COMMENT '信息编号', 
  `patent_id` string COMMENT '专利号', 
  `patent_name` string COMMENT '专利名称', 
  `patent_valid_period` string COMMENT '专利有效期', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '人行企业公共信息明细-获得认证 /奖励相关信息-拥有专利情况信息段所含数据项'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_get_inf_enpp_patent_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049348', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049348')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_get_inf_enqq_qual_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_get_inf_enqq_qual_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `approve_date` string COMMENT '批准日期', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `end_date` string COMMENT '截止日期', 
  `fm_report_id` string COMMENT '行内报告id', 
  `ident_depart_name` string COMMENT '认定部门名称', 
  `qual_contents` string COMMENT '资质内容(适用账户：R2)', 
  `qual_record_id` string COMMENT '资质记录编号(适用账户：R2)', 
  `qual_type` string COMMENT '资质类型', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '人行企业公共信息明细-获得认证 /奖励相关信息-获得资质记录信息段所含数据项'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_get_inf_enqq_qual_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049348', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049348')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_get_inf_enrr_reward_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_get_inf_enrr_reward_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `end_date` string COMMENT '截止日期', 
  `fm_report_id` string COMMENT '行内报告id', 
  `grent_date` string COMMENT '授予日期', 
  `reward_depart_name` string COMMENT '奖励部门名称', 
  `reward_fact` string COMMENT '奖励事实', 
  `reward_name` string COMMENT '奖励名称', 
  `reward_record_id` string COMMENT '奖励记录编号(适用账户：R2)', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '人行企业公共信息明细-获得认证 /奖励相关信息-获得奖励记录信息段所含数据'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_get_inf_enrr_reward_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049348', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049348')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_guar_acco_info_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_guar_acco_info_record`(
  `load_time` string COMMENT '数据加载时间', 
  `acc_activ_status` string COMMENT '账户活动状态', 
  `amount` decimal(38,8) COMMENT '金额', 
  `apply_id` string COMMENT '申请单ID', 
  `balance` decimal(38,8) COMMENT '余额', 
  `bus_manager_code` string COMMENT '业务管理机构代码', 
  `bus_manager_type` string COMMENT '业务管理机构类型', 
  `close_date` timestamp COMMENT '关闭日期', 
  `comm_debt_ident` string COMMENT '共同债务标识', 
  `compens_flag` string COMMENT '代偿（垫款）标志', 
  `coun_guar` string COMMENT '反担保方式', 
  `currency` string COMMENT '币种', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `end_date` timestamp COMMENT '到期日期', 
  `five_level_class` string COMMENT '五级分类', 
  `fm_report_id` string COMMENT '行内报告id', 
  `grant_deal_num` string COMMENT '授信协议编号', 
  `guar_account_num` string COMMENT '担保账户编号', 
  `guar_account_type` string COMMENT '担保账户类型', 
  `guar_trans_busi_subdi` string COMMENT '担保交易业务种类细分', 
  `magin_ratio` decimal(38,8) COMMENT '保证金比例', 
  `messa_report_date` timestamp COMMENT '信息报告日期', 
  `open_date` timestamp COMMENT '开立日期', 
  `oter_pay_guar_way` string COMMENT '其他还款保证方式', 
  `risk_exposure` decimal(38,8) COMMENT '风险敞口', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '人行企业信贷交易息明细-担保账户信息-担保账户信息所含信息-在保责任信息段'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_guar_acco_info_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049350', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049350')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_house_info_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_house_info_record`(
  `load_time` string COMMENT '数据加载时间', 
  `acc_id` string COMMENT '账户编号', 
  `apply_id` string COMMENT '申请单ID', 
  `arr_total` double COMMENT '累计欠费金额', 
  `base_social` double COMMENT '缴费基数', 
  `count_date` string COMMENT '统计年月', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fir_date` string COMMENT '初缴年月', 
  `fm_report_id` string COMMENT '行内报告id', 
  `last_date` string COMMENT '最近一次缴费日期', 
  `mon_qf_money` double COMMENT '累计欠费金额', 
  `mon_sj_money` double COMMENT '本月实缴金额', 
  `mon_yj_money` double COMMENT '本月应缴金额', 
  `pay_num` int COMMENT '缴费记录条数', 
  `pay_state` string COMMENT '缴费状态', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `until_date` string COMMENT '缴至年月', 
  `work_num` double COMMENT '职工人数')
COMMENT '人行企业公共信息明细-住房公积金参缴记录-住房公积金缴费记录信息-过去24个月缴费情况信息段所含数据项'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_house_info_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049351', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049351')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_loan_trans_ebbc_close_loan_transa_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_loan_trans_ebbc_close_loan_transa_record`(
  `load_time` string COMMENT '数据加载时间', 
  `account_num` int COMMENT '账户数', 
  `apply_id` string COMMENT '申请单ID', 
  `ass_qual_sort` string COMMENT '资产质量分类', 
  `bus_type` string COMMENT '业务类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '人行企业信息概要-借贷交易汇总信息-已结清借贷交易汇总信息段所含数据项'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_loan_trans_ebbc_close_loan_transa_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049352', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049352')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_loan_trans_ebbl_liabihi_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_loan_trans_ebbl_liabihi_record`(
  `load_time` string COMMENT '数据加载时间', 
  `all_debt_acc_num` int COMMENT '全部负债账户数', 
  `all_debt_blance` double COMMENT '全部负债余额', 
  `apply_id` string COMMENT '申请单ID', 
  `atten_debt_acc_num` int COMMENT '关注类负债账户数', 
  `atten_debt_balance` double COMMENT '关注类负债余额', 
  `bad_debt_acc_num` int COMMENT '不良类负债账户数', 
  `bad_debt_balance` double COMMENT '不良类负债余额', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `month` string COMMENT '月份', 
  `overd_prin` double COMMENT '逾期本金', 
  `overd_prin_acc_num` int COMMENT '逾期本金账户数', 
  `overdue_acc_num` int COMMENT '逾期账户数', 
  `overdue_lump_sum` double COMMENT '逾期总额', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '人行企业信息概要-借贷交易汇总信息-负债历史汇总信息段所含组合数据'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_loan_trans_ebbl_liabihi_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049354', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049354')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_loan_trans_ebbu_unloan_transa_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_loan_trans_ebbu_unloan_transa_record`(
  `load_time` string COMMENT '数据加载时间', 
  `account_num` int COMMENT '账户数', 
  `apply_id` string COMMENT '申请单ID', 
  `ass_qual_sort` double COMMENT '资产质量分类', 
  `balance` double COMMENT '余额', 
  `bus_type` string COMMENT '业务类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '人行企业信息概要-借贷交易汇总信息-其他借贷交易分类汇总'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_loan_trans_ebbu_unloan_transa_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049354', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049354')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_pub_uti_bill_acco_part_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_pub_uti_bill_acco_part_record`(
  `load_time` string COMMENT '数据加载时间', 
  `accumu_arrears` double COMMENT '累计欠费金额', 
  `amount_mon` double COMMENT '本月应缴金额', 
  `apply_id` string COMMENT '申请单ID', 
  `bus_type` string COMMENT '业务类型', 
  `cumu_arrear_amou` double COMMENT '累计欠费金额', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `paidamount_mon` double COMMENT '本月实缴金额', 
  `pay_status` string COMMENT '缴费状态', 
  `payment_status` string COMMENT '缴费状态', 
  `payrec_number` int COMMENT '缴费记录条数', 
  `pub_uti_billacc_num` string COMMENT '公用事业缴费账户编号', 
  `pub_uti_comp_name` string COMMENT '公用事业单位名称', 
  `stati_year_and_month` string COMMENT '统计年月', 
  `statis_year` string COMMENT '统计年月', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '人行企业非信贷记录信息明细-公用事业缴费账户信息-公用事业缴费账户信息单元-过去 24 个月缴费情况信息段'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_pub_uti_bill_acco_part_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049355', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049355')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_rat_inform_errr_rating_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_rat_inform_errr_rating_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `rating_id` string COMMENT '评级信息编号', 
  `rating_orgname` string COMMENT '评级机构名称', 
  `rating_result` string COMMENT '评级结果', 
  `rating_time` timestamp COMMENT '评级日期', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '人行企业评级信息-评级信息单元所含数据项'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_rat_inform_errr_rating_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049356', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049356')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_re_pay_inform_unit_esrs_lr_transaction_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_re_pay_inform_unit_esrs_lr_transaction_record`(
  `load_time` string COMMENT '数据加载时间', 
  `acc_rec_num` int COMMENT '被追偿账户数', 
  `account_num` double COMMENT '账户数', 
  `apply_id` string COMMENT '申请单ID', 
  `att_balance` double COMMENT '关注类余额', 
  `bad_balance` double COMMENT '不良类余额', 
  `balance` double COMMENT '余额', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `liabily_type` int COMMENT '责任类型', 
  `repay_amount` string COMMENT '还款责任金额', 
  `repay_type_num` int COMMENT '还款责任类型数量', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '人行企业信息概要-相关还款责任汇总信息-担保交易相关还款责任汇总信息段所含数据项'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_re_pay_inform_unit_esrs_lr_transaction_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049357', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049357')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_re_pay_inform_unit_esrs_sr_transaction_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_re_pay_inform_unit_esrs_sr_transaction_record`(
  `load_time` string COMMENT '数据加载时间', 
  `acc_rec_balance` double COMMENT '被追偿账户余额
  `acc_rec_num` int COMMENT '被追偿账户数', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `liabily_tyoe` int COMMENT '责任类型', 
  `oth_acc_att_balance` double COMMENT '其他借贷交易账户关注类余额', 
  `oth_acc_bad_balance` double COMMENT '其他借贷交易账户不良类余额', 
  `oth_acc_balance` double COMMENT '其他借贷交易账户余额', 
  `oth_acc_num` int COMMENT '其他借贷交易账户数', 
  `oth_amount` double COMMENT '其他借贷交易的还款责任金额', 
  `repay_rec_acc_amount` int COMMENT '被追偿账户的还款责任金额', 
  `repay_type_num` int COMMENT '还款责任类型数量', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '人行企业信息概要-相关还款责任汇总信息-借贷交易相关还款责任汇总信息段所含数据项'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_re_pay_inform_unit_esrs_sr_transaction_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049359', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049359')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_rela_repay_reson_ecll_loan_account_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_rela_repay_reson_ecll_loan_account_record`(
  `load_time` string COMMENT '数据加载时间', 
  `account_num` string COMMENT '账户数', 
  `account_type` string COMMENT '账户类型', 
  `apply_id` string COMMENT '申请单ID', 
  `balance` double COMMENT '余额', 
  `bus_manager_code` string COMMENT '业务管理机构代码', 
  `bus_manager_type` string COMMENT '业务管理机构类型', 
  `bus_type` string COMMENT '业务类型', 
  `bus_type_subdivision` string COMMENT '业务种类细分', 
  `credits` double COMMENT '信用额度', 
  `currency` string COMMENT '币种', 
  `currency_amount` string COMMENT '币种（相关还款责任金额）', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `expiry_date` string COMMENT '到期日期', 
  `five_level_sort` string COMMENT '五级分类', 
  `fm_report_id` string COMMENT '行内报告id', 
  `guarantee_contract_num` string COMMENT '保证合同编号', 
  `info_report_date` string COMMENT '信息报告日期', 
  `lave_repay_month` int COMMENT '剩余还款月数', 
  `loan_amount` double COMMENT '借款金额', 
  `open_date` string COMMENT '开立日期', 
  `overdue_captal` double COMMENT '逾期本金', 
  `overdue_month` int COMMENT '逾期月数', 
  `overdue_total` double COMMENT '逾期总额', 
  `primary_borrow_id_type` string COMMENT '主借款人身份类别', 
  `related_repayment_amount` double COMMENT '相关还款责任金额', 
  `related_repayment_type` string COMMENT '相关还款责任类型', 
  `repay_status` string COMMENT '还款状态', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '人行企业信贷交易息明细-相关还款责任信息-相关还款责任借贷账户（不含贴现）信息单元所含数据项'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_rela_repay_reson_ecll_loan_account_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049361', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049361')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_rela_repay_reson_ecsg_guaract_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_rela_repay_reson_ecsg_guaract_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `balance` double COMMENT '余额', 
  `bus_manager_code` string COMMENT '业务管理机构代码', 
  `bus_manager_type` string COMMENT '业务管理机构类型', 
  `bus_type_subdivision` string COMMENT '业务种类细分', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `five_level_sort` string COMMENT '五级分类', 
  `fm_report_id` string COMMENT '行内报告id', 
  `guarantee_amount` double COMMENT '担保金额', 
  `guarantee_branch_sum_num` string COMMENT '担保账户分机构汇总信息编号', 
  `guarantee_contract_num` string COMMENT '保证合同编号', 
  `related_repayment_amount` double COMMENT '相关还款责任金额', 
  `related_repayment_type` string COMMENT '相关还款责任类型', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '人行企业信贷交易息明细-相关还款责任信息-相关还款责任担保账户分机构汇总信息单元'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_rela_repay_reson_ecsg_guaract_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049361', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049361')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_rela_repay_reson_escu_corr_unit_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_rela_repay_reson_escu_corr_unit_record`(
  `load_time` string COMMENT '数据加载时间', 
  `account_no` int COMMENT '账户数', 
  `apply_id` string COMMENT '申请单ID', 
  `balance` double COMMENT '余额', 
  `borrowing_fund` double COMMENT '借款金额', 
  `category_segmentation` string COMMENT '担保交易业务种类细分', 
  `contract_no` string COMMENT '保证合同编号', 
  `duty_fund` double COMMENT '相关还款责任金额', 
  `duty_type` string COMMENT '相关还款责任类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `five_categories` string COMMENT '五级分类', 
  `fm_report_id` string COMMENT '行内报告id', 
  `org_code` string COMMENT '业务管理机构代码', 
  `org_type` string COMMENT '组织机构类型 ', 
  `overdue_principal` double COMMENT '逾期本金', 
  `overdue_total_fund` double COMMENT '逾期总额', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `total_no` string COMMENT '贴现账户分机构汇总信息编号')
COMMENT '人行企业相关还款责任贴现账户分机构汇总信息单元相关还款责任贴现账户分机构汇总信息单元'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_rela_repay_reson_escu_corr_unit_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049362', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049362')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_relev_inf_enee_entry_green_chann_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_relev_inf_enee_entry_green_chann_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `approve_depart_name` string COMMENT '批准部门名称', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `effect_date` string COMMENT '生效日期', 
  `export_goods_name` string COMMENT '出口商品名称', 
  `fm_report_id` string COMMENT '行内报告id', 
  `info_id` string COMMENT '信息编号', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '人行企业公共信息明细-进出口检验相关信息-出入境检验检疫绿色通道信息段'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_relev_inf_enee_entry_green_chann_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049363', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049363')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_relev_inf_enme_exemp_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_relev_inf_enme_exemp_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `approve_depart_name` string COMMENT '批准部门名称', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `end_date` string COMMENT '截至日期', 
  `exempt_name` string COMMENT '免验商品名称', 
  `exempt_num` string COMMENT '免验号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `info_id` string COMMENT '信息编号', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '人行企业公共信息明细-进出口检验相关信息-进出口商品免验信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_relev_inf_enme_exemp_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049363', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049363')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_relev_inf_entt_test_sort_supe_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_relev_inf_entt_test_sort_supe_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `effect_date` string COMMENT '生效日期', 
  `end_date` string COMMENT '截至日期', 
  `fm_report_id` string COMMENT '行内报告id', 
  `info_id` string COMMENT '信息编号', 
  `jurisdiction` string COMMENT '管辖直属局', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `superv_depart_name` string COMMENT '监管部门名称', 
  `superv_level` string COMMENT '监管级别')
COMMENT '人行企业公共信息明细-进出口检验相关信息-进出口商品检验分类监管信息段'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_relev_inf_entt_test_sort_supe_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049363', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049363')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_rephead_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_rephead_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `company_identity_num` int COMMENT '企业身份标识个数', 
  `company_name` string COMMENT '企业名称', 
  `dollar_to_rmb` double COMMENT '美元折人民币汇率 ', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `exchange_date` string COMMENT '汇率有效日期 ', 
  `fm_report_id` string COMMENT '行内报告id', 
  `objection_num` int COMMENT '企业身份标识号码', 
  `query_org` string COMMENT '查询机构代码 ', 
  `query_reason` string COMMENT '查询原因代码 ', 
  `report_id` string COMMENT '报告编号 ', 
  `report_time` timestamp COMMENT '报告时间 ', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '人行企业报告头-报告头信息单元-身份标识信息段数据项-企业身份信息数据项'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_rephead_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049364', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049364')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_sec_trans_inform_essc_clear_inform_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_sec_trans_inform_essc_clear_inform_record`(
  `load_time` string COMMENT '数据加载时间', 
  `account_num` int COMMENT '账户数', 
  `apply_id` string COMMENT '申请单ID', 
  `aq_class` string COMMENT '资产质量分类', 
  `business_type` string COMMENT '业务类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `st_class_num` int COMMENT '担保交易分类汇总条目数量', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '人行企业信息概要-担保交易汇总信息-已结清担保交易汇总信息段'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_sec_trans_inform_essc_clear_inform_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049365', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049365')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_sec_trans_inform_essu_un_clear_inform_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_sec_trans_inform_essu_un_clear_inform_record`(
  `load_time` string COMMENT '数据加载时间', 
  `account_num` int COMMENT '账户数', 
  `all_debt_acc_num` string COMMENT '资产质量分类', 
  `apply_id` string COMMENT '申请单ID', 
  `balance` double COMMENT '余额', 
  `business_type` string COMMENT '业务类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `st_class_num` int COMMENT '担保交易分类汇总条目数量', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '人行企业信息概要-担保交易汇总信息-未结清担保交易汇总信息段'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_sec_trans_inform_essu_un_clear_inform_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049365', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049365')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_state_inform_ekay_yi_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_state_inform_ekay_yi_record`(
  `load_time` string COMMENT '数据加载时间', 
  `add_date` string COMMENT '添加日期
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `obj_bs` string COMMENT '对象标识
  `obj_bs_content` string COMMENT '标注或声明内容
  `obj_bs_type` double COMMENT '标注及声明类型
  `obj_type` string COMMENT '对象类型
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '人行企业声明及异议标注信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_state_inform_ekay_yi_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049366', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049366')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_summa_basic_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_summa_basic_record`(
  `load_time` string COMMENT '数据加载时间', 
  `ac_gt_balance` double COMMENT '关注类担保交易余额', 
  `ac_lt_balance` double COMMENT '关注类借贷交易余额', 
  `ads_record_num` double COMMENT '行政处罚记录条数', 
  `apply_id` string COMMENT '申请单ID', 
  `arr_record_num` double COMMENT '欠税记录条数', 
  `bc_balance` double COMMENT '不良类担保交易余额', 
  `bc_lt_balance` double COMMENT '不良类借贷交易余额', 
  `ct_org_num` double COMMENT '发生信贷交易的机构数', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `enforce_record_num` double COMMENT '强制执行记录条数', 
  `first_ct_year` string COMMENT '首次有信贷交易的年份', 
  `first_rm_year` string COMMENT '首次有相关还款责任的年份', 
  `fm_report_id` string COMMENT '行内报告id', 
  `gt_balance` double COMMENT '担保交易余额', 
  `judg_record_num` double COMMENT '民事判决记录条数', 
  `lt_balance` double COMMENT '借贷交易余额', 
  `not_ct_account_num` double COMMENT '非信贷交易账户数', 
  `re_lt_balance` double COMMENT '被追偿的借贷交易余额', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `unct_org_num` double COMMENT '当前有未结清信贷交易的机构数')
COMMENT '人行企业信息概要-信用提示-非信贷交易及公共信息提示'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_summa_basic_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049368', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049368')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_summa_loan_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_summa_loan_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `ebbc_advance_bus_acc_num` int COMMENT '垫款业务账户数', 
  `ebbc_advance_bus_money` double COMMENT '垫款业务余额', 
  `ebbc_ass_disp_bus_acc_num` int COMMENT '资产处置业务账户数', 
  `ebbc_ass_disp_bus_blance` double COMMENT '资产处置业务余额', 
  `ebbc_disp_finish_date` string COMMENT '处置完成日期', 
  `ebbc_other_loan_trans_sum_num` int COMMENT '其他借贷交易分类汇总条目数量', 
  `ebbc_settle_date` string COMMENT '结清日期', 
  `ebbl_month_num` int COMMENT '月份数', 
  `ebbu_advan_last_repay_date` string COMMENT '垫款最近一次还款日期', 
  `ebbu_advance_bus_acc_num` double COMMENT '垫款业务账户数', 
  `ebbu_advance_bus_blance` double COMMENT '垫款业务余额', 
  `ebbu_ass_disp_bus_acc_num` int COMMENT '资产处置业务账户数', 
  `ebbu_ass_disp_bus_blance` double COMMENT '资产处置业务余额', 
  `ebbu_last_time_disp_date` string COMMENT '最近一次处置日期', 
  `ebbu_other_loan_trans_sum_num` int COMMENT '其他借贷交易分类汇总条目数量', 
  `ebbu_overdue_inter_and_other` double COMMENT '逾期利息及其他', 
  `ebbu_overdue_princ` double COMMENT '逾期本金', 
  `ebbu_overdue_total` double COMMENT '逾期总额', 
  `fm_report_id` string COMMENT '行内报告id', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '人行企业信息概要-借贷交易汇总信息-负债历史汇总信息段所含组合数据'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_summa_loan_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049371', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049371')
;
DROP TABLE IF EXISTS adm_sys.rh_ent_tax_arrear_rec_inf_record;
CREATE TABLE IF NOT EXISTS `adm_sys.rh_ent_tax_arrear_rec_inf_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `comptax_authname` string COMMENT '主管税务机关名称', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `statistical_time` string COMMENT '欠税统计时间', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `taxarre_recnum` string COMMENT '欠税记录编号', 
  `total_taxarrears` double COMMENT '欠税总额')
COMMENT '人行企业公共信息明细-欠税信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/rh_ent_tax_arrear_rec_inf_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049371', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049371')
;
DROP TABLE IF EXISTS adm_sys.sw_bgdj_record;
CREATE TABLE IF NOT EXISTS `adm_sys.sw_bgdj_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `bghnr` string COMMENT '变更后内容', 
  `bgqnr` string COMMENT '变更前内容', 
  `bgrq` string COMMENT '变更日期', 
  `bgxm_dm` string COMMENT '变更项目代码', 
  `bgxm_mc` string COMMENT '变更项目名称', 
  `create_time` string COMMENT '数据源查询时间', 
  `data_id` string COMMENT '数据源查询流水号', 
  `data_source` string COMMENT '数据源', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `nsrsbh` string COMMENT '纳税人识别号', 
  `send_type` string COMMENT '贷前贷后标识', 
  `status_flag` string COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息')
COMMENT 'null'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/sw_bgdj_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1716206717')
;
DROP TABLE IF EXISTS adm_sys.sw_jcaj_record;
CREATE TABLE IF NOT EXISTS `adm_sys.sw_jcaj_record`(
  `load_time` string COMMENT '数据加载时间', 
  `ajjczt_dm` string COMMENT '案件状态代码', 
  `ajlx_dm` string COMMENT '案件类型代码', 
  `ajlxmc` string COMMENT '案件类型名称', 
  `ajmc` string COMMENT '案件名称', 
  `ajztmc` string COMMENT '案件状态名称', 
  `apply_id` string COMMENT '申请单ID', 
  `cfjdnr` string COMMENT '处理办法', 
  `clwbbz` string COMMENT '处理完毕标志', 
  `create_time` string COMMENT '数据源查询时间', 
  `data_id` string COMMENT '数据源查询流水号', 
  `data_source` string COMMENT '数据源', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `njqk` string COMMENT '年检情况', 
  `nsrsbh` string COMMENT '纳税人识别号', 
  `send_type` string COMMENT '贷前贷后标识', 
  `ssqk` string COMMENT '诉讼情况', 
  `ssxzcfyj` string COMMENT '税务行政处罚依据', 
  `status_flag` string COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息', 
  `wsnh` string COMMENT '文书年号', 
  `wszg` string COMMENT '文书字轨', 
  `yjfkje` string COMMENT '应缴罚款金额', 
  `zdajbz` string COMMENT '重大案件标志', 
  `zydjqk` string COMMENT '质押冻结情况')
COMMENT 'null'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/sw_jcaj_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1716207053')
;
DROP TABLE IF EXISTS adm_sys.sw_jcxx_record;
CREATE TABLE IF NOT EXISTS `adm_sys.sw_jcxx_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `create_time` string COMMENT '数据源查询时间', 
  `data_id` string COMMENT '数据源查询流水号', 
  `data_source` string COMMENT '数据源', 
  `dbr_dhhm` string COMMENT '法定代表人电话号码', 
  `dbr_yddhhm` string COMMENT '法定代表人移动电话号码', 
  `dbr_zjhm` string COMMENT '法定代表人证件号码', 
  `dbr_zjlx_dm` string COMMENT '法定代表人证件类型代码', 
  `dbr_zjlx_mc` string COMMENT '法定代表人证件类型名称', 
  `dbrmc` string COMMENT '法定代表人姓名', 
  `dhhm` string COMMENT '电话号码', 
  `djzclxdm` string COMMENT '登记注册类型代码', 
  `djzclxmc` string COMMENT '登记注册类型名称', 
  `ds_dm` string COMMENT '地市代码', 
  `ds_mc` string COMMENT '地市', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `end_date` string COMMENT '数据结束日期', 
  `fm_report_id` string COMMENT '行内报告id', 
  `gszch` string COMMENT '工商注册号', 
  `hzdjrq` string COMMENT '核准登记日期', 
  `jyfw` string COMMENT '经营范围', 
  `kyrq` string COMMENT '开业日期', 
  `lsgxdm` string COMMENT '隶属关系代码', 
  `lsgxmc` string COMMENT '隶属关系名称', 
  `md5_dbrmc` string COMMENT '法定代表人姓名MD5值', 
  `md5_zgy` string COMMENT '主管员MD5值', 
  `nslxdm` string COMMENT '纳税类型代码', 
  `nslxmc` string COMMENT '纳税类型名称', 
  `nsrlx` string COMMENT '纳税人类型', 
  `nsrmc` string COMMENT '纳税人名称', 
  `nsrsbh` string COMMENT '纳税人识别号', 
  `nsrztdm` string COMMENT '纳税人状态代码', 
  `nsrztmc` string COMMENT '纳税人状态名称', 
  `qyhgdm` string COMMENT '企业海关代码', 
  `scjyqx_z` string COMMENT '生产经营期限止', 
  `send_type` string COMMENT '贷前贷后标识', 
  `ss_dm` string COMMENT '省份代码', 
  `ss_mc` string COMMENT '省份', 
  `sshydm` string COMMENT '行业明细代码', 
  `sshymc` string COMMENT '行业名称', 
  `start_date` string COMMENT '数据开始日期', 
  `status_flag` string COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息', 
  `swjg_dm` string COMMENT '税务机构代码', 
  `swjg_mc` string COMMENT '税务机构名称', 
  `sykjzd` string COMMENT '所属会计制度代码', 
  `sykjzdmc` string COMMENT '所属会计制度名称', 
  `xydj` string COMMENT '信用等级', 
  `xypffs` string COMMENT '信用评分分数', 
  `xypfsj` string COMMENT '信用评分时间', 
  `yb` string COMMENT '邮编', 
  `yydz` string COMMENT '营业地址', 
  `zcd_dhhm` string COMMENT '注册地电话号码', 
  `zcdz` string COMMENT '注册地址', 
  `zczb` string COMMENT '注册资本', 
  `zczb_bzmc` string COMMENT '注册地币种名称', 
  `zczbbz` string COMMENT '注册资本币种', 
  `zgy` string COMMENT '主管员', 
  `zyrs` string COMMENT '从业人数', 
  `zzjgdm` string COMMENT '组织机构代码')
COMMENT 'null'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/sw_jcxx_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1716207670')
;
DROP TABLE IF EXISTS adm_sys.sw_lrxx_record;
CREATE TABLE IF NOT EXISTS `adm_sys.sw_lrxx_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `bqje` string COMMENT '本期金额', 
  `bsrq` string COMMENT '申报日期', 
  `bys` string COMMENT '本期数', 
  `create_time` string COMMENT '数据源查询时间', 
  `data_id` string COMMENT '数据源查询流水号', 
  `data_source` string COMMENT '数据源', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `nsrsbh` string COMMENT '纳税人识别号', 
  `send_type` string COMMENT '贷前贷后标识', 
  `skssqq` string COMMENT '所属时间起', 
  `skssqz` string COMMENT '所属时间止', 
  `sqje` string COMMENT '上期金额', 
  `status_flag` string COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息', 
  `xm` string COMMENT '项目')
COMMENT 'null'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/sw_lrxx_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1716207955')
;
DROP TABLE IF EXISTS adm_sys.sw_lsxypj_record;
CREATE TABLE IF NOT EXISTS `adm_sys.sw_lsxypj_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `create_time` string COMMENT '数据源查询时间', 
  `data_id` string COMMENT '数据源查询流水号', 
  `data_source` string COMMENT '数据源', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `nsrsbh` string COMMENT '纳税人识别号', 
  `pffs` string COMMENT '税务信用评分分数', 
  `pjnd` string COMMENT '税务信用评价年度', 
  `pjsj` string COMMENT '税务信用评价时间', 
  `send_type` string COMMENT '贷前贷后标识', 
  `status_flag` string COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息', 
  `xypj` string COMMENT '税务信用评级')
COMMENT 'null'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/sw_lsxypj_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1716208562')
;
DROP TABLE IF EXISTS adm_sys.sw_sbxx_record;
CREATE TABLE IF NOT EXISTS `adm_sys.sw_sbxx_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `create_time` string COMMENT '数据源查询时间', 
  `data_id` string COMMENT '数据源查询流水号', 
  `data_source` string COMMENT '数据源', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `jmse` string COMMENT '减免税额', 
  `nsrsbh` string COMMENT '纳税人识别号', 
  `qbxse` string COMMENT '全部销售额', 
  `sbqx` string COMMENT '申报期限', 
  `sbrq` string COMMENT '申报日期', 
  `send_type` string COMMENT '贷前贷后标识', 
  `sssqq` string COMMENT '所属时间起', 
  `sssqz` string COMMENT '所属时间止', 
  `status_flag` string COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息', 
  `ybtse` string COMMENT '应补退税额', 
  `yjse` string COMMENT '预缴税额', 
  `ynse` string COMMENT '应纳税额', 
  `ysxssr` string COMMENT '应税销售收入', 
  `zsxmdm` string COMMENT '征收项目代码', 
  `zsxmmc` string COMMENT '征收项目名称')
COMMENT 'null'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/sw_sbxx_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1716208868')
;
DROP TABLE IF EXISTS adm_sys.sw_sbzzs_xgm_record;
CREATE TABLE IF NOT EXISTS `adm_sys.sw_sbzzs_xgm_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `bqmse` string COMMENT '本期免税额', 
  `bqybtse` string COMMENT '本期应补（退）税额', 
  `bqyjse` string COMMENT '本期预缴税额', 
  `bqynse` string COMMENT '本期应纳税额', 
  `bqynsejze` string COMMENT '本期应纳税额减征额', 
  `ckmsxse` string COMMENT '（五）出口免税销售额', 
  `create_time` string COMMENT '数据源查询时间', 
  `data_id` string COMMENT '数据源查询流水号', 
  `data_source` string COMMENT '数据源', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `ewblxh` string COMMENT '二维表列序号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `hdxse` string COMMENT '核定销售额', 
  `hdynse` string COMMENT '核定应纳税额', 
  `lmc` string COMMENT '列名称', 
  `msxse` string COMMENT '（四）免税销售额', 
  `nsrsbh` string COMMENT '纳税人识别号', 
  `qtmsxse` string COMMENT '其中：其他免税销售额', 
  `sbrq` string COMMENT '申报日期', 
  `send_type` string COMMENT '贷前贷后标识', 
  `skqjkjdptfpbhsxse_3` string COMMENT '税控器具开具的普通发票不含税销售额', 
  `skqjkjdptfpbhsxse_5` string COMMENT '税控器具开具的普通发票不含税销售额', 
  `skqjkjdptfpbhsxse_ckms` string COMMENT '其中：税控器具开具的普通发票销售额', 
  `skqjkjdptfpbhsxse_gdzc` string COMMENT '其中：税控器具开具的普通发票不含税销售额', 
  `skssqq` string COMMENT '所属期起', 
  `skssqz` string COMMENT '所属期止', 
  `status_flag` string COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息', 
  `swjgdkdzzszyfpbhsxse_3` string COMMENT '税务机关代开的增值税专用发票不含税销售额', 
  `swjgdkdzzszyfpbhsxse_5` string COMMENT '税务机关代开的增值税专用发票不含税销售额', 
  `wdqzdmse` string COMMENT '其中：未达起征点免税额', 
  `wdqzdxse` string COMMENT '其中：未达起征点销售额', 
  `xssygdgdzcbhsxse` string COMMENT '（三）销售使用过的固定资产不含税销售额', 
  `xwqymse` string COMMENT '其中：小微企业免税额', 
  `xwqymsxse` string COMMENT '其中：小微企业免税销售额', 
  `ynsehj` string COMMENT '应纳税额合计', 
  `yzzzsbhsxse_3` string COMMENT '（一）应征增值税不含税销售额（3%征收率）', 
  `yzzzsbhsxse_5` string COMMENT '（二）应征增值税不含税销售额（5%征收率）')
COMMENT 'null'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/sw_sbzzs_xgm_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1716209458')
;
DROP TABLE IF EXISTS adm_sys.sw_sbzzs_ybr_record;
CREATE TABLE IF NOT EXISTS `adm_sys.sw_sbzzs_ybr_record`(
  `load_time` string COMMENT '数据加载时间', 
  `ajybfjsxse` string COMMENT '按简易办法计税销售额', 
  `apply_id` string COMMENT '申请单ID', 
  `asysljsxse` string COMMENT '按适用税率计税销售额', 
  `bqjnqjse` string COMMENT '④本期缴纳欠缴税额', 
  `bqjnsqynse` string COMMENT '③本期缴纳上期应纳税额', 
  `bqrkcbse` string COMMENT '本期入库查补税额', 
  `bqybtse` string COMMENT '本期应补(退)税额', 
  `create_time` string COMMENT '数据源查询时间', 
  `data_id` string COMMENT '数据源查询流水号', 
  `data_source` string COMMENT '数据源', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `ewblxh` string COMMENT '二维表列序号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `jxse` string COMMENT '进项税额（专票）', 
  `jxsezc` string COMMENT '进项税额转出', 
  `jybf_ynse` string COMMENT '简易计税办法计算的应纳税额', 
  `jzjtsjtse` string COMMENT '即征即退实际退税额', 
  `lmc` string COMMENT '列名称', 
  `mdtbfckxse` string COMMENT '免抵退办法出口销售额', 
  `mdtytse` string COMMENT '免、抵、退应退税额', 
  `msxse` string COMMENT '免税销售额', 
  `nsrsbh` string COMMENT '纳税人识别号', 
  `qcwjcbse` string COMMENT '期初未缴查补税额', 
  `qcwjse` string COMMENT '期初未缴税额（多缴为负数）', 
  `qmldse` string COMMENT '期末留抵税额', 
  `qmwjcbse` string COMMENT '期末未缴查补税额', 
  `qmwjse` string COMMENT '期末未缴税额（多缴为负数）', 
  `qmwjse_qjse` string COMMENT '期末未缴税额（多缴为负数）_欠缴税额（≥0）', 
  `sbrq` string COMMENT '申报日期', 
  `send_type` string COMMENT '贷前贷后标识', 
  `sjdkse` string COMMENT '实际抵扣税额', 
  `skssqq` string COMMENT '税款属期起', 
  `skssqz` string COMMENT '税款属期止', 
  `sqldse` string COMMENT '上期留抵税额', 
  `ssckkjzyjkstse` string COMMENT '实收出口开具专用缴款书退税额', 
  `status_flag` string COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息', 
  `sysl_nsjcybjse` string COMMENT '按适用税率计算的纳税检查应补缴税额', 
  `xxse` string COMMENT '销项税额（专票）', 
  `ydksehj` string COMMENT '应抵扣税额合计', 
  `ynse` string COMMENT '应纳税额', 
  `ynsehj` string COMMENT '应纳税额合计', 
  `ynsejze` string COMMENT '应纳税额减征额', 
  `yshwxse` string COMMENT '应税货物销售额', 
  `yslwxse` string COMMENT '应税劳务销售额')
COMMENT 'null'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/sw_sbzzs_ybr_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1716209771')
;
DROP TABLE IF EXISTS adm_sys.sw_tzfxx_record;
CREATE TABLE IF NOT EXISTS `adm_sys.sw_tzfxx_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `create_time` string COMMENT '数据源查询时间', 
  `data_id` string COMMENT '数据源查询流水号', 
  `data_source` string COMMENT '数据源', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `fpbl` string COMMENT '分配比例', 
  `gjdz` string COMMENT '国籍地址', 
  `gjmc` string COMMENT '国籍名称', 
  `nsrsbh` string COMMENT '纳税人识别号', 
  `send_type` string COMMENT '贷前贷后标识', 
  `status_flag` string COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息', 
  `tzbl` string COMMENT '投资比例', 
  `tzfhhhrmc` string COMMENT '投资方（合伙人）名称', 
  `tzfhhhrzjhm` string COMMENT '投资方（合伙人）证件号码', 
  `tzfjjxz_dm` string COMMENT '投资方经济性质代码', 
  `tzfjjxz_mc` string COMMENT '投资方经济性质名称', 
  `tzfzjzl_dm` string COMMENT '投资方（合伙人）证件种类代码', 
  `tzfzjzlmc` string COMMENT '投资方（合伙人）证件种类名称', 
  `tzje` string COMMENT '投资金额', 
  `zcdz` string COMMENT '注册地址')
COMMENT 'null'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/sw_tzfxx_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1716210371')
;
DROP TABLE IF EXISTS adm_sys.sw_wfwz_record;
CREATE TABLE IF NOT EXISTS `adm_sys.sw_wfwz_record`(
  `load_time` string COMMENT '数据加载时间', 
  `ajjczt_dm` string COMMENT '案件状态代码', 
  `ajlx_dm` string COMMENT '案件类型代码', 
  `ajlxmc` string COMMENT '案件类型名称', 
  `ajly` string COMMENT '案件来源', 
  `ajmc` string COMMENT '案件名称', 
  `ajztmc` string COMMENT '案件状态名称', 
  `apply_id` string COMMENT '申请单ID', 
  `cfjdnr` string COMMENT '处理办法', 
  `clcfjdrq` string COMMENT '处理处罚时间', 
  `clwbbz` string COMMENT '处理完毕标志', 
  `create_time` string COMMENT '数据源查询时间', 
  `data_id` string COMMENT '数据源查询流水号', 
  `data_source` string COMMENT '数据源', 
  `djrq` string COMMENT '登记日期', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `jcajbz` string COMMENT '稽查案件标志', 
  `larq` string COMMENT '立案日期', 
  `njqk` string COMMENT '年检情况', 
  `nsrsbh` string COMMENT '纳税人识别号', 
  `send_type` string COMMENT '贷前贷后标识', 
  `sfsbfwf` string COMMENT '是否社保费违法', 
  `ssqjq` string COMMENT '所属期起', 
  `ssqjz` string COMMENT '所属期止', 
  `ssqk` string COMMENT '诉讼情况', 
  `sswfxwcldm` string COMMENT '税收违法行为处理代码', 
  `sswfxwclmc` string COMMENT '税收违法行为处理名称', 
  `ssxzcfyj` string COMMENT '税务行政处罚依据', 
  `status_flag` string COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息', 
  `wfss` string COMMENT '违法违章事实', 
  `wfwzlxdm` string COMMENT '违法违章类型代码', 
  `wfwzlxmc` string COMMENT '违法违章类型名称', 
  `wfwzztdm` string COMMENT '违法违章状态代码', 
  `wfwzztmc` string COMMENT '违法违章状态名称', 
  `wfxwmc` string COMMENT '违法行为名称', 
  `wsnh` string COMMENT '文书年号', 
  `wszg` string COMMENT '文书字轨', 
  `xgzt` string COMMENT '限改状态', 
  `yjfkje` string COMMENT '应缴罚款金额', 
  `zdajbz` string COMMENT '重大案件标志', 
  `zydjqk` string COMMENT '质押冻结情况', 
  `zywfwzsddm` string COMMENT '违法违章手段代码', 
  `zywfwzsdmc` string COMMENT '违法违章手段名称', 
  `zywfwzss` string COMMENT '违法违章事实')
COMMENT 'null'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/sw_wfwz_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1716210666')
;
DROP TABLE IF EXISTS adm_sys.sw_zcfz_record;
CREATE TABLE IF NOT EXISTS `adm_sys.sw_zcfz_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `bsrq` string COMMENT '申报日期', 
  `create_time` string COMMENT '数据源查询时间', 
  `data_id` string COMMENT '数据源查询流水号', 
  `data_source` string COMMENT '数据源', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `ncye` string COMMENT '年初余额', 
  `nsrsbh` string COMMENT '纳税人识别号', 
  `qmye` string COMMENT '期末余额', 
  `send_type` string COMMENT '贷前贷后标识', 
  `skssqq` string COMMENT '所属时间起', 
  `skssqz` string COMMENT '所属时间止', 
  `status_flag` string COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息', 
  `xm` string COMMENT '项目')
COMMENT 'null'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/sw_zcfz_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1716211267')
;
DROP TABLE IF EXISTS adm_sys.sw_zsxx_record;
CREATE TABLE IF NOT EXISTS `adm_sys.sw_zsxx_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `create_time` string COMMENT '数据源查询时间', 
  `data_id` string COMMENT '数据源查询流水号', 
  `data_source` string COMMENT '数据源', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `jkfsrq` string COMMENT '缴款发生日期/原缴款期限/入库日期', 
  `jkqx` string COMMENT '缴款期限/缴款截至日期', 
  `nsrsbh` string COMMENT '纳税人识别号', 
  `se` string COMMENT '税额/实缴金额/应补退税额/入库金额', 
  `send_type` string COMMENT '贷前贷后标识', 
  `skzl_dm` string COMMENT '税款种类代码', 
  `skzl_mc` string COMMENT '税款种类名称', 
  `skzt_dm` string COMMENT '税款状态代码', 
  `skzt_mc` string COMMENT '税款状态名称', 
  `sl` string COMMENT '税率', 
  `sssq_q` string COMMENT '所属时间起', 
  `sssq_z` string COMMENT '所属时间止', 
  `status_flag` string COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息', 
  `xssr` string COMMENT '销售收入/计税金额/计税依据', 
  `zsxm_dm` string COMMENT '征收项目代码', 
  `zsxm_mc` string COMMENT '征收项目名称')
COMMENT 'null'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/sw_zsxx_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1716212456')
;
DROP TABLE IF EXISTS adm_sys.szr_bad_people_record;
CREATE TABLE IF NOT EXISTS `adm_sys.szr_bad_people_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `case_time` string COMMENT '事件时间段', 
  `casecount` int COMMENT '违法行为事件数量', 
  `code` string COMMENT '代码', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `sd_checkresult` string COMMENT '是否命中涉毒', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `wfxw_checkresult` string COMMENT '数据', 
  `xd_checkresult` string COMMENT '是否命中吸毒', 
  `zt_checkresult` string COMMENT '是否命中在逃')
COMMENT '神州融个人不良信息查询'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/szr_bad_people_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049371', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049371')
;
DROP TABLE IF EXISTS adm_sys.tc_perform_score_record;
CREATE TABLE IF NOT EXISTS `adm_sys.tc_perform_score_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `data` string COMMENT '接口返回数据', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `message` string COMMENT '接口返回描述', 
  `score` string COMMENT '分值，范围 0-100，分值越低越好，-1 为特征不⾜', 
  `seq_num` string COMMENT '接口调用流水号', 
  `status` int COMMENT '接口返回码', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '天创履约分'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/tc_perform_score_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049372', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049372')
;
DROP TABLE IF EXISTS adm_sys.td_loan_assistance_score_record;
CREATE TABLE IF NOT EXISTS `adm_sys.td_loan_assistance_score_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `resp_body` string COMMENT '此结果包含相关数据', 
  `resp_head` string COMMENT '第三方响应头文件', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '同盾助贷定制分'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/td_loan_assistance_score_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049372', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049372')
;
DROP TABLE IF EXISTS adm_sys.tx_anti_fraud_vip_record;
CREATE TABLE IF NOT EXISTS `adm_sys.tx_anti_fraud_vip_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `code` string COMMENT '公共错误码', 
  `code_desc` string COMMENT '业务侧错误码', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `found` string COMMENT '该条记录能否查到', 
  `id_found` string COMMENT '该条记录中的身份证能否查到', 
  `message` string COMMENT '模块错误信息描述', 
  `risk_code` string COMMENT '风险码', 
  `risk_score` int COMMENT '分数。0~100\ 值越高 欺诈可能性越大', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '腾讯天御反欺诈定制模型分信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/tx_anti_fraud_vip_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826079')
;
DROP TABLE IF EXISTS adm_sys.tx_query_anti_fraud_record;
CREATE TABLE IF NOT EXISTS `adm_sys.tx_query_anti_fraud_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `code` string COMMENT '公共错误码', 
  `code_desc` string COMMENT '响应代码', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `found` string COMMENT '表示该条记录能否查到： 1为能查到； -1为查不到', 
  `id_found` string COMMENT '表示该条身份证记录能否查到： 1 为能查到； -1 为查不到', 
  `message` string COMMENT '响应信息', 
  `risk_code` string COMMENT '风险码', 
  `risk_code_value` string COMMENT '风险码详情', 
  `risk_score` int COMMENT '欺诈分', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '腾讯天御反欺诈3.0'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/tx_query_anti_fraud_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049372', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049372')
;
DROP TABLE IF EXISTS adm_sys.tx_score_fraud_eva_other_model_scores_record;
CREATE TABLE IF NOT EXISTS `adm_sys.tx_score_fraud_eva_other_model_scores_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `code` string COMMENT '公共错误码', 
  `code_desc` string COMMENT '响应代码', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `extension_out` string COMMENT '拓展字段，非必然出现', 
  `flag` string COMMENT '是否查得', 
  `fm_report_id` string COMMENT '行内报告id', 
  `found` string COMMENT '表示该条记录能否查到： 1为能查到； -1为查不到', 
  `id_found` string COMMENT '表示该条身份证记录能否查到： 1 为能查到； -1 为查不到', 
  `message` string COMMENT '响应信息', 
  `model_id` string COMMENT '模型版本号', 
  `model_score` string COMMENT '模型版本对应的评分结果', 
  `post_time` string COMMENT '请求时间', 
  `request_id` string COMMENT '请求报文头的rqst_id', 
  `risk_score` string COMMENT '当可查到时，返回 0~100区间，值越高欺诈可能性越大； 当查不到时（即 Found=-1），返回-1', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '腾讯欺诈风险评估模型分'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/tx_score_fraud_eva_other_model_scores_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049372', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049372')
;
DROP TABLE IF EXISTS adm_sys.tx_score_fraud_eva_risk_info_record;
CREATE TABLE IF NOT EXISTS `adm_sys.tx_score_fraud_eva_risk_info_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `code` string COMMENT '公共错误码', 
  `code_desc` string COMMENT '响应代码', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `extension_out` string COMMENT '拓展字段', 
  `flag` string COMMENT '是否查得', 
  `fm_report_id` string COMMENT '行内报告id', 
  `found` string COMMENT '表示该条记录能否查到： 1为能查到； -1为查不到', 
  `id_found` string COMMENT '表示该条身份证记录能否查到： 1 为能查到； -1 为查不到', 
  `message` string COMMENT '响应信息', 
  `post_time` string COMMENT '请求时间', 
  `request_id` string COMMENT '请求报文头的rqst_id', 
  `risk_code` string COMMENT '风险码', 
  `risk_code_value` string COMMENT '风险码详情', 
  `risk_score` string COMMENT '风险分', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '腾讯欺诈风险评估风险码'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/tx_score_fraud_eva_risk_info_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049372', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049372')
;
DROP TABLE IF EXISTS adm_sys.ty_mobile_online_status_record;
CREATE TABLE IF NOT EXISTS `adm_sys.ty_mobile_online_status_record`(
  `load_time` string COMMENT '数据加载时间', 
  `action_code` decimal(38,8) COMMENT '交易动作代码', 
  `activity_code` string COMMENT '交易代码', 
  `apply_id` string COMMENT '申请单ID', 
  `authorization_code` string COMMENT '授权号', 
  `carrier_type` string COMMENT '运营商类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `mac` string COMMENT '签名验证', 
  `rcv_date` string COMMENT '接收方交易日期', 
  `rcv_date_time` string COMMENT '接收方时间戳', 
  `rcv_sys` string COMMENT '接收方系统', 
  `rcv_trans_id` string COMMENT '接收方交易流水号', 
  `req_channel` string COMMENT '发起方渠道', 
  `req_date` string COMMENT '发起方交易日期', 
  `req_date_time` string COMMENT '发起方时间戳', 
  `req_sys` string COMMENT '发起方系统', 
  `req_trans_id` string COMMENT '发起方交易流水号', 
  `result` string COMMENT '手机号码在网状态', 
  `rsp_code` string COMMENT '应答错误代码', 
  `rsp_desc` string COMMENT '应答错误描述', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `test_flag` decimal(38,8) COMMENT '测试标记', 
  `version` string COMMENT '报文版本号')
COMMENT '天翼征信全网运营商手机在网状态识别'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/ty_mobile_online_status_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049373', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049373')
;
DROP TABLE IF EXISTS adm_sys.volcengine_net_integrate_action_record;
CREATE TABLE IF NOT EXISTS `adm_sys.volcengine_net_integrate_action_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `comprs` string COMMENT '响应报文体是否压缩：1压缩 0不压缩', 
  `create_date` string COMMENT '缓存时间(只有查询缓存时才有)', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `flag` string COMMENT '取值范围：0和1', 
  `fm_report_id` string COMMENT '行内报告id', 
  `message` string COMMENT '第三方返回结果状态码描述', 
  `resp_cd` string COMMENT '第三方返回结果状态码', 
  `resp_msg` string COMMENT '第三方返回结果状态码描述', 
  `result_code` int COMMENT '第三方返回结果状态码', 
  `rqst_id` string COMMENT '请求报文头的rqst_id', 
  `score` string COMMENT '互联网评分', 
  `status_flag` int COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息')
COMMENT '火山引擎互联网综合行为评分信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/volcengine_net_integrate_action_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826084')
;
DROP TABLE IF EXISTS adm_sys.weifeng_basic_customer_information_record;
CREATE TABLE IF NOT EXISTS `adm_sys.weifeng_basic_customer_information_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `fp2ytd_qty_of_clnt` decimal(38,8) COMMENT '近2年下游客户数', 
  `fp_curyr_avg_mths_of_fpwamt` decimal(38,8) COMMENT '当年下游客户平均开票交易月份数', 
  `fp_curyr_customer_concentration` decimal(38,8) COMMENT '客户集中度', 
  `fp_curyr_customer_stability` decimal(38,8) COMMENT '客户稳定指数', 
  `fp_curyr_top3clnt_totamt` decimal(38,8) COMMENT '当年top3客户开票总金额', 
  `fp_first12mths_supplier` decimal(38,8) COMMENT '近12个月进项发票所载开票企业数', 
  `fp_pprevyr_qty_of_clnt` decimal(38,8) COMMENT '前年下游总客户数', 
  `fp_prev12mths_qty_of_clnt` decimal(38,8) COMMENT '近12个月下游客户总数（发票）', 
  `fp_prev12mths_top10clnt_amt_avg` decimal(38,8) COMMENT '近12个月top10客户开票金额平均值', 
  `fp_prev12mths_top10clnt_tot_amt_rate` decimal(38,8) COMMENT '年度前十下游经销商总计金额占比(%)', 
  `fp_prev12mths_top1clnt_nm` string COMMENT '近12个月top1销售客户名称（发票）', 
  `fp_prev12mths_top1clnt_totamt` decimal(38,8) COMMENT '近12个月top1客户开票总金额', 
  `fp_prev12mths_top20clnt_amt_avg` decimal(38,8) COMMENT '近12个月top20客户开票金额平均值', 
  `fp_prev12mths_top20clnt_amt_list` string COMMENT '近12个月top20客户开票金额', 
  `fp_prev12mths_top4clnt_tot_amt` decimal(38,8) COMMENT '近12个月top4客户开票总金额', 
  `fp_prev12mths_top4clnt_tot_amt_rate` decimal(38,8) COMMENT '近12个月top4客户开票总金额占比(%)', 
  `fp_prev12mths_top8clnt_tot_amt` decimal(38,8) COMMENT '近12个月top8客户开票总金额', 
  `fp_prev12mths_top8clnt_tot_amt_rate` decimal(38,8) COMMENT '近12个月top8客户开票总金额占比(%)', 
  `fp_prevyr_qty_of_clnt` decimal(38,8) COMMENT '去年下游总客户数', 
  `fp_prevyr_top1clnt_totamt` decimal(38,8) COMMENT '去年top1销售客户开票销售金额（发票）', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '微风企票据分析BASIC客户信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/weifeng_basic_customer_information_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049376', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049376')
;
DROP TABLE IF EXISTS adm_sys.weifeng_basic_input_invoice_statistics_record;
CREATE TABLE IF NOT EXISTS `adm_sys.weifeng_basic_input_invoice_statistics_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `btybl_un_sup_val_inv_amt_exc_tax_year_stan_dev` decimal(38,8) COMMENT '前年年初至今供应商有效开票不含税金额年标准差', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `ely_un_sta_sup_qty` decimal(38,8) COMMENT '去年年初至今稳定供应商数量', 
  `ely_un_sta_sup_yoc_mean_valu` decimal(38,8) COMMENT '去年年初至今稳定供应商合作年限平均值', 
  `ely_un_sup_val_inv_amt_exc_tax_lt1tty_months` decimal(38,8) COMMENT '去年年初至今供应商有效开票不含税金额小于1万的月数', 
  `ely_un_sup_val_inv_amt_exc_tax_lt1tty_months_totmonths_rat` decimal(38,8) COMMENT '去年年初至今供应商有效开票不含税金额小于1万的月数对全部月数的比值 (%)', 
  `ely_un_sup_val_inv_amt_exc_tax_top1pro_amt` decimal(38,8) COMMENT '去年年初至今供应商有效开票不含税金额第1商品金额', 
  `ely_un_sup_val_inv_amt_exc_tax_top1pro_code` string COMMENT '去年年初至今供应商有效开票不含税金额第1商品编码', 
  `ely_un_sup_val_inv_amt_exc_tax_top1pro_name` string COMMENT '去年年初至今供应商有效开票不含税金额第1商品名称', 
  `ely_un_sup_val_inv_folio_lt2months` decimal(38,8) COMMENT '去年年初至今供应商有效开票张数小于2的月数', 
  `ely_un_sup_val_inv_folio_lt2months_totmonths_rat` decimal(38,8) COMMENT '去年年初至今供应商有效开票张数小于2的月数对全部月数的比值 (%)', 
  `ely_un_val_sup_qty` decimal(38,8) COMMENT '去年年初至今有效供应商数量', 
  `eysie_sta_sup_qty_cha_tre` string COMMENT '历史年度稳定供应商数量变动趋势', 
  `eysie_val_sup_qty_cha_tre` string COMMENT '历史年度有效供应商数量变动趋势', 
  `fet_un_sup_inv_amt_exc_tax_void_rate` decimal(38,8) COMMENT '取数至今供应商开票不含税金额作废率', 
  `fet_un_sup_inv_folio_void_rate` decimal(38,8) COMMENT '取数至今供应商开票张数作废率(%)', 
  `fet_un_sup_not_inv_months` decimal(38,8) COMMENT '取数至今供应商未开票月数', 
  `fet_un_sup_not_inv_months_totmonths_rat` decimal(38,8) COMMENT '取数至今供应商未开票月数对总月数的比值(%)', 
  `fet_un_sup_val_inv_amt_exc_tax` decimal(38,8) COMMENT '取数至今供应商有效开票不含税金额', 
  `fet_un_sup_val_inv_amt_exc_tax_lt1tty_months` decimal(38,8) COMMENT '取数至今供应商有效开票不含税金额小于1万的月数', 
  `fet_un_sup_val_inv_amt_exc_tax_lt1tty_months_totmonths_rat` decimal(38,8) COMMENT '取数至今供应商有效开票不含税金额小于1万的月数对全部月数的比值(%)', 
  `fet_un_sup_val_inv_amt_exc_tax_mt2tty_months` decimal(38,8) COMMENT '取数至今供应商有效开票不含税金额大于2万的月数', 
  `fet_un_sup_val_inv_amt_exc_tax_mtoe500tty_ear_year` decimal(38,8) COMMENT '取数至今供应商有效开票不含税金额大于等于500万的最早年份', 
  `fet_un_sup_val_inv_amt_exc_tax_ymv` decimal(38,8) COMMENT '取数至今供应商有效开票不含税金额年平均值', 
  `fet_un_sup_val_inv_ear_date_rec_date_months` decimal(38,8) COMMENT '取数至今供应商有效开票最早日期至最近日期的月数', 
  `fet_un_sup_val_inv_ear_date_rec_date_months_ysie_rat` decimal(38,8) COMMENT '取数至今供应商有效开票最早日期至最近日期的月数对公司成立时长的比值', 
  `fet_un_sup_val_inv_ear_date_un_days` decimal(38,8) COMMENT '取数至今供应商有效开票最近日期至今天数', 
  `fet_un_sup_val_inv_folio` decimal(38,8) COMMENT '取数至今供应商有效开票张数', 
  `fet_un_sup_val_inv_rec_date_un_days` decimal(38,8) COMMENT '取数至今供应商有效开票最早日期至今天数', 
  `fet_un_sup_void_inv_amt_exc_tax` decimal(38,8) COMMENT '取数至今供应商作废开票不含税金额', 
  `fet_un_sup_void_inv_folio` decimal(38,8) COMMENT '取数至今供应商作废开票张数', 
  `fm_report_id` string COMMENT '行内报告id', 
  `las12m_msta_sup_qty_mom_incr_months` decimal(38,8) COMMENT '近12个月月稳定供应商数量环比增加的月份数', 
  `las12m_purchase_rate` decimal(38,8) COMMENT '近12个月采购年限比', 
  `las12m_sta_sup_qty` decimal(38,8) COMMENT '近12个月稳定供应商数量', 
  `las12m_sta_sup_qty_totsup_rat` decimal(38,8) COMMENT '近12个月稳定供应商数量对全部供应商的比值 (%)', 
  `las12m_sta_sup_val_inv_amt_exc_tax` decimal(38,8) COMMENT '近12个月稳定供应商有效开票不含税金额', 
  `las12m_sta_sup_val_inv_amt_exc_tax_mmv` decimal(38,8) COMMENT '近12个月稳定供应商有效开票不含税金额月均值', 
  `las12m_sta_sup_val_inv_amt_exc_tax_totsup_rat` decimal(38,8) COMMENT '近12个月稳定供应商有效开票不含税金额对全部供应商的比值(%)', 
  `las12m_sup_inv_amt_exc_tax_red_rate` decimal(38,8) COMMENT '近12个月供应商开票不含税金额红冲率(%)', 
  `las12m_sup_inv_amt_exc_tax_void_rate` decimal(38,8) COMMENT '近12个月供应商开票不含税金额作废率(%)', 
  `las12m_sup_inv_folio_red_rate` decimal(38,8) COMMENT '近12个月供应商开票张数红冲率(%)', 
  `las12m_sup_inv_folio_void_rate` decimal(38,8) COMMENT '近12个月供应商开票张数作废率(%)', 
  `las12m_sup_not_inv_months` decimal(38,8) COMMENT '近12个月供应商未开票月数', 
  `las12m_sup_val_inv_amt_exc_tax_cha_tre` string COMMENT '近12个月供应商有效开票不含税金额变动趋势', 
  `las12m_sup_val_inv_amt_exc_tax_lt20perc_mmy_months` decimal(38,8) COMMENT '近12个月供应商有效开票不含税金额小于月平均值20%的月数', 
  `las12m_sup_val_inv_amt_exc_tax_mmv` decimal(38,8) COMMENT '近12个月供应商有效开票不含税金额月平均值', 
  `las12m_sup_val_inv_amt_exc_tax_mon_stan_dev` decimal(38,8) COMMENT '近12个月供应商有效开票不含税金额月标准差', 
  `las12m_sup_val_inv_amt_exc_tax_mt100tty_un_months` decimal(38,8) COMMENT '近12个月供应商有效开票不含税金额大于100万时至今月数', 
  `las12m_sup_val_inv_amt_exc_tax_mt300tty_un_months` decimal(38,8) COMMENT '近12个月供应商有效开票不含税金额大于300万时至今月数', 
  `las12m_sup_val_inv_amt_incl_tax_momly_rate_lt0cont_lon_months` decimal(38,8) COMMENT '近12个月供应商有效开票含税金额月环比下降的连续最长月数', 
  `las12m_sup_val_inv_amt_incl_tax_momly_rate_mt0months` decimal(38,8) COMMENT '近12个月供应商有效开票含税金额月环比增长的月数', 
  `las12m_sup_val_inv_folio` decimal(38,8) COMMENT '近12个月供应商有效开票张数', 
  `las12m_sup_val_inv_folio_mmv` decimal(38,8) COMMENT '近12个月供应商有效开票张数月平均值', 
  `las12m_sup_void_inv_amt_exc_tax` decimal(38,8) COMMENT '近12个月供应商作废开票不含税金额', 
  `las12m_sup_void_inv_folio` decimal(38,8) COMMENT '近12个月供应商作废发票张数合计', 
  `las12m_val_inv_amt_exc_tax_top10sup_amt_mean_valu` decimal(38,8) COMMENT '近12个月有效开票不含税金额前10供应商金额平均值', 
  `las12m_val_inv_amt_exc_tax_top10sup_amt_stan_dev` decimal(38,8) COMMENT '近12个月有效开票不含税金额前10供应商金额标准差', 
  `las12m_val_inv_amt_exc_tax_top10sup_tax_id_list` string COMMENT '近12个月有效开票不含税金额前10供应商税号列表', 
  `las12m_val_inv_amt_exc_tax_top1sup_amt` decimal(38,8) COMMENT '近12个月有效开票不含税金额第1供应商金额', 
  `las12m_val_inv_amt_exc_tax_top1sup_amt_lastytop1sup_rat` decimal(38,8) COMMENT '近12个月有效开票不含税金额第1供应商金额对去年第1供应商的比值(%)', 
  `las12m_val_inv_amt_exc_tax_top1sup_amt_totsup_rat` decimal(38,8) COMMENT '近12个月有效开票不含税金额第1供应商金额对全部供应商的比值 (%)', 
  `las12m_val_inv_amt_exc_tax_top1sup_name` string COMMENT '近12个月有效开票不含税金额第1供应商名称', 
  `las12m_val_inv_amt_exc_tax_top20sup_amt` decimal(38,8) COMMENT '近12个月有效开票不含税金额前20供应商金额', 
  `las12m_val_inv_amt_exc_tax_top20sup_amt_mean_valu` decimal(38,8) COMMENT '近12个月有效开票不含税金额前20供应商金额平均值', 
  `las12m_val_inv_amt_exc_tax_top20sup_amt_stan_dev` decimal(38,8) COMMENT '近12个月有效开票不含税金额前20供应商金额标准差', 
  `las12m_val_inv_amt_exc_tax_top4sup_amt` decimal(38,8) COMMENT '近12个月有效开票不含税金额前4供应商金额', 
  `las12m_val_inv_amt_exc_tax_top4sup_amt_totsup_rat` decimal(38,8) COMMENT '近12个月有效开票不含税金额前4供应商金额对全部供应商的比值 (%)', 
  `las12m_val_inv_amt_exc_tax_top8sup_amt` decimal(38,8) COMMENT '近12个月有效开票不含税金额前8供应商金额', 
  `las12m_val_inv_amt_exc_tax_top8sup_amt_totsup_rat` decimal(38,8) COMMENT '近12个月有效开票不含税金额前8供应商金额对全部供应商的比值 (%)', 
  `las12m_val_inv_amt_incl_tax_gro_prof_mom_rate` decimal(38,8) COMMENT '近12个月有效开票含税金额毛利环比变动率', 
  `las12m_val_inv_amt_incl_tax_top10cus_tur_times` decimal(38,8) COMMENT '近12个月有效开票含税金额前10客户周转次数', 
  `las12m_val_inv_amt_incl_tax_top10sup_tur_times` decimal(38,8) COMMENT '近12个月有效开票含税金额前10供应商周转次数', 
  `las12m_val_sup_qty` decimal(38,8) COMMENT '近12个月有效供应商数量', 
  `las24m_sup_val_inv_amt_exc_tax` decimal(38,8) COMMENT '近24个月供应商有效开票不含税金额', 
  `las24m_sup_val_inv_amt_exc_tax_cha_tre` string COMMENT '近24个月 供应商有效开票不含税金额变动趋势', 
  `las24m_sup_val_inv_amt_exc_tax_mmv` decimal(38,8) COMMENT '近24个月供应商有效开票不含税金额月平均值', 
  `las24m_sup_val_inv_amt_incl_tax1` decimal(38,8) COMMENT '近24个月供应商有效开票含税金额1', 
  `las24m_sup_val_inv_months` decimal(38,8) COMMENT '近24个月供应商有效开票月份数', 
  `las24m_val_inv_amt_incl_tax_gpm1` decimal(38,8) COMMENT '近24个月有效开票含税金额毛利率1', 
  `las24m_val_inv_amt_incl_tax_gro_prof1` decimal(38,8) COMMENT '近24个月有效开票含税金额毛利1', 
  `las24m_val_sup_qty_cha_tre` string COMMENT '近24个月有效供应商数量变动趋势', 
  `las2y_sup_val_inv_amt_exc_tax` decimal(38,8) COMMENT '前2年供应商有效开票不含税金额', 
  `las3m_sup_val_inv_amt_exc_tax_mmv_las12m_rat` decimal(38,8) COMMENT '近3个月供应商有效开票不含税金额月平均值对近12个月的比值(%)', 
  `las3m_sup_val_inv_folio` decimal(38,8) COMMENT '近3个月供应商有效开票张数', 
  `las3y_sup_val_inv_amt_exc_tax_comp_rate` decimal(38,8) COMMENT '前3年供应 商有效开票不含税金额复合变动率', 
  `las3y_sup_val_inv_amt_exc_tax_mt1years` decimal(38,8) COMMENT '前3年供应商有效开票不含税金额大于1的年数', 
  `las5y_sup_val_inv_amt_exc_tax_year_stan_dev` decimal(38,8) COMMENT '近5年供应商有效开票不含税金额年标准差', 
  `las6m_sup_val_inv_amt_exc_tax_mmv_las12m_rat` decimal(38,8) COMMENT '近6个月供应商有效开票不含税金额月平均值对近12个月的比值(%)', 
  `las6m_sup_val_inv_folio` decimal(38,8) COMMENT '近6个月供应商有效开票张数', 
  `lasmsup_val_inv_amt_exc_tax_las12m_rat` decimal(38,8) COMMENT '上个月供应商有效开票不含税金额对近12个月的比值', 
  `lasmsup_val_inv_amt_exc_tax_yoy_rate` decimal(38,8) COMMENT '上个月供应商有效开票不含税金额同比变动率 (%)', 
  `lastysta_sup_qty` decimal(38,8) COMMENT '去年稳定供应商数量', 
  `lastysup_val_inv_amt_exc_tax` decimal(38,8) COMMENT '去年供应商有效开票不含税金额', 
  `lastysup_val_inv_amt_exc_tax_yoy_rate` decimal(38,8) COMMENT '去年供应商有效开票不含税金额同比变动率(%)', 
  `lastyval_sup_qty` decimal(38,8) COMMENT '去年有效供应商数量', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `sup_val_inv_las12m_amt_exc_tax` decimal(38,8) COMMENT '近12个月供应商有效开票不含税金额', 
  `thisysup_conc` decimal(38,8) COMMENT '今年供应商集中度', 
  `thisysup_sta_index` decimal(38,8) COMMENT '今年供应商稳定指数', 
  `thisysup_val_inv_amt_exc_tax` decimal(38,8) COMMENT '今年供应商有效开票不含税金额', 
  `thisysup_val_inv_amt_exc_tax_lt1tty_months` decimal(38,8) COMMENT '今年供应商有效开票不含税金额小于1万的月数', 
  `thisysup_val_inv_amt_exc_tax_lt1tty_months_totmonths_rat` decimal(38,8) COMMENT '今年供应商有效开票不含税金额小于1万的月数对全部月数的比值 (%)', 
  `thisysup_val_inv_amt_exc_tax_mmv` decimal(38,8) COMMENT '今年供应商有效开票不含税金额月平均值', 
  `thisysup_val_inv_folio_lt2months` decimal(38,8) COMMENT '今年供应商有效开票张数小于2的月数', 
  `thisysup_val_inv_folio_lt2months_totmonths_rat` decimal(38,8) COMMENT '今年供应商有效开票张数小于2的月数对全部月数的比值 (%)', 
  `thisysup_val_inv_months` decimal(38,8) COMMENT '今年供应商有效开票月数', 
  `thisysup_val_inv_months_mean_valu` decimal(38,8) COMMENT '今年供应商有效开票月数平均值', 
  `thisyval_inv_amt_exc_tax_top3sup_amt` decimal(38,8) COMMENT '今年有效开票不含税金额前3供应商金额', 
  `tya_sta_sup_qty` decimal(38,8) COMMENT '大前年稳定供应商数量', 
  `tya_sup_val_inv_amt_exc_tax` decimal(38,8) COMMENT '大前年供应商有效开票不含税金额', 
  `tybl_sta_sup_qty` decimal(38,8) COMMENT '前年稳定供应商数量', 
  `tybl_sup_val_inv_amt_exc_tax` decimal(38,8) COMMENT '前年供应商有效开票不含税金额', 
  `tybl_val_sup_qty` decimal(38,8) COMMENT '前年有效供应商数量')
COMMENT '微风企票据分析BASIC进项发票统计'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/weifeng_basic_input_invoice_statistics_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049405', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049405')
;
DROP TABLE IF EXISTS adm_sys.weifeng_basic_sales_status;
CREATE TABLE IF NOT EXISTS `adm_sys.weifeng_basic_sales_status`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `fp2ytd_avgamt` decimal(38,8) COMMENT '近2年平均开票金额', 
  `fp2ytd_top1gds` string COMMENT '近2年销售排名第一的商品名称', 
  `fp3ytd_avg_amt_pa` decimal(38,8) COMMENT '近3年年度开票销售数据的均值', 
  `fp3ytd_list_of_mth_iniced_sales` string COMMENT '近三年月开票销售额列表', 
  `fp5ytd_avg_amt_pa` decimal(38,8) COMMENT '近5年年度开票销售数据的均值', 
  `fp_curmth_tot_amt` decimal(38,8) COMMENT '当月开票总金额', 
  `fp_curyr_mth_avg_amt` decimal(38,8) COMMENT '今年开票金额月平均值', 
  `fp_curyr_tot_amt` decimal(38,8) COMMENT '今年开票总金额', 
  `fp_hst_avgamt_pa` decimal(38,8) COMMENT '历史年度销售均值', 
  `fp_mths_of_fpamt_gt20k` decimal(38,8) COMMENT '开票金额大于2万的月份数', 
  `fp_pppprevyr_tot_amt` decimal(38,8) COMMENT '大大前年开票金额', 
  `fp_ppprevyr_tot_amt` decimal(38,8) COMMENT '大前年开票金额', 
  `fp_pprevyr_tot_amt` decimal(38,8) COMMENT '前年开票金额', 
  `fp_prev12mths_amt_setupyrs_rate` decimal(38,8) COMMENT '近12个月销售年限比（发票）', 
  `fp_prev12mths_avg_amt` decimal(38,8) COMMENT '近12个月开票总金额平均值', 
  `fp_prev12mths_tot_amt` decimal(38,8) COMMENT '近12个月开票总金额', 
  `fp_prev24mths_tot_amt` decimal(38,8) COMMENT '近24个月开票总金额', 
  `fp_prev2yrs_top1gds_amt` decimal(38,8) COMMENT '发票-企业主打商品销售金额', 
  `fp_prev3mths_avgamt_rate` decimal(38,8) COMMENT '近3个月开票金额均值比例', 
  `fp_prev3yrs_cacl_taxpayamt_pa` decimal(38,8) COMMENT '前3年年均纳税金额（发票）', 
  `fp_prev6mths_avg_amt` decimal(38,8) COMMENT '近6个月开票总金额平均值', 
  `fp_prev6mths_avgamt_rate` decimal(38,8) COMMENT '近6个月开票金额均值比例', 
  `fp_prev6mths_tot_amt` decimal(38,8) COMMENT '近6个月开票总金额', 
  `fp_prevyr_tot_amt` decimal(38,8) COMMENT '去年开票总金额', 
  `fp_tot_amt` decimal(38,8) COMMENT '开票总金额', 
  `fp_yr_of_fpamt_eq10m` decimal(38,8) COMMENT '达到1000万销售金额的年份（发票）', 
  `fp_yr_of_fpamt_eq50m` decimal(38,8) COMMENT '达到5000万销售金额的年份（发票）', 
  `fp_yr_of_fpamt_eq5m` decimal(38,8) COMMENT '达到500万销售金额的年份（发票）', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '微风企票据分析BASIC销售情况'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/weifeng_basic_sales_status'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049410', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049410')
;
DROP TABLE IF EXISTS adm_sys.weifeng_basic_top20_las12m_cusname_taxid_businc_ratval_record;
CREATE TABLE IF NOT EXISTS `adm_sys.weifeng_basic_top20_las12m_cusname_taxid_businc_ratval_record`(
  `load_time` string COMMENT '数据加载时间', 
  `amt` decimal(38,8) COMMENT '客户的交易金额', 
  `apply_id` string COMMENT '申请单ID', 
  `asof` string COMMENT '统计生效日期', 
  `code` string COMMENT '接口响应码', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `fp3ytd_top20clnt_overlapqty` decimal(38,8) COMMENT '近3年top20 销售客户名称的相同数量', 
  `fp3ytd_top20clnt_overlaprt` decimal(38,8) COMMENT '近3年top20 销售客户名称的相同率（发票）', 
  `fp_prev12mths_top20clnt_amt_avg` decimal(38,8) COMMENT '近12个月top20客户开票金额平均值', 
  `fp_prev12mths_top20clnt_amt_stdev` decimal(38,8) COMMENT '近12个月top20客户开票金额标准差', 
  `fp_prev12mths_top20clnt_tot_amt_rate` decimal(38,8) COMMENT '年度top20 下游经销商总计金额占比', 
  `fp_prev12mths_tot_amt_tax` string COMMENT '近12个月开票总金额（含税）', 
  `fp_prev24mths_top20clnt_amt_stdev` decimal(38,8) COMMENT '近24个月top20客户开票金额标准差', 
  `fp_prev6mths_top20clnt_amt_stdev` decimal(38,8) COMMENT '近6个月top20客户开票金额标准差', 
  `id` decimal(38,8) COMMENT 'id', 
  `message` string COMMENT '返回码说明', 
  `name` string COMMENT '客户的名称', 
  `num` decimal(38,8) COMMENT '数量', 
  `rate` decimal(38,8) COMMENT '客户的交易占比', 
  `source_taxpayer_id` string COMMENT '企业税号', 
  `status_flag` string COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息', 
  `tax_no` string COMMENT '授权批次号', 
  `taxpayer_id` string COMMENT '客户的税号')
COMMENT '微风企票据分析BASIC近12个月 top20客 户的名 称、税 号、交易 金额、交 易占比列 表(%)'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/weifeng_basic_top20_las12m_cusname_taxid_businc_ratval_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049422', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049422')
;
DROP TABLE IF EXISTS adm_sys.weifeng_basic_top20_las24m_cusname_taxid_businc_ratval_record;
CREATE TABLE IF NOT EXISTS `adm_sys.weifeng_basic_top20_las24m_cusname_taxid_businc_ratval_record`(
  `load_time` string COMMENT '数据加载时间', 
  `amt` decimal(38,8) COMMENT '客户的交易金额', 
  `apply_id` string COMMENT '申请单ID', 
  `asof` string COMMENT '统计生效日期', 
  `code` string COMMENT '接口响应码', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `fp3ytd_top20clnt_overlapqty` decimal(38,8) COMMENT '近3年top20 销售客户名称的相同数量', 
  `fp3ytd_top20clnt_overlaprt` decimal(38,8) COMMENT '近3年top20 销售客户名称的相同率（发票）', 
  `fp_prev12mths_top20clnt_amt_avg` decimal(38,8) COMMENT '近12个月top20客户开票金额平均值', 
  `fp_prev12mths_top20clnt_amt_stdev` decimal(38,8) COMMENT '近12个月top20客户开票金额标准差', 
  `fp_prev12mths_top20clnt_tot_amt_rate` decimal(38,8) COMMENT '年度top20 下游经销商总计金额占比', 
  `fp_prev12mths_tot_amt_tax` string COMMENT '近12个月开票总金额（含税）', 
  `fp_prev24mths_top20clnt_amt_stdev` decimal(38,8) COMMENT '近24个月top20客户开票金额标准差', 
  `fp_prev6mths_top20clnt_amt_stdev` decimal(38,8) COMMENT '近6个月top20客户开票金额标准差', 
  `id` decimal(38,8) COMMENT 'id', 
  `message` string COMMENT '返回码说明', 
  `name` string COMMENT '客户的名称', 
  `num` decimal(38,8) COMMENT '数量', 
  `rate` decimal(38,8) COMMENT '客户的交易占比', 
  `source_taxpayer_id` string COMMENT '企业税号', 
  `status_flag` string COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息', 
  `tax_no` string COMMENT '授权批次号', 
  `taxpayer_id` string COMMENT '客户的税号')
COMMENT '微风企票据分析BASIC近24个月 top20客 户的名 称、税 号、交易 金额、交 易占比列 表(%)'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/weifeng_basic_top20_las24m_cusname_taxid_businc_ratval_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049424', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049424')
;
DROP TABLE IF EXISTS adm_sys.weifeng_basic_top20_las6m_cusname_taxid_businc_ratval_record;
CREATE TABLE IF NOT EXISTS `adm_sys.weifeng_basic_top20_las6m_cusname_taxid_businc_ratval_record`(
  `load_time` string COMMENT '数据加载时间', 
  `amt` decimal(38,8) COMMENT '客户的交易金额', 
  `apply_id` string COMMENT '申请单ID', 
  `asof` string COMMENT '统计生效日期', 
  `code` string COMMENT '接口响应码', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `fp3ytd_top20clnt_overlapqty` decimal(38,8) COMMENT '近3年top20 销售客户名称的相同数量', 
  `fp3ytd_top20clnt_overlaprt` decimal(38,8) COMMENT '近3年top20 销售客户名称的相同率（发票）', 
  `fp_prev12mths_top20clnt_amt_avg` decimal(38,8) COMMENT '近12个月top20客户开票金额平均值', 
  `fp_prev12mths_top20clnt_amt_stdev` decimal(38,8) COMMENT '近12个月top20客户开票金额标准差', 
  `fp_prev12mths_top20clnt_tot_amt_rate` decimal(38,8) COMMENT '年度top20 下游经销商总计金额占比', 
  `fp_prev12mths_tot_amt_tax` string COMMENT '近12个月开票总金额（含税）', 
  `fp_prev24mths_top20clnt_amt_stdev` decimal(38,8) COMMENT '近24个月top20客户开票金额标准差', 
  `fp_prev6mths_top20clnt_amt_stdev` decimal(38,8) COMMENT '近6个月top20客户开票金额标准差', 
  `id` decimal(38,8) COMMENT 'id', 
  `message` string COMMENT '返回码说明', 
  `name` string COMMENT '客户的名称', 
  `num` decimal(38,8) COMMENT '数量', 
  `rate` decimal(38,8) COMMENT '客户的交易占比', 
  `source_taxpayer_id` string COMMENT '企业税号', 
  `status_flag` string COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息', 
  `tax_no` string COMMENT '授权批次号', 
  `taxpayer_id` string COMMENT '客户的税号')
COMMENT '微风企票据分析BASIC近6个月 top20客 户的名 称、税 号、交易 金额、交 易占比列 表(%)'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/weifeng_basic_top20_las6m_cusname_taxid_businc_ratval_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049426', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049426')
;
DROP TABLE IF EXISTS adm_sys.weifeng_basic_top20_las_12m_supname_taxid_businc_ratval_record;
CREATE TABLE IF NOT EXISTS `adm_sys.weifeng_basic_top20_las_12m_supname_taxid_businc_ratval_record`(
  `load_time` string COMMENT '数据加载时间', 
  `amt` decimal(38,8) COMMENT '客户的交易金额', 
  `apply_id` string COMMENT '申请单ID', 
  `asof` string COMMENT '统计生效日期', 
  `code` string COMMENT '接口响应码', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `fp3ytd_top20clnt_overlapqty` decimal(38,8) COMMENT '近3年top20 销售客户名称的相同数量', 
  `fp3ytd_top20clnt_overlaprt` decimal(38,8) COMMENT '近3年top20 销售客户名称的相同率（发票）', 
  `fp_prev12mths_top20clnt_amt_avg` decimal(38,8) COMMENT '近12个月top20客户开票金额平均值', 
  `fp_prev12mths_top20clnt_amt_stdev` decimal(38,8) COMMENT '近12个月top20客户开票金额标准差', 
  `fp_prev12mths_top20clnt_tot_amt_rate` decimal(38,8) COMMENT '年度top20 下游经销商总计金额占比', 
  `fp_prev12mths_tot_amt_tax` string COMMENT '近12个月开票总金额（含税）', 
  `fp_prev24mths_top20clnt_amt_stdev` decimal(38,8) COMMENT '近24个月top20客户开票金额标准差', 
  `fp_prev6mths_top20clnt_amt_stdev` decimal(38,8) COMMENT '近6个月top20客户开票金额标准差', 
  `id` decimal(38,8) COMMENT 'id', 
  `message` string COMMENT '返回码说明', 
  `name` string COMMENT '客户的名称', 
  `num` decimal(38,8) COMMENT '数量', 
  `rate` decimal(38,8) COMMENT '客户的交易占比', 
  `source_taxpayer_id` string COMMENT '企业税号', 
  `status_flag` string COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息', 
  `tax_no` string COMMENT '授权批次号', 
  `taxpayer_id` string COMMENT '客户的税号')
COMMENT '微风企票据分析BASIC近12个月 top20供 应商的名 称、税 号、交易 金额、交 易占比、 有效开票 月数列表'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/weifeng_basic_top20_las_12m_supname_taxid_businc_ratval_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049412', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049412')
;
DROP TABLE IF EXISTS adm_sys.weifeng_basic_top20_las_24m_supname_taxid_businc_ratval_record;
CREATE TABLE IF NOT EXISTS `adm_sys.weifeng_basic_top20_las_24m_supname_taxid_businc_ratval_record`(
  `load_time` string COMMENT '数据加载时间', 
  `amt` decimal(38,8) COMMENT '客户的交易金额', 
  `apply_id` string COMMENT '申请单ID', 
  `asof` string COMMENT '统计生效日期', 
  `code` string COMMENT '接口响应码', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `fp3ytd_top20clnt_overlapqty` decimal(38,8) COMMENT '近3年top20 销售客户名称的相同数量', 
  `fp3ytd_top20clnt_overlaprt` decimal(38,8) COMMENT '近3年top20 销售客户名称的相同率（发票）', 
  `fp_prev12mths_top20clnt_amt_avg` decimal(38,8) COMMENT '近12个月top20客户开票金额平均值', 
  `fp_prev12mths_top20clnt_amt_stdev` decimal(38,8) COMMENT '近12个月top20客户开票金额标准差', 
  `fp_prev12mths_top20clnt_tot_amt_rate` decimal(38,8) COMMENT '年度top20 下游经销商总计金额占比', 
  `fp_prev12mths_tot_amt_tax` string COMMENT '近12个月开票总金额（含税）', 
  `fp_prev24mths_top20clnt_amt_stdev` decimal(38,8) COMMENT '近24个月top20客户开票金额标准差', 
  `fp_prev6mths_top20clnt_amt_stdev` decimal(38,8) COMMENT '近6个月top20客户开票金额标准差', 
  `id` decimal(38,8) COMMENT 'id', 
  `message` string COMMENT '返回码说明', 
  `name` string COMMENT '客户的名称', 
  `num` decimal(38,8) COMMENT '数量', 
  `rate` decimal(38,8) COMMENT '客户的交易占比', 
  `source_taxpayer_id` string COMMENT '企业税号', 
  `status_flag` string COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息', 
  `tax_no` string COMMENT '授权批次号', 
  `taxpayer_id` string COMMENT '客户的税号')
COMMENT '微风企票据分析BASIC近24个月 top20供 应商的名 称、税 号、交易 金额、交 易占比、 有效开票 月数列表'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/weifeng_basic_top20_las_24m_supname_taxid_businc_ratval_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049414', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049414')
;
DROP TABLE IF EXISTS adm_sys.weifeng_basic_top20_las_3y_cusname_taxid_businc_ratval_record;
CREATE TABLE IF NOT EXISTS `adm_sys.weifeng_basic_top20_las_3y_cusname_taxid_businc_ratval_record`(
  `load_time` string COMMENT '数据加载时间', 
  `amt` decimal(38,8) COMMENT '客户的交易金额', 
  `apply_id` string COMMENT '申请单ID', 
  `asof` string COMMENT '统计生效日期', 
  `code` string COMMENT '接口响应码', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `fp3ytd_top20clnt_overlapqty` decimal(38,8) COMMENT '近3年top20 销售客户名称的相同数量', 
  `fp3ytd_top20clnt_overlaprt` decimal(38,8) COMMENT '近3年top20 销售客户名称的相同率（发票）', 
  `fp_prev12mths_top20clnt_amt_avg` decimal(38,8) COMMENT '近12个月top20客户开票金额平均值', 
  `fp_prev12mths_top20clnt_amt_stdev` decimal(38,8) COMMENT '近12个月top20客户开票金额标准差', 
  `fp_prev12mths_top20clnt_tot_amt_rate` decimal(38,8) COMMENT '年度top20 下游经销商总计金额占比', 
  `fp_prev12mths_tot_amt_tax` string COMMENT '近12个月开票总金额（含税）', 
  `fp_prev24mths_top20clnt_amt_stdev` decimal(38,8) COMMENT '近24个月top20客户开票金额标准差', 
  `fp_prev6mths_top20clnt_amt_stdev` decimal(38,8) COMMENT '近6个月top20客户开票金额标准差', 
  `id` decimal(38,8) COMMENT 'id', 
  `message` string COMMENT '返回码说明', 
  `name` string COMMENT '客户的名称', 
  `rate` decimal(38,8) COMMENT '客户的交易占比', 
  `source_taxpayer_id` string COMMENT '企业税号', 
  `status_flag` string COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息', 
  `tax_no` string COMMENT '授权批次号', 
  `taxpayer_id` string COMMENT '客户的税号', 
  `year` decimal(38,8) COMMENT '年份')
COMMENT '微风企票据分析BASIC近3年 top20客 户的名 称、税 号、交易 金额、交 易占比列 表(%)'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/weifeng_basic_top20_las_3y_cusname_taxid_businc_ratval_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049416', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049416')
;
DROP TABLE IF EXISTS adm_sys.weifeng_basic_top20_las_3y_supname_taxid_businc_ratval_record;
CREATE TABLE IF NOT EXISTS `adm_sys.weifeng_basic_top20_las_3y_supname_taxid_businc_ratval_record`(
  `load_time` string COMMENT '数据加载时间', 
  `amt` decimal(38,8) COMMENT '客户的交易金额', 
  `apply_id` string COMMENT '申请单ID', 
  `asof` string COMMENT '统计生效日期', 
  `code` string COMMENT '接口响应码', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `fp3ytd_top20clnt_overlapqty` decimal(38,8) COMMENT '近3年top20 销售客户名称的相同数量', 
  `fp3ytd_top20clnt_overlaprt` decimal(38,8) COMMENT '近3年top20 销售客户名称的相同率（发票）', 
  `fp_prev12mths_top20clnt_amt_avg` decimal(38,8) COMMENT '近12个月top20客户开票金额平均值', 
  `fp_prev12mths_top20clnt_amt_stdev` decimal(38,8) COMMENT '近12个月top20客户开票金额标准差', 
  `fp_prev12mths_top20clnt_tot_amt_rate` decimal(38,8) COMMENT '年度top20 下游经销商总计金额占比', 
  `fp_prev12mths_tot_amt_tax` string COMMENT '近12个月开票总金额（含税）', 
  `fp_prev24mths_top20clnt_amt_stdev` decimal(38,8) COMMENT '近24个月top20客户开票金额标准差', 
  `fp_prev6mths_top20clnt_amt_stdev` decimal(38,8) COMMENT '近6个月top20客户开票金额标准差', 
  `id` decimal(38,8) COMMENT 'id', 
  `message` string COMMENT '返回码说明', 
  `name` string COMMENT '客户的名称', 
  `rate` decimal(38,8) COMMENT '客户的交易占比', 
  `source_taxpayer_id` string COMMENT '企业税号', 
  `status_flag` string COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息', 
  `tax_no` string COMMENT '授权批次号', 
  `taxpayer_id` string COMMENT '客户的税号', 
  `year` decimal(38,8) COMMENT '年份')
COMMENT '微风企票据分析BASIC近3年 top20供 应商的名 称、税 号、交易 金额、交 易占比、 有效开票 月数列表'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/weifeng_basic_top20_las_3y_supname_taxid_businc_ratval_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049418', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049418')
;
DROP TABLE IF EXISTS adm_sys.weifeng_basic_top20_las_6m_supname_taxid_businc_ratval_record;
CREATE TABLE IF NOT EXISTS `adm_sys.weifeng_basic_top20_las_6m_supname_taxid_businc_ratval_record`(
  `load_time` string COMMENT '数据加载时间', 
  `amt` decimal(38,8) COMMENT '客户的交易金额', 
  `apply_id` string COMMENT '申请单ID', 
  `asof` string COMMENT '统计生效日期', 
  `code` string COMMENT '接口响应码', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `fp3ytd_top20clnt_overlapqty` decimal(38,8) COMMENT '近3年top20 销售客户名称的相同数量', 
  `fp3ytd_top20clnt_overlaprt` decimal(38,8) COMMENT '近3年top20 销售客户名称的相同率（发票）', 
  `fp_prev12mths_top20clnt_amt_avg` decimal(38,8) COMMENT '近12个月top20客户开票金额平均值', 
  `fp_prev12mths_top20clnt_amt_stdev` decimal(38,8) COMMENT '近12个月top20客户开票金额标准差', 
  `fp_prev12mths_top20clnt_tot_amt_rate` decimal(38,8) COMMENT '年度top20 下游经销商总计金额占比', 
  `fp_prev12mths_tot_amt_tax` string COMMENT '近12个月开票总金额（含税）', 
  `fp_prev24mths_top20clnt_amt_stdev` decimal(38,8) COMMENT '近24个月top20客户开票金额标准差', 
  `fp_prev6mths_top20clnt_amt_stdev` decimal(38,8) COMMENT '近6个月top20客户开票金额标准差', 
  `id` decimal(38,8) COMMENT 'id', 
  `message` string COMMENT '返回码说明', 
  `name` string COMMENT '客户的名称', 
  `num` decimal(38,8) COMMENT '数量', 
  `rate` decimal(38,8) COMMENT '客户的交易占比', 
  `source_taxpayer_id` string COMMENT '企业税号', 
  `status_flag` string COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息', 
  `tax_no` string COMMENT '授权批次号', 
  `taxpayer_id` string COMMENT '客户的税号')
COMMENT '微风企票据分析BASIC近6个月 top20供 应商的名 称、税 号、交易 金额、交 易占比、 有效开票 月数列表'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/weifeng_basic_top20_las_6m_supname_taxid_businc_ratval_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049420', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049420')
;
DROP TABLE IF EXISTS adm_sys.weifeng_basic_top20_sup_name_tax_id_bus_inc_rat_record;
CREATE TABLE IF NOT EXISTS `adm_sys.weifeng_basic_top20_sup_name_tax_id_bus_inc_rat_record`(
  `load_time` string COMMENT '数据加载时间', 
  `amt` decimal(38,8) COMMENT '客户的交易金额', 
  `apply_id` string COMMENT '申请单ID', 
  `asof` string COMMENT '统计生效日期', 
  `code` string COMMENT '接口响应码', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `fp3ytd_top20clnt_overlapqty` decimal(38,8) COMMENT '近3年top20 销售客户名称的相同数量', 
  `fp3ytd_top20clnt_overlaprt` decimal(38,8) COMMENT '近3年top20 销售客户名称的相同率（发票）', 
  `fp_prev12mths_top20clnt_amt_avg` decimal(38,8) COMMENT '近12个月top20客户开票金额平均值', 
  `fp_prev12mths_top20clnt_amt_stdev` decimal(38,8) COMMENT '近12个月top20客户开票金额标准差', 
  `fp_prev12mths_top20clnt_tot_amt_rate` decimal(38,8) COMMENT '年度top20 下游经销商总计金额占比', 
  `fp_prev24mths_top20clnt_amt_stdev` decimal(38,8) COMMENT '近24个月top20客户开票金额标准差', 
  `fp_prev6mths_top20clnt_amt_stdev` decimal(38,8) COMMENT '近6个月top20客户开票金额标准差', 
  `id` decimal(38,8) COMMENT 'id', 
  `message` string COMMENT '返回码说明', 
  `name` string COMMENT '客户的名称', 
  `rate` decimal(38,8) COMMENT '客户的交易占比', 
  `source_taxpayer_id` string COMMENT '企业税号', 
  `status_flag` string COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息', 
  `tax_no` string COMMENT '授权批次号', 
  `taxpayer_id` string COMMENT '客户的税号')
COMMENT '微风企票据分析BASICtop20供 应商的名 称、税 号、交易 金额、交 易占比列 表(%)'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/weifeng_basic_top20_sup_name_tax_id_bus_inc_rat_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049428', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049428')
;
DROP TABLE IF EXISTS adm_sys.weifeng_invoice_record;
CREATE TABLE IF NOT EXISTS `adm_sys.weifeng_invoice_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `asof` string COMMENT 'AsOf', 
  `code` int COMMENT '返回码', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `fp_cacl_assetsz` decimal(38,8) COMMENT '实际资产规模（发票）', 
  `fp_cagr_corp_vs_ind` string COMMENT '销售复合增长与行业比较（开票）', 
  `fp_curyr_cacl_tot_amt1` decimal(38,8) COMMENT '今年开票金额预测值1', 
  `fp_curyr_cacl_tot_amt2` decimal(38,8) COMMENT '今年开票金额预测值2', 
  `fp_curyr_fd_amt` decimal(38,8) COMMENT '今年资金缺口（发票）', 
  `fp_curyr_fd_asset_rate` decimal(38,8) COMMENT '今年资金缺口资产比(发票)', 
  `fp_curyrfa_tot_amt` decimal(38,8) COMMENT '今年秋季开票销售额', 
  `fp_curyrsp_tot_amt` decimal(38,8) COMMENT '今年春季开票销售额', 
  `fp_curyrsu_tot_amt` decimal(38,8) COMMENT '今年夏季开票销售额', 
  `fp_fafpamt_rate` decimal(38,8) COMMENT '前2年秋季销售比值', 
  `fp_fpamt_mth_yoy_growthrt` decimal(38,8) COMMENT '开票月度同比增长率', 
  `fp_fpamt_yr_yoy_growthrt` decimal(38,8) COMMENT '开票年度同比增长率', 
  `fp_hst_amt_trendtyp_pa` string COMMENT '历史年度销售金额趋势', 
  `fp_hst_clnt_growth_trendtyp_pa` string COMMENT '历史年度下游客户增长趋势', 
  `fp_hst_hotssn_growth_trendtyp` string COMMENT '历史旺季销售增长趋势', 
  `fp_hst_pa_avgamt` decimal(38,8) COMMENT '历史年度销售均值', 
  `fp_hst_qty_of_stableclnt_vol_type` string COMMENT '历史稳定开票客户数波动趋势', 
  `fp_ind_beg_tmspan` string COMMENT '行业开始年限', 
  `fp_invld_fpamt` decimal(38,8) COMMENT '开票作废总金额', 
  `fp_invld_fpamt_rate` decimal(38,8) COMMENT '开票作废总金额作废率', 
  `fp_invld_fpqty` int COMMENT '开票总数量作废张数', 
  `fp_invld_fpqty_rate` decimal(38,8) COMMENT '开票总数量作废率', 
  `fp_max_billdt` string COMMENT '最近开票日期', 
  `fp_maxbilldttd_tmspan` int COMMENT '最近开票时长', 
  `fp_min_billdt` string COMMENT '最早开票日期', 
  `fp_minbilldttd_tmspan` int COMMENT '最早开票时长', 
  `fp_mth_span` int COMMENT '开票跨度月份', 
  `fp_mths_of_fpamt_gt20k` int COMMENT '开票金额大于2万的月份数', 
  `fp_mths_of_fpqty_eq0` int COMMENT '开票总张数等于0的月份数量', 
  `fp_mths_of_totamt_less10k` int COMMENT '开票总金额小于1万的月份数量', 
  `fp_mths_span_vs_co_setup_rate` decimal(38,8) COMMENT '开票跨度月份与公司成立时长月份占比', 
  `fp_mthspct_of_fpqty_eq0` decimal(38,8) COMMENT '开票总张数等于0的月份数量占比', 
  `fp_mthspct_of_totamt_less10k` decimal(38,8) COMMENT '开票总金额小于1万的月份数量占比', 
  `fp_pppprevyr_tot_amt` decimal(38,8) COMMENT '大大前年开票总金额', 
  `fp_ppprevyr_tot_amt` decimal(38,8) COMMENT '大前年开票总金额', 
  `fp_pprevyr_qty_of_clnt` int COMMENT '前年度下游总客户数', 
  `fp_pprevyr_qty_of_stableclnt` int COMMENT '前年稳定开票下游客户数', 
  `fp_pprevyr_top10clnt_id_name_list` string COMMENT '前年top10销售客户税号、名称列表', 
  `fp_pprevyr_top10clnt_list` string COMMENT '前年top10销售客户列表（开票）', 
  `fp_pprevyr_tot_amt` decimal(38,8) COMMENT '前年开票总金额', 
  `fp_pprevyrfa_tot_amt` decimal(38,8) COMMENT '前年秋季开票销售额', 
  `fp_pprevyrsp_tot_amt` decimal(38,8) COMMENT '前年春季开票销售额', 
  `fp_pprevyrsu_tot_amt` decimal(38,8) COMMENT '前年夏季开票销售额', 
  `fp_pprevyrwi_tot_amt` decimal(38,8) COMMENT '前年冬季开票销售额', 
  `fp_prev12mths_amt_of_stableclnt_rate` decimal(38,8) COMMENT '近12个月稳定客户开票总金额占比', 
  `fp_prev12mths_amt_setupyrs_rate` decimal(38,8) COMMENT '近12个月销售年限比（开票）', 
  `fp_prev12mths_avg_amt` decimal(38,8) COMMENT '近12个月开票总金额平均值', 
  `fp_prev12mths_avgamt_of_stableclnt` decimal(38,8) COMMENT '近12个月稳定下游开票月平均数-发票', 
  `fp_prev12mths_avgamt_std` decimal(38,8) COMMENT '近12个月月开票金额的标准差', 
  `fp_prev12mths_fpamt_trendtyp` string COMMENT '近12月开票金额趋势', 
  `fp_prev12mths_hc_fpamt_rate` decimal(38,8) COMMENT '近12个月开票总金额红冲率-发票', 
  `fp_prev12mths_hc_fpqty_rate` decimal(38,8) COMMENT '近12个月开票总数量红冲率-发票', 
  `fp_prev12mths_invld_fpamt` decimal(38,8) COMMENT '近12个月开票作废总金额', 
  `fp_prev12mths_invld_fpamt_rate` decimal(38,8) COMMENT '近12个月开票作废总金额作废率', 
  `fp_prev12mths_invld_fpqty` int COMMENT '近12个月开票总数量作废张数', 
  `fp_prev12mths_invld_fpqty_rate` decimal(38,8) COMMENT '近12个月开票总数量作废率', 
  `fp_prev12mths_mtd_of_totamt_gt1m` int COMMENT '近12个月开票累计总金额大于100万以后至今的月份数量', 
  `fp_prev12mths_mtd_of_totamt_gt3m` int COMMENT '近12个月开票累计总金额大于300万以后至今的月份数量', 
  `fp_prev12mths_mths_of_amt_eq0` int COMMENT '近12个月月开票金额为0的月份数', 
  `fp_prev12mths_mths_of_avgamt_less20pct` int COMMENT '近12个月月开票金额小于均值20%的月份数', 
  `fp_prev12mths_qty_of_clnt` int COMMENT '近12个月下游客户总数', 
  `fp_prev12mths_qty_of_stableclnt` int COMMENT '近12个月稳定开票下游客户数', 
  `fp_prev12mths_qty_of_stableclnt_rate` decimal(38,8) COMMENT '近12个月稳定客户数量占比', 
  `fp_prev12mths_top10clnt_amt_std` decimal(38,8) COMMENT '近12个月内前10大客户开票金额标准差', 
  `fp_prev12mths_top10clnt_id_name_list` string COMMENT '近12个月top10销售客户税号、名称列表', 
  `fp_prev12mths_top10clnt_list` string COMMENT '近12个月top10销售客户列表（开票）', 
  `fp_prev12mths_top1clnt_nm` string COMMENT '近12个月top1销售客户名称（开票）', 
  `fp_prev12mths_top1clnt_ppy` string COMMENT '近12个月Top1销售客户的性质（开票）', 
  `fp_prev12mths_top1clnt_tot_amt_rate` decimal(38,8) COMMENT '近12个月内前1大客户开票总金额占比', 
  `fp_prev12mths_top1clnt_totamt` decimal(38,8) COMMENT '近12个月top1销售客户的开票销售金额（开票）', 
  `fp_prev12mths_top20clnt_amt_std` decimal(38,8) COMMENT '近12个月内前20大客户开票金额标准差', 
  `fp_prev12mths_top4clnt_tot_amt` decimal(38,8) COMMENT '近12个月内前4大客户开票总金额', 
  `fp_prev12mths_top4clnt_tot_amt_rate` decimal(38,8) COMMENT '近12个月内前4大客户开票总金额占比', 
  `fp_prev12mths_top8clnt_tot_amt` decimal(38,8) COMMENT '近12个月内前8大客户开票总金额', 
  `fp_prev12mths_top8clnt_tot_amt_rate` decimal(38,8) COMMENT '近12个月内前8大客户开票总金额占比', 
  `fp_prev12mths_tot_amt` decimal(38,8) COMMENT '近12月开票总金额', 
  `fp_prev12mths_tot_avg_fpqty` decimal(38,8) COMMENT '近12个月开票总张数平均值', 
  `fp_prev12mths_tot_fpqty` int COMMENT '近12个月开票总张数', 
  `fp_prev12mths_totamt_of_stableclnt` decimal(38,8) COMMENT '近12个月稳定下游开票总金额-发票', 
  `fp_prev1yr_mths_of_fpqty_less2` int COMMENT '近1年开票总张数小于2的月份数量', 
  `fp_prev1yr_mths_of_totamt_less10k` int COMMENT '近1年开票总金额小于1万的月份数量', 
  `fp_prev1yr_mthspct_of_fpqty_less2` decimal(38,8) COMMENT '近1年开票总张数小于2的月份数量占比', 
  `fp_prev1yr_mthspct_of_totamt_less10k` decimal(38,8) COMMENT '近1年开票总金额小于1万的月份数量占比', 
  `fp_prev24mths_avgamt_of_stableclnt` decimal(38,8) COMMENT '近24个月稳定采购金额均值', 
  `fp_prev24mths_clnt_growth_trendtyp` string COMMENT '近24个月下游客户增长趋势', 
  `fp_prev24mths_fpamt_trendtyp` string COMMENT '近24月开票金额趋势', 
  `fp_prev24mths_mths` int COMMENT '近24个月开票月份数', 
  `fp_prev24mths_pur_amt` decimal(38,8) COMMENT '近24个月稳定采购金额', 
  `fp_prev24mths_qty_of_stableclnt` int COMMENT '近24个月稳定开票下游客户数', 
  `fp_prev24mths_tot_amt` decimal(38,8) COMMENT '近24月开票总金额', 
  `fp_prev2ssns_fd_growthrt` decimal(38,8) COMMENT '近2个季度资金缺口增长率（发票）', 
  `fp_prev2yrs_avgamt` decimal(38,8) COMMENT '近24月开票总金额平均值', 
  `fp_prev2yrs_avgcorptm_of_stableclnt` decimal(38,8) COMMENT '近2年内稳定下游客户合作时间的平均值', 
  `fp_prev2yrs_dtart_growthrt` decimal(38,8) COMMENT '近2年实际资产负债率的增长率（发票）', 
  `fp_prev2yrs_fd_growthrt` decimal(38,8) COMMENT '近2年资金缺口增长率（发票）', 
  `fp_prev2yrs_gds_indtypqty_gt20pct` int COMMENT '发票-近2年占比大于20%以上的企业商品行业数量', 
  `fp_prev2yrs_gds_indtypqty_gt30pct` int COMMENT '发票-近2年占比大于30%以上的企业商品行业数量', 
  `fp_prev2yrs_gds_indtypqty_gt50pct` int COMMENT '发票-近2年占比大于50%以上的企业商品行业数量', 
  `fp_prev2yrs_indtypcd` string COMMENT '近两年发票行业编码', 
  `fp_prev2yrs_mths_of_fpqty_less2` int COMMENT '近2年开票总张数小于2的月份数量', 
  `fp_prev2yrs_mths_of_totamt_less10k` int COMMENT '近2年开票总金额小于1万的月份数量', 
  `fp_prev2yrs_mthspct_of_fpqty_less2` decimal(38,8) COMMENT '近2年开票总张数小于2的月份数量占比', 
  `fp_prev2yrs_mthspct_of_totamt_less10k` decimal(38,8) COMMENT '近2年开票总金额小于1万的月份数量占比', 
  `fp_prev2yrs_optyp_gt50pct` string COMMENT '发票-近2年占比大于50%以上的企业商品经营模式类型', 
  `fp_prev2yrs_optypqty_gt20pct` int COMMENT '发票-近2年占比大于20%以上的企业商品经营模式数量', 
  `fp_prev2yrs_optypqty_gt30pct` int COMMENT '发票-近2年占比大于30%以上的企业商品经营模式数量', 
  `fp_prev2yrs_qty_of_clnt` int COMMENT '近2年下游客户数', 
  `fp_prev2yrs_qty_of_stableclnt` int COMMENT '近2年稳定开票下游客户数', 
  `fp_prev2yrs_top1clnt_vol_rate` decimal(38,8) COMMENT '近2年TOP1销售客户的销售波动率（开票）', 
  `fp_prev2yrs_top1gds` string COMMENT '近2年销售排名第一的商品名称', 
  `fp_prev2yrs_top1gds_code` string COMMENT '近2年的销售额排名第一位的商品编号', 
  `fp_prev2yrs_top1gds_indtyp` string COMMENT '发票-近2年商品类别排名第一的行业', 
  `fp_prev2yrs_top1gds_indtypcd` string COMMENT '发票-近2年排名第一的企业商品行业编码', 
  `fp_prev2yrs_top1optyp` string COMMENT '发票-近2年排名第一的企业经营模式', 
  `fp_prev2yrs_tot_amt` decimal(38,8) COMMENT '前2年开票总金额', 
  `fp_prev2yrsfa_tot_amt` decimal(38,8) COMMENT '前2年秋季开票销售额', 
  `fp_prev2yrssp_tot_amt` decimal(38,8) COMMENT '前2年春季开票销售额', 
  `fp_prev2yrssu_tot_amt` decimal(38,8) COMMENT '前2年夏季开票销售额', 
  `fp_prev2yrswi_tot_amt` decimal(38,8) COMMENT '前2年冬季开票销售额', 
  `fp_prev3mths_avg_amt` decimal(38,8) COMMENT '近3个月开票总金额平均值', 
  `fp_prev3mths_avgamt_rate` decimal(38,8) COMMENT '近3月开票金额均值比例', 
  `fp_prev3mths_fd_amt` decimal(38,8) COMMENT '最近一个季度资金缺口（发票）', 
  `fp_prev3mths_tot_amt` decimal(38,8) COMMENT '近3月开票总金额', 
  `fp_prev3mths_tot_fpqty` int COMMENT '近3个月开票总张数', 
  `fp_prev3yrs_amt_std_pa` decimal(38,8) COMMENT '近3年年度开票销售数据的标准差', 
  `fp_prev3yrs_cagr` decimal(38,8) COMMENT '前3年销售复合增长率（开票）', 
  `fp_prev3yrs_top10clnt_list` decimal(38,8) COMMENT '近3年top10销售客户名称的相同率（开票）', 
  `fp_prev3yrs_yrs_of_fpamt_pa_gt1` decimal(38,8) COMMENT '前3年每年开票金额大于1的年份数', 
  `fp_prev5yrs_amt_std_pa` decimal(38,8) COMMENT '近5年年度开票销售数据的标准差', 
  `fp_prev6mths_avg_amt` decimal(38,8) COMMENT '近6个月开票总金额平均值', 
  `fp_prev6mths_avgamt_rate` decimal(38,8) COMMENT '近6月开票金额均值比例', 
  `fp_prev6mths_fpamt_trendtyp` string COMMENT '近6月开票金额趋势', 
  `fp_prev6mths_tot_amt` decimal(38,8) COMMENT '近6月开票总金额', 
  `fp_prev6mths_tot_fpqty` int COMMENT '近6个月开票总张数', 
  `fp_prevmth_amt_rate` decimal(38,8) COMMENT '上月开票金额均值比例', 
  `fp_prevmth_tot_amt` decimal(38,8) COMMENT '上月开票总金额', 
  `fp_prevssn_fd_amt` decimal(38,8) COMMENT '上一个季度资金缺口（发票）', 
  `fp_prevyr_fd_amt` decimal(38,8) COMMENT '上一年资金缺口（发票）', 
  `fp_prevyr_qty_of_clnt` int COMMENT '上年度下游总客户数', 
  `fp_prevyr_qty_of_stableclnt` int COMMENT '上年度稳定开票下游客户数', 
  `fp_prevyr_top10clnt_id_name_list` string COMMENT '去年top10销售客户税号、名称列表', 
  `fp_prevyr_top10clnt_list` string COMMENT '去年top10销售客户列表（开票）', 
  `fp_prevyr_top1clnt_totamt` decimal(38,8) COMMENT '去年top1销售客户开票销售金额（开票）', 
  `fp_prevyr_tot_amt` decimal(38,8) COMMENT '上年开票总金额', 
  `fp_prevyrfa_tot_amt` decimal(38,8) COMMENT '去年秋季开票销售额', 
  `fp_prevyrpremth_tot_amt` decimal(38,8) COMMENT '上年同月开票总金额', 
  `fp_prevyrsp_tot_amt` decimal(38,8) COMMENT '去年春季开票销售额', 
  `fp_prevyrsu_tot_amt` decimal(38,8) COMMENT '去年夏季开票销售额', 
  `fp_prevyrwi_tot_amt` decimal(38,8) COMMENT '去年冬季开票销售额', 
  `fp_spfpamt_rate` decimal(38,8) COMMENT '前2年春季销售比值', 
  `fp_sufpamt_rate` decimal(38,8) COMMENT '前2年夏季销售比值', 
  `fp_top10of_famousclnt` int COMMENT '前10大知名下游客户数量', 
  `fp_tot_amt` decimal(38,8) COMMENT '开票总金额', 
  `fp_tot_fpqty` int COMMENT '开票总张数', 
  `fp_wifpamt_rate` decimal(38,8) COMMENT '前2年冬季销售比值', 
  `fp_yr_of_fpamt_eq10m` int COMMENT '达到1000万销售金额的最小年份（开票）', 
  `fp_yr_of_fpamt_eq50m` int COMMENT '达到5000万销售金额的最小年份（开票）', 
  `fp_yr_of_fpamt_eq5m` int COMMENT '达到达到500万销售金额的最小年份（开票）', 
  `fp_yrs_span_of_fpamt_eq10m` string COMMENT '销售金额达到1000万花费的年限（开票）', 
  `fp_yrs_span_of_fpamt_eq50m` string COMMENT '销售金额达到5000万花费的年限（开票）', 
  `fp_yrs_span_of_fpamt_eq5m` string COMMENT '销售金额达到500万花费的年限（开票）', 
  `fp_ytd_mths_of_fpwamt` int COMMENT '今年1月至最近一个月有数据的月份数（发票）', 
  `message` string COMMENT '返回码说明', 
  `status_flag` string COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息', 
  `tax_no` string COMMENT '授权批次号', 
  `tax_prev10mths_tot_amt` decimal(38,8) COMMENT '近10个月有效开票金额', 
  `tax_prev11mths_tot_amt` decimal(38,8) COMMENT '近11个月有效开票金额', 
  `tax_prev12mths_tot_amt` decimal(38,8) COMMENT '近12个月有效开票金额', 
  `tax_prev2mths_tot_amt` decimal(38,8) COMMENT '近2个月有效开票金额', 
  `tax_prev3mths_tot_amt` decimal(38,8) COMMENT '近3个月有效开票金额', 
  `tax_prev4mths_tot_amt` decimal(38,8) COMMENT '近4个月有效开票金额', 
  `tax_prev5mths_tot_amt` decimal(38,8) COMMENT '近5个月有效开票金额', 
  `tax_prev6mths_tot_amt` decimal(38,8) COMMENT '近6个月有效开票金额', 
  `tax_prev7mths_tot_amt` decimal(38,8) COMMENT '近7个月有效开票金额', 
  `tax_prev8mths_tot_amt` decimal(38,8) COMMENT '近8个月有效开票金额', 
  `tax_prev9mths_tot_amt` decimal(38,8) COMMENT '近9个月有效开票金额', 
  `taxpayer_id` string COMMENT '企业税号')
COMMENT '微风企票据分析信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/weifeng_invoice_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826087')
;
DROP TABLE IF EXISTS adm_sys.weifeng_tax_integration_hanhua_apply_record;
CREATE TABLE IF NOT EXISTS `adm_sys.weifeng_tax_integration_hanhua_apply_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_business_sum` decimal(38,8) COMMENT '申请额度', 
  `apply_business_type` string COMMENT '申请产品', 
  `apply_date` string COMMENT '申请时间', 
  `apply_id` string COMMENT '申请单ID', 
  `apply_org` string COMMENT '申请机构', 
  `apply_status` string COMMENT '是否通过', 
  `code` int COMMENT '返回码', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `no_trade_months` decimal(38,8) COMMENT '近12个月无交易记录月数', 
  `status_flag` string COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息', 
  `update_date` string COMMENT '信息更新时间')
COMMENT '瀚华-微风企税务整合数据信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/weifeng_tax_integration_hanhua_apply_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049429', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049429')
;
DROP TABLE IF EXISTS adm_sys.weifeng_tax_integration_hanhua_commodity_record;
CREATE TABLE IF NOT EXISTS `adm_sys.weifeng_tax_integration_hanhua_commodity_record`(
  `load_time` string COMMENT '数据加载时间', 
  `amount` decimal(38,8) COMMENT '交易金额(单位RMB)', 
  `amount_per` decimal(38,8) COMMENT '交易金额占比', 
  `apply_id` string COMMENT '申请单ID', 
  `code` int COMMENT '返回码', 
  `commodity_name` string COMMENT '商品名称', 
  `count` decimal(38,8) COMMENT '交易次数', 
  `count_per` decimal(38,8) COMMENT '交易次数占比', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `status_flag` string COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息', 
  `year` string COMMENT '所属年份')
COMMENT '瀚华-微风企税务整合数据商品信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/weifeng_tax_integration_hanhua_commodity_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049429', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049429')
;
DROP TABLE IF EXISTS adm_sys.weifeng_tax_integration_hanhua_downstream_record;
CREATE TABLE IF NOT EXISTS `adm_sys.weifeng_tax_integration_hanhua_downstream_record`(
  `load_time` string COMMENT '数据加载时间', 
  `amount` decimal(38,8) COMMENT '交易金额(单位RMB)', 
  `amount_per` decimal(38,8) COMMENT '交易金额占比', 
  `apply_id` string COMMENT '申请单ID', 
  `code` int COMMENT '返回码', 
  `coperate_months` decimal(38,8) COMMENT '合作月份数', 
  `count` decimal(38,8) COMMENT '交易次数', 
  `count_per` decimal(38,8) COMMENT '交易次数占比', 
  `customer_name` string COMMENT '客户名称', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `status_flag` string COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息', 
  `year` string COMMENT '所属年份')
COMMENT '瀚华-微风企税务整合数据下游交易信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/weifeng_tax_integration_hanhua_downstream_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049430', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049430')
;
DROP TABLE IF EXISTS adm_sys.weifeng_tax_integration_hanhua_invoice_record;
CREATE TABLE IF NOT EXISTS `adm_sys.weifeng_tax_integration_hanhua_invoice_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `code` int COMMENT '返回码', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `invalid_amount` decimal(38,8) COMMENT '废票金额', 
  `invalid_count` decimal(38,8) COMMENT '废票数量', 
  `invalid_per` decimal(38,8) COMMENT '作废占比', 
  `month` string COMMENT '销售月份', 
  `negative_amount` decimal(38,8) COMMENT '红票金额', 
  `negative_count` decimal(38,8) COMMENT '红票数量', 
  `negative_per` decimal(38,8) COMMENT '红冲占比', 
  `status_flag` string COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息', 
  `valid_amount` decimal(38,8) COMMENT '应税销售收入', 
  `valid_count` decimal(38,8) COMMENT '有效票数量')
COMMENT '瀚华-微风企税务整合数据开票信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/weifeng_tax_integration_hanhua_invoice_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049432', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049432')
;
DROP TABLE IF EXISTS adm_sys.weifeng_tax_integration_hanhua_main_record;
CREATE TABLE IF NOT EXISTS `adm_sys.weifeng_tax_integration_hanhua_main_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `code` int COMMENT '返回码', 
  `credit_no` string COMMENT '社会统一信用代码', 
  `customer_name` string COMMENT '企业名称', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `no_trade_days` decimal(38,8) COMMENT '当前连续无交易记录天数', 
  `no_trade_months` decimal(38,8) COMMENT '近12个月无交易记录月数', 
  `report_date` string COMMENT '报告日期', 
  `report_source` string COMMENT '源报告类型', 
  `status_flag` string COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息')
COMMENT '瀚华-微风企税务整合数据主要信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/weifeng_tax_integration_hanhua_main_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049433', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049433')
;
DROP TABLE IF EXISTS adm_sys.weifeng_tax_integration_hanhua_taxlevy_record;
CREATE TABLE IF NOT EXISTS `adm_sys.weifeng_tax_integration_hanhua_taxlevy_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `begin_date` string COMMENT '所属日期起', 
  `code` int COMMENT '返回码', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `end_date` string COMMENT '所属日期止', 
  `fm_report_id` string COMMENT '行内报告id', 
  `levy_type` string COMMENT '征收项目', 
  `real_tax_sum` decimal(38,8) COMMENT '实缴金额', 
  `social_credit_no` string COMMENT '纳税人识别号', 
  `status_flag` string COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息', 
  `tax_amount` decimal(38,8) COMMENT '应税销售收入/计税金额', 
  `tax_begin_date` string COMMENT '缴款发生日期', 
  `tax_end_date` string COMMENT '缴款截至日期', 
  `tax_radio` decimal(38,8) COMMENT '税率', 
  `tax_status` string COMMENT '税款状态', 
  `tax_sum` decimal(38,8) COMMENT '应纳税额', 
  `tax_type` string COMMENT '税款种类')
COMMENT '瀚华-微风企税务整合纳税信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/weifeng_tax_integration_hanhua_taxlevy_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049434', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049434')
;
DROP TABLE IF EXISTS adm_sys.weifeng_tax_integration_hanhua_trade_record;
CREATE TABLE IF NOT EXISTS `adm_sys.weifeng_tax_integration_hanhua_trade_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `assure_means` string COMMENT '担保方式', 
  `code` int COMMENT '返回码', 
  `credit_bank` string COMMENT '授信银行', 
  `credit_limit` decimal(38,8) COMMENT '授信额度', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `loan_amount` decimal(38,8) COMMENT '放款额度', 
  `loan_status` string COMMENT '贷款状态', 
  `max_contract_period` string COMMENT '合同止期', 
  `min_contract_period` string COMMENT '合同起期', 
  `monthly_rate` decimal(38,8) COMMENT '月化利率', 
  `record_update_time` string COMMENT '信息更新时间', 
  `repayment_method` string COMMENT '还款方式', 
  `status_flag` string COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息')
COMMENT '瀚华-微风企税务整合数据交易信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/weifeng_tax_integration_hanhua_trade_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049435', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049435')
;
DROP TABLE IF EXISTS adm_sys.weifeng_tax_integration_hanhua_upstream_record;
CREATE TABLE IF NOT EXISTS `adm_sys.weifeng_tax_integration_hanhua_upstream_record`(
  `load_time` string COMMENT '数据加载时间', 
  `amount` decimal(38,8) COMMENT '交易金额(单位RMB)', 
  `amount_per` decimal(38,8) COMMENT '交易金额占比', 
  `apply_id` string COMMENT '申请单ID', 
  `code` int COMMENT '返回码', 
  `coperate_months` decimal(38,8) COMMENT '合作月份数', 
  `count` decimal(38,8) COMMENT '交易次数', 
  `count_per` decimal(38,8) COMMENT '交易次数占比', 
  `customer_name` string COMMENT '客户名称', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `status_flag` string COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息', 
  `year` string COMMENT '所属年份')
COMMENT '瀚华-微风企税务整合数据上游交易信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/weifeng_tax_integration_hanhua_upstream_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049435', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049435')
;
DROP TABLE IF EXISTS adm_sys.yl_card_comp_risk_eval_record;
CREATE TABLE IF NOT EXISTS `adm_sys.yl_card_comp_risk_eval_record`(
  `load_time` string COMMENT '数据加载时间', 
  `7days_cert` string COMMENT '7日内关联身份证数量区间', 
  `7days_iss` string COMMENT '7日内关联发卡行数量', 
  `7days_mobile` string COMMENT '7日内关联手机号数量区间', 
  `7days_quantity` string COMMENT '7日内验证交易数量区间', 
  `90days_cert` string COMMENT '90日内关联身份证数量区间', 
  `90days_iss` string COMMENT '90日内关联发卡行数量', 
  `90days_mobile` string COMMENT '90日内关联手机号数量区间', 
  `90days_quantity` string COMMENT '90日内验证交易数量区间', 
  `apply_id` string COMMENT '申请单ID', 
  `card_no` string COMMENT '', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `hit_sus_bet_user` string COMMENT '是否命中疑似赌客标签', 
  `resp_cd` string COMMENT '', 
  `resp_msg` string COMMENT '', 
  `scalper_level` string COMMENT '营销套利等级', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '银联水晶球个人合规风险-银行卡号'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/yl_card_comp_risk_eval_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049436', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049436')
;
DROP TABLE IF EXISTS adm_sys.yl_card_fraud_risk_eval_record;
CREATE TABLE IF NOT EXISTS `adm_sys.yl_card_fraud_risk_eval_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `card_no` string COMMENT '', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `hit_case_related` string COMMENT '是否命中公安协查卡片', 
  `hit_dark_spot` string COMMENT '是否命中疑似黑灰产卡号', 
  `hit_fraud_trans` string COMMENT '是否命中欺诈交易卡片', 
  `hit_online_black` string COMMENT '是否命中银联黑名单卡号', 
  `resp_cd` string COMMENT '', 
  `resp_msg` string COMMENT '', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '银联水晶球个人欺诈风险-银行卡号'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/yl_card_fraud_risk_eval_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049436', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049436')
;
DROP TABLE IF EXISTS adm_sys.yl_cert_if_id_comp_risk_eval_record;
CREATE TABLE IF NOT EXISTS `adm_sys.yl_cert_if_id_comp_risk_eval_record`(
  `load_time` string COMMENT '数据加载时间', 
  `7days_card` string COMMENT '7日内关联银行卡数量区间', 
  `7days_iss` string COMMENT '7日内关联发卡行数量区间', 
  `7days_mobile` string COMMENT '7日内关联手机号数量区间', 
  `7days_quantity` string COMMENT '7日内验证交易数量区间', 
  `90days_card` string COMMENT '90日内关联银行卡数量区间', 
  `90days_iss` string COMMENT '90日内关联发卡行数量区间', 
  `90days_mobile` string COMMENT '90日内关联手机号数量区间', 
  `90days_quantity` string COMMENT '90日内验证交易数量区间', 
  `apply_id` string COMMENT '申请单ID', 
  `cert_id` string COMMENT '', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `hit_sus_bet_user` string COMMENT '是否命中疑似赌客标签', 
  `resp_cd` string COMMENT '', 
  `resp_msg` string COMMENT '', 
  `scalper_level` string COMMENT '营销套利等级', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '银联水晶球个人合规风险-身份证号'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/yl_cert_if_id_comp_risk_eval_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049436', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049436')
;
DROP TABLE IF EXISTS adm_sys.yl_cert_if_id_fraud_risk_eval_record;
CREATE TABLE IF NOT EXISTS `adm_sys.yl_cert_if_id_fraud_risk_eval_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `cert_id` string COMMENT '', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `hit_economic_crime` string COMMENT '是否命中经济犯罪人员', 
  `hit_fraud_apply` string COMMENT '是否命中虚假申请人员', 
  `hit_lose_trust` string COMMENT '是否命中失信人员名单', 
  `resp_cd` string COMMENT '', 
  `resp_msg` string COMMENT '', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '银联水晶球个人欺诈风险-身份证号'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/yl_cert_if_id_fraud_risk_eval_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049436', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049436')
;
DROP TABLE IF EXISTS adm_sys.yl_common_person_auth_record;
CREATE TABLE IF NOT EXISTS `adm_sys.yl_common_person_auth_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `error_code` string COMMENT '第三方返回结果状态码', 
  `error_message` string COMMENT '第三方返回结果状态码描述', 
  `fm_report_id` string COMMENT '行内报告id', 
  `request_code` string COMMENT '客户上送流水号', 
  `response_code` string COMMENT '智策云下发流水号', 
  `status_flag` int COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息', 
  `uppa007` string COMMENT '最近一笔交易日期', 
  `uppb013` string COMMENT 'M2逾期风险评分', 
  `uppc276` string COMMENT '近12个月博彩类消费力度', 
  `uppc280` string COMMENT '近12个月博彩类消费频度', 
  `uppc337` string COMMENT '出境消费总力度', 
  `uppd029` string COMMENT '近1个月资金不足交易频度', 
  `uppd053` string COMMENT '近1个月查询天数', 
  `uppe064` string COMMENT '近3个月代扣失败天数', 
  `uppe068` string COMMENT '近3个月代扣失败次数', 
  `uppe073` string COMMENT '近6个月平均代扣失败天数', 
  `uppe074` string COMMENT '近12个月平均代扣失败天数', 
  `uppe085` string COMMENT '近3个月同商户最长代扣失败天数', 
  `uppe089` string COMMENT '近3个月最长代扣失败天数', 
  `uppe091` string COMMENT '近12个月最长代扣失败天数', 
  `uppg017` string COMMENT '近3个月二维码失败交易力度')
COMMENT '银联智策画像'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/yl_common_person_auth_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049436', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049436')
;
DROP TABLE IF EXISTS adm_sys.yl_fuyidai_module_record;
CREATE TABLE IF NOT EXISTS `adm_sys.yl_fuyidai_module_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `resp_cd` string COMMENT '返回码', 
  `resp_msg` string COMMENT '返回信息', 
  `score` decimal(38,8) COMMENT '分数', 
  `status_flag` int COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息')
COMMENT '银联富易贷定制模型信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/yl_fuyidai_module_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712914813')
;
DROP TABLE IF EXISTS adm_sys.yl_merchant_risk_eval_by_fr_record;
CREATE TABLE IF NOT EXISTS `adm_sys.yl_merchant_risk_eval_by_fr_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `hit_illegal_enterprise` string COMMENT '是否命中工商严重违法失信企业', 
  `hit_manage_abnormal_enterprise` string COMMENT '是否命中工商经营异常名录', 
  `hit_risk_mchnt` string COMMENT '是否命中收单机构共享的风险商户', 
  `hit_sus_bet_mchnt` string COMMENT '是否命中疑似涉赌商户', 
  `hit_sus_mchnt` string COMMENT '是否命中禁止发展商户', 
  `hit_up_risk_mchnt` string COMMENT '是否命中银联高风险商户', 
  `mchnt_code` string COMMENT '商户标识码', 
  `mchnt_code_tp` string COMMENT '商户标识码类型', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '银联水晶球企业综合风险评估(法人)信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/yl_merchant_risk_eval_by_fr_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826095')
;
DROP TABLE IF EXISTS adm_sys.yl_mobile_comp_risk_eval_record;
CREATE TABLE IF NOT EXISTS `adm_sys.yl_mobile_comp_risk_eval_record`(
  `load_time` string COMMENT '数据加载时间', 
  `7days_card` string COMMENT '7日内关联银行卡数量区间', 
  `7days_cert` string COMMENT '7日内关联身份证数量区间', 
  `7days_iss` string COMMENT '7日内关联发卡行数量', 
  `7days_quantity` string COMMENT '7日内验证交易数量区间', 
  `90days_card` string COMMENT '90日内关联银行卡数量区间', 
  `90days_cert` string COMMENT '90日内关联身份证数量区间', 
  `90days_iss` string COMMENT '90日内关联发卡行数量', 
  `90days_quantity` string COMMENT '90日内验证交易数量区间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `hit_sus_bet_user` string COMMENT '是否命中疑似赌客标签', 
  `mobile` string COMMENT '身份证号', 
  `resp_cd` string COMMENT '', 
  `resp_msg` string COMMENT '', 
  `scalper_level` string COMMENT '营销套利等级', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '银联水晶球个人合规风险-手机号'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/yl_mobile_comp_risk_eval_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049436', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049436')
;
DROP TABLE IF EXISTS adm_sys.yl_mobile_fraud_risk_eval_record;
CREATE TABLE IF NOT EXISTS `adm_sys.yl_mobile_fraud_risk_eval_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `hit_dark_spot` string COMMENT '是否命中疑似黑灰产手机号', 
  `hit_fraud_apply` string COMMENT '是否命中虚假申请手机号', 
  `hit_online_black` string COMMENT '是否命中银联黑名单手机号', 
  `mobile` string COMMENT '手机号', 
  `resp_cd` string COMMENT '', 
  `resp_msg` string COMMENT '', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '银联水晶球个人欺诈风险手机号信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/yl_mobile_fraud_risk_eval_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049436', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049436')
;
DROP TABLE IF EXISTS adm_sys.yl_open_account_4ele_record;
CREATE TABLE IF NOT EXISTS `adm_sys.yl_open_account_4ele_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `global_seq_no` string COMMENT '全局流水号（原样返回seqNo）', 
  `order_id` string COMMENT '订单号', 
  `prvd_system_id` string COMMENT '提供方系统编号', 
  `prvd_system_seq_no` string COMMENT '提供方系统流水号', 
  `prvd_tran_date` string COMMENT '提供方交易日期', 
  `prvd_tran_time` string COMMENT '提供方交易时间', 
  `result_code` string COMMENT '第三方返回结果状态码', 
  `result_message` string COMMENT '第三方返回信息', 
  `ret_code` string COMMENT '状态码', 
  `ret_msg` string COMMENT '状态码描述', 
  `ret_status` string COMMENT '基础服务平台返回状态', 
  `service_code` string COMMENT '服务码', 
  `service_product_no` string COMMENT '服务产品码', 
  `service_scene` string COMMENT '服务场景', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `txn_tim` string COMMENT '订单发送时间')
COMMENT '银联重庆开户验证四要素'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/yl_open_account_4ele_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1713267642')
;
DROP TABLE IF EXISTS adm_sys.yl_smart_person_auth_record;
CREATE TABLE IF NOT EXISTS `adm_sys.yl_smart_person_auth_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `error_code` string COMMENT '第三方返回结果状态码', 
  `error_message` string COMMENT '第三方返回结果状态码描述', 
  `fm_report_id` string COMMENT '行内报告id', 
  `response_code` string COMMENT '智策云下发流水号，会用于对账和错误排查，要求客户方必须保存', 
  `reuqest_code` string COMMENT '客户上送流水号', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `uppb001` decimal(38,8) COMMENT '近12个月M1逾期风险评分', 
  `uppb002` decimal(38,8) COMMENT '近12个月消金风险评分', 
  `uppb007` decimal(38,8) COMMENT '近12个月跨境评分', 
  `uppb018` decimal(38,8) COMMENT '近12个月综合逾期风险评分', 
  `uppc143` decimal(38,8) COMMENT '近3个月午夜交易力度', 
  `uppc320` decimal(38,8) COMMENT '近12个月房产类消费频度', 
  `uppd003` decimal(38,8) COMMENT '近6个月失败交易力度', 
  `uppe081` decimal(38,8) COMMENT '近6个月成功扣款频度占比')
COMMENT '银联智策智策画像富税贷模型信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/yl_smart_person_auth_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826099')
;
DROP TABLE IF EXISTS adm_sys.yl_smart_portrait98_record;
CREATE TABLE IF NOT EXISTS `adm_sys.yl_smart_portrait98_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `error_code` string COMMENT '第三方返回结果状态码', 
  `error_message` string COMMENT '第三方返回结果状态码描述', 
  `fm_report_id` string COMMENT '行内报告id', 
  `response_code` string COMMENT '智策云下发流水号，会用于对账和错误排查，要求客户方必须保存', 
  `reuqest_code` string COMMENT '客户上送流水号', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `uppa004` string COMMENT '卡最高等级', 
  `uppa007` string COMMENT '最近一笔交易日期', 
  `uppb002` string COMMENT '消金风险评分', 
  `uppb003` string COMMENT '三方支付风险评分', 
  `uppb004` string COMMENT '网贷风险评分', 
  `uppb005` string COMMENT '信用卡还款风险评分', 
  `uppb006` string COMMENT '套现风险等级', 
  `uppb008` string COMMENT '资产状况分', 
  `uppb009` string COMMENT '消费偏好', 
  `uppb013` string COMMENT 'M2逾期风险评分', 
  `uppb016` string COMMENT '近6个月信贷需求强度', 
  `uppc021` string COMMENT '近1个月退货及撤销等交易频度', 
  `uppc028` string COMMENT '近12个月交易天数', 
  `uppc036` string COMMENT '近12个月交易频度', 
  `uppc044` string COMMENT '近12个月整额交易频度', 
  `uppc068` string COMMENT '近6个月银行类交易频度', 
  `uppc083` string COMMENT '近1个月保险类交易频度', 
  `uppc090` string COMMENT '近12个月短时异地交易次数', 
  `uppc108` string COMMENT '近12个月大额交易频度', 
  `uppc117` string COMMENT '近12个月超大额交易频度', 
  `uppc149` string COMMENT '近12个月午夜交易频度', 
  `uppc185` string COMMENT '消费能力', 
  `uppc186` string COMMENT '消费档次', 
  `uppc232` string COMMENT '近12个月最大单日同商户多笔消费频度', 
  `uppc276` string COMMENT '近12个月博彩类消费力度', 
  `uppc280` string COMMENT '近12个月博彩类消费频度', 
  `uppc309` string COMMENT '近1个月商超类消费频度', 
  `uppc329` string COMMENT '历史是否有房产类交易', 
  `uppc331` string COMMENT '近2年是否有购房类交易', 
  `uppc332` string COMMENT '历史是否有汽车类交易', 
  `uppc333` string COMMENT '第一笔购车年月', 
  `uppc334` string COMMENT '最近一笔购车年月', 
  `uppc337` string COMMENT '出境消费总力度', 
  `uppc342` string COMMENT '近6个月取现总力度', 
  `uppc351` string COMMENT '近12个月最大单日取现总力度', 
  `uppc352` string COMMENT '近1个月午夜取现交易力度', 
  `uppc357` string COMMENT '近3个月午夜取现交易频度', 
  `uppc358` string COMMENT '近6个月午夜取现交易频度', 
  `uppc363` string COMMENT '近12个月信用卡取现标识', 
  `uppc367` string COMMENT '近12个月转入总力度', 
  `uppc368` string COMMENT '近1个月转入总频度', 
  `uppc372` string COMMENT '近1个月转出总力度', 
  `uppc387` string COMMENT '近12个月代付力度', 
  `uppc398` string COMMENT '近6个月中小额代付力度', 
  `uppc407` string COMMENT '近12个月大额代付力度', 
  `uppc415` string COMMENT '近12个月超大额代付力度', 
  `uppc431` string COMMENT '近12个月单日代付最大力度', 
  `uppd003` string COMMENT '近6个月失败交易力度', 
  `uppd008` string COMMENT '近12个月失败交易频度', 
  `uppd012` string COMMENT '近12个月最大单日失败交易总频度', 
  `uppd016` string COMMENT '近12个月密码错误交易力度', 
  `uppd024` string COMMENT '近12个月账户服务频度', 
  `uppd028` string COMMENT '近12个月资金不足交易力度', 
  `uppd029` string COMMENT '近1个月资金不足交易频度', 
  `uppd040` string COMMENT '近12个月信用卡金额超限交易频度', 
  `uppd048` string COMMENT '近12个月借记卡金额超限交易频度', 
  `uppd053` string COMMENT '近1个月查询天数', 
  `uppd061` string COMMENT '近12个月身份验证失败交易频度', 
  `uppd064` string COMMENT '近6个月发生吞卡频次', 
  `uppd069` string COMMENT '近12个月失败交易天数', 
  `uppd076` string COMMENT '近6个月资金不足交易天数', 
  `uppd077` string COMMENT '近12个月资金不足交易天数', 
  `uppe004` string COMMENT '近12个月进向类交易的信贷平台数', 
  `uppe013` string COMMENT '近1个月成功出向类交易的信贷平台数', 
  `uppe051` string COMMENT '近1个月失败出向类交易的信贷平台数', 
  `uppe052` string COMMENT '近3个月失败出向类交易的信贷平台数', 
  `uppe061` string COMMENT '近6个月失败出向类的交易频度', 
  `uppe064` string COMMENT '近3个月代扣失败天数', 
  `uppe065` string COMMENT '近6个月代扣失败天数', 
  `uppe067` string COMMENT '近1个月代扣失败次数', 
  `uppe068` string COMMENT '近3个月代扣失败次数', 
  `uppe073` string COMMENT '近6个月平均代扣失败天数', 
  `uppe074` string COMMENT '近12个月平均代扣失败天数', 
  `uppe075` string COMMENT '近1个月成功扣款力度占比', 
  `uppe076` string COMMENT '近3个月成功扣款力度占比', 
  `uppe079` string COMMENT '近1个月成功扣款频度占比', 
  `uppe084` string COMMENT '近1个月同商户最长代扣失败天数', 
  `uppe085` string COMMENT '近3个月同商户最长代扣失败天数', 
  `uppe088` string COMMENT '近1个月最长代扣失败天数', 
  `uppe089` string COMMENT '近3个月最长代扣失败天数', 
  `uppe091` string COMMENT '近12个月最长代扣失败天数', 
  `uppe107` string COMMENT '近12个月失败出向类交易的信用卡还款平台数', 
  `uppe143` string COMMENT '近12个月成功出向类交易的持牌消费金融平台数', 
  `uppe147` string COMMENT '近12个月成功出向类交易的三方支付平台数', 
  `uppe149` string COMMENT '近3个月成功出向类交易的互联网小贷平台数', 
  `uppe154` string COMMENT '近6个月失败出向类交易的持牌消费金融平台数', 
  `uppe155` string COMMENT '近12个月失败出向类交易的持牌消费金融平台数', 
  `uppe159` string COMMENT '近12个月失败出向类交易的三方支付平台数', 
  `uppe160` string COMMENT '近1个月失败出向类交易的互联网小贷平台数', 
  `uppe161` string COMMENT '近3个月失败出向类交易的互联网小贷平台数', 
  `uppe162` string COMMENT '近6个月失败出向类交易的互联网小贷平台数', 
  `uppe163` string COMMENT '近12个月失败出向类交易的互联网小贷平台数', 
  `uppf001` string COMMENT '近1个月房地产商相关交易交易力度', 
  `uppf003` string COMMENT '近1个月地产经纪相关交易交易力度', 
  `uppf005` string COMMENT '近1个月房产相关税交易交易力度', 
  `uppf008` string COMMENT '近3个月投资交易交易力度', 
  `uppg017` string COMMENT '近3个月二维码失败交易力度', 
  `uppg045` string COMMENT '近6个月三方支付失败交易力度')
COMMENT '银联智策画像98标签'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/yl_smart_portrait98_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049437', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049437')
;
DROP TABLE IF EXISTS adm_sys.yl_tqs_person_score_record;
CREATE TABLE IF NOT EXISTS `adm_sys.yl_tqs_person_score_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `resp_cd` string COMMENT '响应码', 
  `resp_msg` string COMMENT '应答描述', 
  `score` decimal(38,8) COMMENT '评分', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '银联重庆小微企业主评分'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/yl_tqs_person_score_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049437', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049437')
;
DROP TABLE IF EXISTS adm_sys.yl_uptq_0003_record;
CREATE TABLE IF NOT EXISTS `adm_sys.yl_uptq_0003_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `near_12_income_at` string COMMENT '总收入标签 近 12 个月成功交易总金额与 365 天银行卡总流入之和', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '银联UP-TQ-小微企业标签信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/yl_uptq_0003_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049437', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049437')
;
DROP TABLE IF EXISTS adm_sys.yl_uptq_0004_record;
CREATE TABLE IF NOT EXISTS `adm_sys.yl_uptq_0004_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `customer_categorization` string COMMENT '客户分层标签 满足经营连续性及经营规模性条件 返回"B"，否则返回"C" 。', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '银联UP-TQ-小微企业主标签信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/yl_uptq_0004_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717049437', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717049437')
;
DROP TABLE IF EXISTS adm_sys.yzx_device_portrait_record;
CREATE TABLE IF NOT EXISTS `adm_sys.yzx_device_portrait_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `check_gz_home_address` decimal(38,8) COMMENT '家庭地地址核验', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `ft_act_2week_rest_active_period_ls_hour0_4` decimal(38,8) COMMENT '用户近两周休息日0_4时段设备活跃次数', 
  `ft_act_2week_rest_active_period_ls_hour12_13` decimal(38,8) COMMENT '用户近两周休息日12-13时段设备活跃次数', 
  `ft_act_2week_rest_active_period_ls_hour13_18` decimal(38,8) COMMENT '用户近两周休息日13-18时段设备活跃次数', 
  `ft_act_2week_rest_active_period_ls_hour18_23` decimal(38,8) COMMENT '用户近两周休息日18-23时段设备活跃次数', 
  `ft_act_2week_rest_active_period_ls_hour5_7` decimal(38,8) COMMENT '用户近两周休息日5_7时段设备活跃次数', 
  `ft_act_2week_rest_active_period_ls_hour8_11` decimal(38,8) COMMENT '用户近两周休息日8-11时段设备活跃次数', 
  `ft_act_2week_rest_less_act_period_ls_hour12_13` decimal(38,8) COMMENT '用户近两周休息日设备最不活跃时段12_13', 
  `ft_act_2week_rest_less_act_period_ls_hour5_7` decimal(38,8) COMMENT '用户近两周休息日设备最不活跃时段5_7', 
  `ft_act_2week_rest_less_act_times` decimal(38,8) COMMENT '用户近两周休息日最不活跃时段设备活跃次数', 
  `ft_act_2week_rest_most_act_period_ls_hour13_18` decimal(38,8) COMMENT '用户近两周休息日设备最活跃时段13_18', 
  `ft_act_2week_rest_most_act_period_ls_hour18_23` decimal(38,8) COMMENT '用户近两周休息日设备最活跃时段18_23', 
  `ft_act_2week_rest_most_act_period_ls_hour8_11` decimal(38,8) COMMENT '用户近两周休息日设备最活跃时段8_11', 
  `ft_act_2week_rest_most_act_times` decimal(38,8) COMMENT '用户近两周休息日最活跃时段设备活跃次数', 
  `ft_act_2week_rest_sum_act_times` decimal(38,8) COMMENT '用户近两周休息日设备总活跃次数', 
  `ft_act_2week_work_active_period_ls_hour0_4` decimal(38,8) COMMENT '用户近两周工作日0-4时段设备活跃次数', 
  `ft_act_2week_work_active_period_ls_hour12_13` decimal(38,8) COMMENT '用户近两周工作日12-13时段设备活跃次数', 
  `ft_act_2week_work_active_period_ls_hour13_18` decimal(38,8) COMMENT '用户近两周工作日13-18时段设备活跃次数', 
  `ft_act_2week_work_active_period_ls_hour18_23` decimal(38,8) COMMENT '用户近两周工作日18-23时段设备活跃次数', 
  `ft_act_2week_work_active_period_ls_hour5_7` decimal(38,8) COMMENT '用户近两周工作日5-7时段设备活跃次数', 
  `ft_act_2week_work_active_period_ls_hour8_11` decimal(38,8) COMMENT '用户近两周工作日8-11时段设备活跃次数', 
  `ft_act_2week_work_less_act_times` decimal(38,8) COMMENT '用户近两周工作日最不活跃时段设备活跃次数', 
  `ft_act_2week_work_most_act_period_ls_hour13_18` decimal(38,8) COMMENT '用户近两周工作日设备最活跃时段13_18', 
  `ft_act_2week_work_most_act_period_ls_hour18_23` decimal(38,8) COMMENT '用户近两周工作日设备最活跃时段18_23', 
  `ft_act_2week_work_most_act_period_ls_hour8_11` decimal(38,8) COMMENT '用户近两周工作日设备最活跃时段8_11', 
  `ft_act_2week_work_most_act_times` decimal(38,8) COMMENT '用户近两周工作日最活跃时段设备活跃次数', 
  `ft_act_2week_work_sum_act_times` decimal(38,8) COMMENT '用户近两周工作日设备总活跃次数', 
  `ft_act_cate_ls_100000` decimal(38,8) COMMENT '用户近两周活跃的app类别_效率办公', 
  `ft_act_cate_ls_120000` decimal(38,8) COMMENT '用户近两周活跃的app类别_系统工具', 
  `ft_act_cate_ls_140000` decimal(38,8) COMMENT '用户近两周活跃的app类别_视频', 
  `ft_act_cate_ls_150000` decimal(38,8) COMMENT '用户近两周活跃的app类别_新闻阅读', 
  `ft_act_cate_ls_160000` decimal(38,8) COMMENT '用户近两周活跃的app类别:金融理财', 
  `ft_act_cate_ls_200000` decimal(38,8) COMMENT '用户近两周活跃的app类别_聊天社交', 
  `ft_act_cate_ls_210000` decimal(38,8) COMMENT '用户近两周活跃的app类别_生活服务', 
  `ft_act_cate_ls_220000` decimal(38,8) COMMENT '用户近两周活跃的app类别_交通导航', 
  `ft_act_cate_ls_230000` decimal(38,8) COMMENT '用户近两周活跃的app类别_音乐', 
  `ft_act_cate_ls_240000` decimal(38,8) COMMENT '用户近两周活跃的app类别_图像', 
  `ft_act_cate_ls_270000` decimal(38,8) COMMENT '用户近两周活跃的app类别_购物', 
  `ft_act_cate_ls_300000` decimal(38,8) COMMENT '用户近两周活跃的app类别_旅游出行', 
  `ft_act_cate_num` decimal(38,8) COMMENT '用户近两周活跃的app类别个数', 
  `ft_act_max_act_time` decimal(38,8) COMMENT '用户近两周最活跃的app活跃次数', 
  `ft_act_month_rest_active_period_ls_hour0_4` decimal(38,8) COMMENT '用户近一个月休息日0-4时段设备活跃次数', 
  `ft_act_month_rest_active_period_ls_hour12_13` decimal(38,8) COMMENT '用户近一个月休息日12-13时段设备活跃次数', 
  `ft_act_month_rest_active_period_ls_hour13_18` decimal(38,8) COMMENT '用户近一个月休息日13-18时段设备活跃次数', 
  `ft_act_month_rest_active_period_ls_hour18_23` decimal(38,8) COMMENT '用户近一个月休息日18-23时段设备活跃次数', 
  `ft_act_month_rest_active_period_ls_hour5_7` decimal(38,8) COMMENT '用户近一个月休息日5-7时段设备活跃次数', 
  `ft_act_month_rest_active_period_ls_hour8_11` decimal(38,8) COMMENT '用户近一个月休息日8-11时段设备活跃次数', 
  `ft_act_month_rest_less_act_period_ls_hour0_4` decimal(38,8) COMMENT '用户近一个月休息日设备最不活跃时段0-4', 
  `ft_act_month_rest_less_act_period_ls_hour12_13` decimal(38,8) COMMENT '用户近一个月休息日设备最不活跃时段12-13', 
  `ft_act_month_rest_less_act_period_ls_hour5_7` decimal(38,8) COMMENT '用户近一个月休息日设备最不活跃时段5-7', 
  `ft_act_month_rest_less_act_times` decimal(38,8) COMMENT '用户近一个月休息日设备最不活跃时段活跃次数', 
  `ft_act_month_rest_most_act_period_ls_hour13_18` decimal(38,8) COMMENT '用户近一个月休息日设备最活跃时段13-18', 
  `ft_act_month_rest_most_act_period_ls_hour18_23` decimal(38,8) COMMENT '用户近一个月休息日设备最活跃时段18-23', 
  `ft_act_month_rest_most_act_period_ls_hour8_11` decimal(38,8) COMMENT '用户近一个月休息日设备最活跃时段8-11', 
  `ft_act_month_rest_most_act_times` decimal(38,8) COMMENT '用户近一个月休息日设备最活跃时段活跃次数', 
  `ft_act_month_rest_sum_act_times` decimal(38,8) COMMENT '用户近一个月休息日设备总活跃次数', 
  `ft_act_month_work_active_period_ls_hour0_4` decimal(38,8) COMMENT '用户近一个月工作日0-4时段设备活跃次数', 
  `ft_act_month_work_active_period_ls_hour12_13` decimal(38,8) COMMENT '用户近一个月工作日12-13时段设备活跃次数', 
  `ft_act_month_work_active_period_ls_hour13_18` decimal(38,8) COMMENT '用户近一个月工作日13-28时段设备活跃次数', 
  `ft_act_month_work_active_period_ls_hour18_23` decimal(38,8) COMMENT '用户近一个月工作日18-23时段设备活跃次数', 
  `ft_act_month_work_active_period_ls_hour5_7` decimal(38,8) COMMENT '用户近一个月工作日5-7时段设备活跃次数', 
  `ft_act_month_work_active_period_ls_hour8_11` decimal(38,8) COMMENT '用户近一个月工作日8-11时段设备活跃次数', 
  `ft_act_month_work_less_act_period_ls_hour0_4` decimal(38,8) COMMENT '用户近一个月工作日设备最不活跃时段0-4', 
  `ft_act_month_work_less_act_period_ls_hour12_13` decimal(38,8) COMMENT '用户近一个月工作日设备最不活跃时段12_13', 
  `ft_act_month_work_less_act_period_ls_hour5_7` decimal(38,8) COMMENT '用户近一个月工作日设备最不活跃时段5_7', 
  `ft_act_month_work_less_act_period_ls_hour8_11` decimal(38,8) COMMENT '用户近一个月工作日设备最不活跃时段8_11', 
  `ft_act_month_work_less_act_times` decimal(38,8) COMMENT '用户近一个月工作日设备最不活跃时段设备活跃次数', 
  `ft_act_month_work_most_act_period_ls_hour13_18` decimal(38,8) COMMENT '用户近一个月工作日设备最活跃时段为13_18', 
  `ft_act_month_work_most_act_period_ls_hour18_23` decimal(38,8) COMMENT '用户近一个月工作日设备最活跃时段为18-23', 
  `ft_act_month_work_most_act_period_ls_hour8_11` decimal(38,8) COMMENT '用户近一个月工作日设备最活跃时段为8_11', 
  `ft_act_month_work_most_act_times` decimal(38,8) COMMENT '用户近四周（一个月）工作日设备最活跃时段设备活跃次数', 
  `ft_act_month_work_sum_act_times` decimal(38,8) COMMENT '用户近一个月工作日设备总活跃次数', 
  `ft_act_pkg_num` decimal(38,8) COMMENT '用户近两周活跃的app个数', 
  `ft_andr_t1_most_interest_ls_021000` decimal(38,8) COMMENT '安卓用户兴趣大类最大兴趣分值_金融理财', 
  `ft_app_act_12m_examandstudy_cnt` decimal(38,8) COMMENT '过去12个月考试与学习类App活跃个数', 
  `ft_app_act_30d_allcate_cnt` decimal(38,8) COMMENT '近30天所有类别的APP活跃APP个数', 
  `ft_app_act_30d_allcate_cnt_avg` decimal(38,8) COMMENT '近三个月每30天所有类的APP活跃的平均APP个数', 
  `ft_app_act_30d_allcate_cnt_diff_m_llm` decimal(38,8) COMMENT '当前月30天所有类APP活跃APP个数与上上月30天所有类APP活跃APP个数的差异值', 
  `ft_app_act_30d_allcate_cnt_diff_m_lm` decimal(38,8) COMMENT '当前月30天所有类APP活跃APP个数与上月30天所有类APP活跃个数的差异值', 
  `ft_app_act_30d_allcate_cnt_m_rate` decimal(38,8) COMMENT '30天所有类APP活跃APP个数的异动率', 
  `ft_app_act_30d_allcate_cnt_std` decimal(38,8) COMMENT '近三个月每30天所有类APP活跃APP个数的标准差', 
  `ft_app_act_30d_allcate_days` decimal(38,8) COMMENT '近30天所有类别的APP活跃天数', 
  `ft_app_act_30d_allcate_times` decimal(38,8) COMMENT '近30天所有类别的APP活跃次数', 
  `ft_app_act_30d_allcate_times_diff_m_llm` decimal(38,8) COMMENT '当前月30天所有类APP活跃次数与上上月30天所有类APP活跃次数的差异值', 
  `ft_app_act_30d_allcate_times_diff_m_lm` decimal(38,8) COMMENT '当前月30天所有类APP活跃次数与上月30天所有类APP活跃次数的差异值', 
  `ft_app_act_30d_bank_cnt` decimal(38,8) COMMENT '近30天银行类别的APP活跃个数', 
  `ft_app_act_30d_bank_days` decimal(38,8) COMMENT '近30天银行类别的APP活跃天数', 
  `ft_app_act_30d_bank_times` decimal(38,8) COMMENT '近30天银行类别的APP活跃次数', 
  `ft_app_act_30d_bank_times_cv` decimal(38,8) COMMENT '近三月30天银行类APP活跃次数的变异系数', 
  `ft_app_act_30d_bank_times_m_rate` decimal(38,8) COMMENT '30天银行类APP活跃次数的异动率', 
  `ft_app_act_30d_cheating_cnt` decimal(38,8) COMMENT '近30天撸羊毛类别的APP活跃个数', 
  `ft_app_act_30d_cheating_days` decimal(38,8) COMMENT '近30天撸羊毛类别的APP活跃天数', 
  `ft_app_act_30d_cheating_times` decimal(38,8) COMMENT '近30天撸羊毛类别的APP活跃次数', 
  `ft_app_act_30d_child_rearin_cnt` decimal(38,8) COMMENT '近30天育儿亲子类别的APP活跃个数', 
  `ft_app_act_30d_child_rearin_days` decimal(38,8) COMMENT '近30天育儿亲子类别的APP活跃天数', 
  `ft_app_act_30d_child_rearin_times` decimal(38,8) COMMENT '近30天育儿亲子类别的APP活跃次数', 
  `ft_app_act_30d_child_rearin_times_avg` decimal(38,8) COMMENT '近三个月每30天育儿亲子类的APP活跃的平均次数', 
  `ft_app_act_30d_child_rearin_times_std` decimal(38,8) COMMENT '近三个月每30天育儿亲子类APP活跃次数的标准差', 
  `ft_app_act_30d_credit_card_cnt` decimal(38,8) COMMENT '近30天信用卡类别的APP活跃个数', 
  `ft_app_act_30d_credit_card_cnt_cv` decimal(38,8) COMMENT '近三月30天信用卡类APP活跃个数的变异系数', 
  `ft_app_act_30d_credit_card_cnt_diff_m_llm` decimal(38,8) COMMENT '当前月30天信用卡类APP活跃个数与上上月30天信用卡类APP活跃个数的差异值', 
  `ft_app_act_30d_credit_card_cnt_diff_m_lm` decimal(38,8) COMMENT '当前月30天信用卡类APP活跃个数与上月30天信用卡类APP活跃个数的差异值', 
  `ft_app_act_30d_credit_card_days` decimal(38,8) COMMENT '近30天信用卡类别的APP活跃天数', 
  `ft_app_act_30d_credit_card_days_avg` decimal(38,8) COMMENT '近三个月每30天信用卡类的APP活跃的平均天数', 
  `ft_app_act_30d_credit_card_days_cv` decimal(38,8) COMMENT '近三月30天信用卡类APP活跃天数的变异系数', 
  `ft_app_act_30d_credit_card_days_diff_m_llm` decimal(38,8) COMMENT '当前月30天信用卡类APP活跃天数与上上月30天信用卡类APP活跃天数的差异值', 
  `ft_app_act_30d_credit_card_days_diff_m_lm` decimal(38,8) COMMENT '当前月30天信用卡类APP活跃天数与上月30天信用卡类APP活跃天数的差异值', 
  `ft_app_act_30d_credit_card_times` decimal(38,8) COMMENT '近30天信用卡类别的APP活跃次数', 
  `ft_app_act_30d_credit_card_times_avg` decimal(38,8) COMMENT '近三个月每30天信用卡类的APP活跃的平均次数', 
  `ft_app_act_30d_credit_card_times_cv` decimal(38,8) COMMENT '近三月30天信用卡类APP活跃次数的变异系数', 
  `ft_app_act_30d_credit_card_times_m_rate` decimal(38,8) COMMENT '30天信用卡类APP活跃次数的异动率', 
  `ft_app_act_30d_debit_credit_cnt` decimal(38,8) COMMENT '近30天借贷类别的APP活跃个数', 
  `ft_app_act_30d_debit_credit_cnt_avg` decimal(38,8) COMMENT '近三个月每30天借贷类APP活跃的平均个数', 
  `ft_app_act_30d_debit_credit_cnt_change` decimal(38,8) COMMENT '近三月每30天借贷类APP活跃个数的趋势状态类别', 
  `ft_app_act_30d_debit_credit_cnt_change_status` decimal(38,8) COMMENT '近三月每30天借贷类APP活跃个数的变化状态(趋势因子)', 
  `ft_app_act_30d_debit_credit_cnt_cv` decimal(38,8) COMMENT '近三月30天借贷类APP活跃个数的变异系数', 
  `ft_app_act_30d_debit_credit_cnt_diff_m_llm` decimal(38,8) COMMENT '当前月30天借贷类APP活跃个数与上上月30天借贷类APP活跃个数的差异值', 
  `ft_app_act_30d_debit_credit_cnt_diff_m_lm` decimal(38,8) COMMENT '当前月30天借贷类APP活跃个数与上月30天借贷类APP活跃个数的差异值', 
  `ft_app_act_30d_debit_credit_cnt_m_rate` decimal(38,8) COMMENT '30天借贷类APP活跃个数的异动率', 
  `ft_app_act_30d_debit_credit_cnt_std` decimal(38,8) COMMENT '近三个月每30天借贷类APP活跃个数的标准差', 
  `ft_app_act_30d_debit_credit_days` decimal(38,8) COMMENT '近30天借贷类别的APP活跃天数', 
  `ft_app_act_30d_debit_credit_days_avg` decimal(38,8) COMMENT '近三个月每30天借贷类APP活跃的平均天数', 
  `ft_app_act_30d_debit_credit_days_change` decimal(38,8) COMMENT '近三月每30天借贷类APP活跃天数的趋势状态类别', 
  `ft_app_act_30d_debit_credit_days_change_status` decimal(38,8) COMMENT '近三月每30天借贷类APP活跃天数的变化状态(趋势因子)', 
  `ft_app_act_30d_debit_credit_days_cv` decimal(38,8) COMMENT '近三月30天借贷类APP活跃天数的变异系数', 
  `ft_app_act_30d_debit_credit_days_diff_m_llm` decimal(38,8) COMMENT '当前月30天借贷类APP活跃天数与上上月30天借贷类APP活跃天数的差异值', 
  `ft_app_act_30d_debit_credit_days_diff_m_lm` decimal(38,8) COMMENT '当前月30天借贷类APP活跃天数与上月30天借贷类APP活跃天数的差异值', 
  `ft_app_act_30d_debit_credit_days_m_rate` decimal(38,8) COMMENT '30天借贷类APP活跃天数的异动率', 
  `ft_app_act_30d_debit_credit_days_std` decimal(38,8) COMMENT '近三个月每30天借贷类APP活跃天数的标准差', 
  `ft_app_act_30d_debit_credit_times` decimal(38,8) COMMENT '近30天借贷类别的APP活跃次数', 
  `ft_app_act_30d_debit_credit_times_avg` decimal(38,8) COMMENT '近三个月每30天借贷类APP活跃的平均次数', 
  `ft_app_act_30d_debit_credit_times_change` decimal(38,8) COMMENT '近三月每30天借贷类APP活跃次数的趋势状态类别', 
  `ft_app_act_30d_debit_credit_times_change_status` decimal(38,8) COMMENT '近三月每30天借贷类APP活跃次数的变化状态(趋势因子)', 
  `ft_app_act_30d_debit_credit_times_cv` decimal(38,8) COMMENT '近三月30天借贷类APP活跃次数的变异系数', 
  `ft_app_act_30d_debit_credit_times_diff_m_llm` decimal(38,8) COMMENT '当前月30天借贷类APP活跃次数与上上月30天借贷类APP活跃次数的差异值', 
  `ft_app_act_30d_debit_credit_times_diff_m_lm` decimal(38,8) COMMENT '当前月30天借贷类APP活跃次数与上月30天借贷类APP活跃次数的差异值', 
  `ft_app_act_30d_debit_credit_times_m_rate` decimal(38,8) COMMENT '30天借贷类APP活跃次数的异动率', 
  `ft_app_act_30d_debit_credit_times_std` decimal(38,8) COMMENT '近三个月每30天借贷类APP活跃次数的标准差', 
  `ft_app_act_30d_discounts_cnt` decimal(38,8) COMMENT '近30天优惠类别的APP活跃个数', 
  `ft_app_act_30d_discounts_cnt_m_rate` decimal(38,8) COMMENT '30天优惠类APP活跃个数的异动率', 
  `ft_app_act_30d_discounts_days` decimal(38,8) COMMENT '近30天优惠类别的APP活跃天数', 
  `ft_app_act_30d_discounts_days_m_rate` decimal(38,8) COMMENT '30天优惠类APP活跃天数的异动率', 
  `ft_app_act_30d_discounts_days_std` decimal(38,8) COMMENT '近三个月每30天优惠类APP活跃天数的标准差', 
  `ft_app_act_30d_discounts_times` decimal(38,8) COMMENT '近30天优惠类别的APP活跃次数', 
  `ft_app_act_30d_discounts_times_cv` decimal(38,8) COMMENT '近三月30天优惠类APP活跃次数的变异系数', 
  `ft_app_act_30d_discounts_times_diff_m_lm` decimal(38,8) COMMENT '当前月30天优惠类APP活跃次数与上月30天优惠类APP活跃次数的差异值', 
  `ft_app_act_30d_discounts_times_m_rate` decimal(38,8) COMMENT '30天优惠类APP活跃次数的异动率', 
  `ft_app_act_30d_examination_cnt` decimal(38,8) COMMENT '近30天考试学习类别的APP活跃个数', 
  `ft_app_act_30d_examination_cnt_m_rate` decimal(38,8) COMMENT '30天考试学习类APP活跃个数的异动率', 
  `ft_app_act_30d_examination_cnt_std` decimal(38,8) COMMENT '近三个月每30天考试学习类APP活跃个数的标准差', 
  `ft_app_act_30d_examination_days` decimal(38,8) COMMENT '近30天考试学习类别的APP活跃天数', 
  `ft_app_act_30d_examination_times` decimal(38,8) COMMENT '近30天考试学习类别的APP活跃次数', 
  `ft_app_act_30d_finance_cnt` decimal(38,8) COMMENT '近30天金融类别的APP活跃个数', 
  `ft_app_act_30d_finance_cnt_avg` decimal(38,8) COMMENT '近三个月每30天金融类APP活跃的平均个数', 
  `ft_app_act_30d_finance_cnt_change` decimal(38,8) COMMENT '近三月每30天金融类APP活跃个数的趋势状态类别', 
  `ft_app_act_30d_finance_cnt_change_status` decimal(38,8) COMMENT '近三月每30天金融类APP活跃个数的变化状态(趋势因子)', 
  `ft_app_act_30d_finance_cnt_cv` decimal(38,8) COMMENT '近三月30天金融类APP活跃个数的变异系数', 
  `ft_app_act_30d_finance_cnt_diff_m_llm` decimal(38,8) COMMENT '当前月30天金融类APP活跃个数与上上月30天金融类APP活跃个数的差异值', 
  `ft_app_act_30d_finance_cnt_diff_m_lm` decimal(38,8) COMMENT '当前月30天金融类APP活跃个数与上月30天金融类APP活跃个数的差异值', 
  `ft_app_act_30d_finance_cnt_m_rate` decimal(38,8) COMMENT '30天金融类APP活跃个数的异动率', 
  `ft_app_act_30d_finance_cnt_std` decimal(38,8) COMMENT '近三个月每30天金融类APP活跃个数的标准差', 
  `ft_app_act_30d_finance_days` decimal(38,8) COMMENT '近30天金融类别的APP活跃天数', 
  `ft_app_act_30d_finance_days_avg` decimal(38,8) COMMENT '近三个月每30天金融类APP活跃的平均天数', 
  `ft_app_act_30d_finance_days_change` decimal(38,8) COMMENT '近三月每30天金融类APP活跃天数的趋势状态类别', 
  `ft_app_act_30d_finance_days_change_status` decimal(38,8) COMMENT '近三月每30天金融类APP活跃天数的变化状态(趋势因子)', 
  `ft_app_act_30d_finance_days_cv` decimal(38,8) COMMENT '近三月30天金融类APP活跃天数的变异系数', 
  `ft_app_act_30d_finance_days_diff_m_llm` decimal(38,8) COMMENT '当前月30天金融类APP活跃天数与上上月30天金融类APP活跃天数的差异值', 
  `ft_app_act_30d_finance_days_diff_m_lm` decimal(38,8) COMMENT '当前月30天金融类APP活跃天数与上月30天金融类APP活跃天数的差异值', 
  `ft_app_act_30d_finance_days_m_rate` decimal(38,8) COMMENT '30天金融类APP活跃天数的异动率', 
  `ft_app_act_30d_finance_days_std` decimal(38,8) COMMENT '近三个月每30天金融类APP活跃天数的标准差', 
  `ft_app_act_30d_finance_times` decimal(38,8) COMMENT '近30天金融类别的APP活跃次数', 
  `ft_app_act_30d_finance_times_avg` decimal(38,8) COMMENT '近三个月每30天金融类APP活跃的平均次数', 
  `ft_app_act_30d_finance_times_change` decimal(38,8) COMMENT '近三月每30天金融类APP活跃次数的趋势状态类别', 
  `ft_app_act_30d_finance_times_change_status` decimal(38,8) COMMENT '近三月每30天金融类APP活跃次数的变化状态(趋势因子)', 
  `ft_app_act_30d_finance_times_cv` decimal(38,8) COMMENT '近三月30天金融类APP活跃次数的变异系数', 
  `ft_app_act_30d_finance_times_diff_m_llm` decimal(38,8) COMMENT '当前月30天金融类APP活跃次数与上上月30天金融类APP活跃次数的差异值', 
  `ft_app_act_30d_finance_times_diff_m_lm` decimal(38,8) COMMENT '当前月30天金融类APP活跃次数与上月30天金融类APP活跃次数的差异值', 
  `ft_app_act_30d_finance_times_m_rate` decimal(38,8) COMMENT '30天金融类APP活跃次数的异动率', 
  `ft_app_act_30d_finance_times_std` decimal(38,8) COMMENT '近三个月每30天金融类APP活跃次数的标准差', 
  `ft_app_act_30d_fitness_cnt` decimal(38,8) COMMENT '近30天健康运动类别的APP活跃个数', 
  `ft_app_act_30d_fitness_cnt_diff_m_llm` decimal(38,8) COMMENT '当前月30天健康运动类APP活跃个数与上上月30天健康运动类APP活跃个数的差异值', 
  `ft_app_act_30d_fitness_cnt_m_rate` decimal(38,8) COMMENT '30天健康运动类APP活跃个数的异动率', 
  `ft_app_act_30d_fitness_days` decimal(38,8) COMMENT '近30天健康运动类别的APP活跃天数', 
  `ft_app_act_30d_fitness_times` decimal(38,8) COMMENT '近30天健康运动类别的APP活跃次数', 
  `ft_app_act_30d_fitness_times_avg` decimal(38,8) COMMENT '近三个月每30天健康运动类的APP活跃的平均次数', 
  `ft_app_act_30d_fitness_times_diff_m_llm` decimal(38,8) COMMENT '当前月30天健康运动类APP活跃次数与上上月30天健康运动类APP活跃次数的差异值', 
  `ft_app_act_30d_fitness_times_m_rate` decimal(38,8) COMMENT '30天健康运动类APP活跃次数的异动率', 
  `ft_app_act_30d_fitness_times_std` decimal(38,8) COMMENT '近三个月每30天健康运动类APP活跃次数的标准差', 
  `ft_app_act_30d_gamble_cnt` decimal(38,8) COMMENT '近30天博彩类别的APP活跃个数', 
  `ft_app_act_30d_gamble_days` decimal(38,8) COMMENT '近30天博彩类别的APP活跃天数', 
  `ft_app_act_30d_gamble_times` decimal(38,8) COMMENT '近30天博彩类别的APP活跃次数', 
  `ft_app_act_30d_game_cnt` decimal(38,8) COMMENT '近30天游戏类别的APP活跃个数', 
  `ft_app_act_30d_game_days` decimal(38,8) COMMENT '近30天游戏类别的APP活跃天数', 
  `ft_app_act_30d_game_days_avg` decimal(38,8) COMMENT '近三个月每30天游戏类的APP活跃的平均天数', 
  `ft_app_act_30d_game_times` decimal(38,8) COMMENT '近30天游戏类别的APP活跃次数', 
  `ft_app_act_30d_gpscheat_cnt` decimal(38,8) COMMENT '近30天虚拟定位类别的APP活跃个数', 
  `ft_app_act_30d_gpscheat_days` decimal(38,8) COMMENT '近30天虚拟定位类别的APP活跃天数', 
  `ft_app_act_30d_gpscheat_times` decimal(38,8) COMMENT '近30天虚拟定位类别的APP活跃次数', 
  `ft_app_act_30d_imei_alter_cnt` decimal(38,8) COMMENT '近30天IMEI修改类别的APP活跃个数', 
  `ft_app_act_30d_imei_alter_days` decimal(38,8) COMMENT '近30天IMEI修改类别的APP活跃天数', 
  `ft_app_act_30d_imei_alter_times` decimal(38,8) COMMENT '近30天IMEI修改类别的APP活跃次数', 
  `ft_app_act_30d_insurance_cnt` decimal(38,8) COMMENT '近30天保险类别的APP活跃个数', 
  `ft_app_act_30d_insurance_days` decimal(38,8) COMMENT '近30天保险类别的APP活跃天数', 
  `ft_app_act_30d_insurance_times` decimal(38,8) COMMENT '近30天保险类别的APP活跃次数', 
  `ft_app_act_30d_invest_cnt` decimal(38,8) COMMENT '近30天投资类别的APP活跃个数', 
  `ft_app_act_30d_invest_days` decimal(38,8) COMMENT '近30天投资类别的APP活跃天数', 
  `ft_app_act_30d_invest_times` decimal(38,8) COMMENT '近30天投资类别的APP活跃次数', 
  `ft_app_act_30d_life_casual_cnt` decimal(38,8) COMMENT '近30天生活休闲类别的APP活跃个数', 
  `ft_app_act_30d_life_casual_days` decimal(38,8) COMMENT '近30天生活休闲类别的APP活跃天数', 
  `ft_app_act_30d_life_casual_times` decimal(38,8) COMMENT '近30天生活休闲类别的APP活跃次数', 
  `ft_app_act_30d_live_cnt` decimal(38,8) COMMENT '近30天直播类别的APP活跃个数', 
  `ft_app_act_30d_live_days` decimal(38,8) COMMENT '近30天直播类别的APP活跃天数', 
  `ft_app_act_30d_live_times` decimal(38,8) COMMENT '近30天直播类别的APP活跃次数', 
  `ft_app_act_30d_lottery_cnt` decimal(38,8) COMMENT '近30天彩票类别的APP活跃个数', 
  `ft_app_act_30d_lottery_days` decimal(38,8) COMMENT '近30天彩票类别的APP活跃天数', 
  `ft_app_act_30d_lottery_times` decimal(38,8) COMMENT '近30天彩票类别的APP活跃次数', 
  `ft_app_act_30d_malicious_cnt` decimal(38,8) COMMENT '近30天恶意呼叫类别的APP活跃个数', 
  `ft_app_act_30d_malicious_days` decimal(38,8) COMMENT '近30天恶意呼叫类别的APP活跃天数', 
  `ft_app_act_30d_malicious_times` decimal(38,8) COMMENT '近30天恶意呼叫类别的APP活跃次数', 
  `ft_app_act_30d_market_cnt` decimal(38,8) COMMENT '近30天商城类别的APP活跃个数', 
  `ft_app_act_30d_market_days` decimal(38,8) COMMENT '近30天商城类别的APP活跃天数', 
  `ft_app_act_30d_market_days_std` decimal(38,8) COMMENT '近三个月每30天商城类APP活跃天数的标准差', 
  `ft_app_act_30d_market_times` decimal(38,8) COMMENT '近30天商城类别的APP活跃次数', 
  `ft_app_act_30d_messaging_social_cnt` decimal(38,8) COMMENT '近30天通讯社交类别的APP活跃个数', 
  `ft_app_act_30d_messaging_social_cnt_diff_m_llm` decimal(38,8) COMMENT '当前月30天通讯社交类APP活跃个数与上上月30天通讯社交类APP活跃个数的差异值', 
  `ft_app_act_30d_messaging_social_cnt_diff_m_lm` decimal(38,8) COMMENT '当前月30天通讯社交类APP活跃个数与上月30天通讯社交类APP活跃个数的差异值', 
  `ft_app_act_30d_messaging_social_days` decimal(38,8) COMMENT '近30天通讯社交类别的APP活跃天数', 
  `ft_app_act_30d_messaging_social_times` decimal(38,8) COMMENT '近30天通讯社交类别的APP活跃次数', 
  `ft_app_act_30d_messaging_social_times_avg` decimal(38,8) COMMENT '近三个月每30天通讯社交类的APP活跃的平均次数', 
  `ft_app_act_30d_messaging_social_times_diff_m_llm` decimal(38,8) COMMENT '当前月30天通讯社交类APP活跃次数与上上月30天通讯社交类APP活跃次数的差异值', 
  `ft_app_act_30d_messaging_social_times_diff_m_lm` decimal(38,8) COMMENT '当前月30天通讯社交类APP活跃次数与上月30天通讯社交类APP活跃次数的差异值', 
  `ft_app_act_30d_messaging_social_times_std` decimal(38,8) COMMENT '近三个月每30天通讯社交类APP活跃次数的标准差', 
  `ft_app_act_30d_micro_loan_cnt` decimal(38,8) COMMENT '近30天小额贷款类别的APP活跃个数', 
  `ft_app_act_30d_micro_loan_cnt_avg` decimal(38,8) COMMENT '近三个月每30天小贷类APP活跃的平均个数', 
  `ft_app_act_30d_micro_loan_cnt_change` decimal(38,8) COMMENT '近三月每30天小贷类APP活跃个数的趋势状态类别', 
  `ft_app_act_30d_micro_loan_cnt_change_status` decimal(38,8) COMMENT '近三月每30天小贷类APP活跃个数的变化状态(趋势因子)', 
  `ft_app_act_30d_micro_loan_cnt_cv` decimal(38,8) COMMENT '近三月30天小贷类APP活跃个数的变异系数', 
  `ft_app_act_30d_micro_loan_cnt_diff_m_llm` decimal(38,8) COMMENT '当前月30天小贷类APP活跃个数与上上月30天小贷类APP活跃个数的差异值', 
  `ft_app_act_30d_micro_loan_cnt_diff_m_lm` decimal(38,8) COMMENT '当前月30天小贷类APP活跃个数与上月30天小贷类APP活跃个数的差异值', 
  `ft_app_act_30d_micro_loan_cnt_m_rate` decimal(38,8) COMMENT '30天小贷类APP活跃个数的异动率', 
  `ft_app_act_30d_micro_loan_cnt_std` decimal(38,8) COMMENT '近三个月每30天小贷类APP活跃个数的标准差', 
  `ft_app_act_30d_micro_loan_days` decimal(38,8) COMMENT '近30天小额贷款类别的APP活跃天数', 
  `ft_app_act_30d_micro_loan_days_avg` decimal(38,8) COMMENT '近三个月每30天小贷类APP活跃的平均天数', 
  `ft_app_act_30d_micro_loan_days_change` decimal(38,8) COMMENT '近三月每30天小贷类APP活跃天数的趋势状态类别', 
  `ft_app_act_30d_micro_loan_days_change_status` decimal(38,8) COMMENT '近三月每30天小贷类APP活跃天数的变化状态(趋势因子)', 
  `ft_app_act_30d_micro_loan_days_cv` decimal(38,8) COMMENT '近三月30天小贷类APP活跃天数的变异系数', 
  `ft_app_act_30d_micro_loan_days_diff_m_llm` decimal(38,8) COMMENT '当前月30天小贷类APP活跃天数与上上月30天小贷类APP活跃天数的差异值', 
  `ft_app_act_30d_micro_loan_days_diff_m_lm` decimal(38,8) COMMENT '当前月30天小贷类APP活跃天数与上月30天小贷类APP活跃天数的差异值', 
  `ft_app_act_30d_micro_loan_days_m_rate` decimal(38,8) COMMENT '30天小贷类APP活跃天数的异动率', 
  `ft_app_act_30d_micro_loan_days_std` decimal(38,8) COMMENT '近三个月每30天小贷类APP活跃天数的标准差', 
  `ft_app_act_30d_micro_loan_times` decimal(38,8) COMMENT '近30天小额贷款类别的APP活跃次数', 
  `ft_app_act_30d_micro_loan_times_avg` decimal(38,8) COMMENT '近三个月每30天小贷类APP活跃的平均次数', 
  `ft_app_act_30d_micro_loan_times_change` decimal(38,8) COMMENT '近三月每30天小贷类APP活跃次数的趋势状态类别', 
  `ft_app_act_30d_micro_loan_times_change_status` decimal(38,8) COMMENT '近三月每30天小贷类APP活跃次数的变化状态(趋势因子)', 
  `ft_app_act_30d_micro_loan_times_cv` decimal(38,8) COMMENT '近三月30天小贷类APP活跃次数的变异系数', 
  `ft_app_act_30d_micro_loan_times_diff_m_llm` decimal(38,8) COMMENT '当前月30天小贷类APP活跃次数与上上月30天小贷类APP活跃次数的差异值', 
  `ft_app_act_30d_micro_loan_times_diff_m_lm` decimal(38,8) COMMENT '当前月30天小贷类APP活跃次数与上月30天小贷类APP活跃次数的差异值', 
  `ft_app_act_30d_micro_loan_times_m_rate` decimal(38,8) COMMENT '30天小贷类APP活跃次数的异动率', 
  `ft_app_act_30d_micro_loan_times_std` decimal(38,8) COMMENT '近三个月每30天小贷类APP活跃次数的标准差', 
  `ft_app_act_30d_money_management_cnt` decimal(38,8) COMMENT '近30天理财类别的APP活跃个数', 
  `ft_app_act_30d_money_management_days` decimal(38,8) COMMENT '近30天理财类别的APP活跃天数', 
  `ft_app_act_30d_money_management_times` decimal(38,8) COMMENT '近30天理财类别的APP活跃次数', 
  `ft_app_act_30d_news_reading_cnt` decimal(38,8) COMMENT '近30天新闻阅读类别的APP活跃个数', 
  `ft_app_act_30d_news_reading_days` decimal(38,8) COMMENT '近30天新闻阅读类别的APP活跃天数', 
  `ft_app_act_30d_news_reading_days_diff_m_lm` decimal(38,8) COMMENT '当前月30天新闻阅读类APP活跃天数与上月30天新闻阅读类APP活跃天数的差异值', 
  `ft_app_act_30d_news_reading_times` decimal(38,8) COMMENT '近30天新闻阅读类别的APP活跃次数', 
  `ft_app_act_30d_office_business_cnt` decimal(38,8) COMMENT '近30天办公商务类别的APP活跃个数', 
  `ft_app_act_30d_office_business_cnt_avg` decimal(38,8) COMMENT '近三个月每30天办公商务类的APP活跃的平均个数', 
  `ft_app_act_30d_office_business_days` decimal(38,8) COMMENT '近30天办公商务类别的APP活跃天数', 
  `ft_app_act_30d_office_business_days_cv` decimal(38,8) COMMENT '近三月30天办公商务类APP活跃天数的变异系数', 
  `ft_app_act_30d_office_business_days_m_rate` decimal(38,8) COMMENT '30天办公商务类APP活跃天数的异动率', 
  `ft_app_act_30d_office_business_times` decimal(38,8) COMMENT '近30天办公商务类别的APP活跃次数', 
  `ft_app_act_30d_online_gamble_cnt` decimal(38,8) COMMENT '近30天线上博彩类别的APP活跃个数', 
  `ft_app_act_30d_online_gamble_days` decimal(38,8) COMMENT '近30天线上博彩类别的APP活跃天数', 
  `ft_app_act_30d_online_gamble_times` decimal(38,8) COMMENT '近30天线上博彩类别的APP活跃次数', 
  `ft_app_act_30d_online_shopping_cnt` decimal(38,8) COMMENT '近30天网上购物类别的APP活跃个数', 
  `ft_app_act_30d_online_shopping_cnt_diff_m_llm` decimal(38,8) COMMENT '当前月30天网上购物类APP活跃个数与上上月30天网上购物类APP活跃个数的差异值', 
  `ft_app_act_30d_online_shopping_cnt_diff_m_lm` decimal(38,8) COMMENT '当前月30天网上购物类APP活跃个数与上月30天网上购物类APP活跃个数的差异值', 
  `ft_app_act_30d_online_shopping_cnt_m_rate` decimal(38,8) COMMENT '30天网上购物类APP活跃个数的异动率', 
  `ft_app_act_30d_online_shopping_days` decimal(38,8) COMMENT '近30天网上购物类别的APP活跃天数', 
  `ft_app_act_30d_online_shopping_days_m_rate` decimal(38,8) COMMENT '30天网上购物类APP活跃天数的异动率', 
  `ft_app_act_30d_online_shopping_days_std` decimal(38,8) COMMENT '近三个月每30天网上购物类APP活跃天数的标准差', 
  `ft_app_act_30d_online_shopping_times` decimal(38,8) COMMENT '近30天网上购物类别的APP活跃次数', 
  `ft_app_act_30d_payment_cnt` decimal(38,8) COMMENT '近30天支付类别的APP活跃个数', 
  `ft_app_act_30d_payment_cnt_m_rate` decimal(38,8) COMMENT '30天支付类APP活跃个数的异动率', 
  `ft_app_act_30d_payment_days` decimal(38,8) COMMENT '近30天支付类别的APP活跃天数', 
  `ft_app_act_30d_payment_days_diff_m_lm` decimal(38,8) COMMENT '当前月30天支付类APP活跃天数与上月30天支付类APP活跃天数的差异值', 
  `ft_app_act_30d_payment_days_m_rate` decimal(38,8) COMMENT '30天支付类APP活跃天数的异动率', 
  `ft_app_act_30d_payment_times` decimal(38,8) COMMENT '近30天支付类别的APP活跃次数', 
  `ft_app_act_30d_photo_cnt` decimal(38,8) COMMENT '近30天摄影图像类别的APP活跃个数', 
  `ft_app_act_30d_photo_cnt_m_rate` decimal(38,8) COMMENT '30天摄影图像类APP活跃个数的异动率', 
  `ft_app_act_30d_photo_days` decimal(38,8) COMMENT '近30天摄影图像类别的APP活跃天数', 
  `ft_app_act_30d_photo_times` decimal(38,8) COMMENT '近30天摄影图像类别的APP活跃次数', 
  `ft_app_act_30d_photo_times_diff_m_llm` decimal(38,8) COMMENT '当前月30天摄影图像类APP活跃次数与上上月30天摄影图像类APP活跃次数的差异值', 
  `ft_app_act_30d_risk_cnt` decimal(38,8) COMMENT '近30天风险类别的APP活跃个数', 
  `ft_app_act_30d_risk_days` decimal(38,8) COMMENT '近30天风险类别的APP活跃天数', 
  `ft_app_act_30d_risk_times` decimal(38,8) COMMENT '近30天风险类别的APP活跃次数', 
  `ft_app_act_30d_short_video_cnt` decimal(38,8) COMMENT '近30天短视频类别的APP活跃个数', 
  `ft_app_act_30d_short_video_cnt_m_rate` decimal(38,8) COMMENT '30天短视频类APP活跃个数的异动率', 
  `ft_app_act_30d_short_video_days` decimal(38,8) COMMENT '近30天短视频类别的APP活跃天数', 
  `ft_app_act_30d_short_video_times` decimal(38,8) COMMENT '近30天短视频类别的APP活跃次数', 
  `ft_app_act_30d_short_video_times_diff_m_llm` decimal(38,8) COMMENT '当前月30天短视频类APP活跃次数与上上月30天短视频类APP活跃次数的差异值', 
  `ft_app_act_30d_simulator_cnt` decimal(38,8) COMMENT '近30天模拟器类别的APP活跃个数', 
  `ft_app_act_30d_simulator_days` decimal(38,8) COMMENT '近30天模拟器类别的APP活跃天数', 
  `ft_app_act_30d_simulator_times` decimal(38,8) COMMENT '近30天模拟器类别的APP活跃次数', 
  `ft_app_act_30d_tally_cnt` decimal(38,8) COMMENT '近30天记账类别的APP活跃个数', 
  `ft_app_act_30d_tally_days` decimal(38,8) COMMENT '近30天记账类别的APP活跃天数', 
  `ft_app_act_30d_tally_times` decimal(38,8) COMMENT '近30天记账类别的APP活跃次数', 
  `ft_app_act_30d_travel_cnt` decimal(38,8) COMMENT '近30天旅游出行类别的APP活跃个数', 
  `ft_app_act_30d_travel_cnt_avg` decimal(38,8) COMMENT '近三个月每30天旅游出行类的APP活跃的平均个数', 
  `ft_app_act_30d_travel_cnt_m_rate` decimal(38,8) COMMENT '30天旅游出行类APP活跃个数的异动率', 
  `ft_app_act_30d_travel_days` decimal(38,8) COMMENT '近30天旅游出行类别的APP活跃天数', 
  `ft_app_act_30d_travel_days_diff_m_lm` decimal(38,8) COMMENT '当前月30天旅游出行类APP活跃天数与上月30天旅游出行类APP活跃天数的差异值', 
  `ft_app_act_30d_travel_days_std` decimal(38,8) COMMENT '近三个月每30天旅游出行类APP活跃天数的标准差', 
  `ft_app_act_30d_travel_times` decimal(38,8) COMMENT '近30天旅游出行类别的APP活跃次数', 
  `ft_app_act_30d_video_cnt` decimal(38,8) COMMENT '近30天影音播放类别的APP活跃个数', 
  `ft_app_act_30d_video_days` decimal(38,8) COMMENT '近30天影音播放类别的APP活跃天数', 
  `ft_app_act_30d_video_times` decimal(38,8) COMMENT '近30天影音播放类别的APP活跃次数', 
  `ft_app_act_4week_camera_days_rate` decimal(38,8) COMMENT '近4周相机类app活跃天数占比', 
  `ft_app_act_4week_chat_cnt_m_rate` decimal(38,8) COMMENT '近4周活跃聊天类app的异动率', 
  `ft_app_act_4week_chat_times_rate` decimal(38,8) COMMENT '近4周聊天类app活跃次数占比', 
  `ft_app_act_4week_examination_cnt_cv` decimal(38,8) COMMENT '近4周每周活跃考试学习类app的变异系数', 
  `ft_app_act_4week_flying_shotting_valid_cnt` decimal(38,8) COMMENT '近4周飞行射击类app有效活跃个数', 
  `ft_app_act_4week_flying_shotting_valid_times_rate` decimal(38,8) COMMENT '近4周飞行射击类app有效活跃次数占比', 
  `ft_app_act_4week_game_cnt_cv` decimal(38,8) COMMENT '近4周每周活跃游戏类app的变异系数', 
  `ft_app_act_4week_game_times_rate` decimal(38,8) COMMENT '近4周游戏类app活跃次数占比', 
  `ft_app_act_4week_input_tool_valid_times_rate` decimal(38,8) COMMENT '近4周输入法类app有效活跃次数占比', 
  `ft_app_act_4week_life_casual_cnt_rate` decimal(38,8) COMMENT '近4周生活休闲类app活跃个数占比', 
  `ft_app_act_4week_life_casual_top20_rate` decimal(38,8) COMMENT '近4周生活休闲类活跃app在大盘生活休闲类活跃top20中的比例', 
  `ft_app_act_4week_live_cnt_m_rate` decimal(38,8) COMMENT '近4周活跃直播类app的异动率', 
  `ft_app_act_4week_market_cnt_cv` decimal(38,8) COMMENT '近4周每周活跃商城类app的变异系数', 
  `ft_app_act_4week_most_active_karaoke` decimal(38,8) COMMENT '近4周最活跃的app类别是K歌类', 
  `ft_app_act_4week_most_active_single_camera` decimal(38,8) COMMENT '近4周最活跃的单app类别是相机类', 
  `ft_app_act_4week_most_active_single_short_video` decimal(38,8) COMMENT '近4周最活跃的单app类别是短视频类', 
  `ft_app_act_4week_music_cnt_cv` decimal(38,8) COMMENT '近4周每周活跃音乐类app的变异系数', 
  `ft_app_act_4week_music_times` decimal(38,8) COMMENT '近4周音乐类app活跃次数', 
  `ft_app_act_4week_music_times_rate` decimal(38,8) COMMENT '近4周音乐类app活跃次数占比', 
  `ft_app_act_4week_music_top20_cnt` decimal(38,8) COMMENT '近4周音乐类活跃app在大盘音乐类活跃top20中的数量', 
  `ft_app_act_4week_online_shopping_valid_cnt_rate` decimal(38,8) COMMENT '近4周网上购物类app有效活跃个数占比', 
  `ft_app_act_4week_optimization_times_rate` decimal(38,8) COMMENT '近4周优化类app活跃次数占比', 
  `ft_app_act_4week_phone_beautify_cnt_cv` decimal(38,8) COMMENT '近4周每周活跃手机美化类app的变异系数', 
  `ft_app_act_4week_phone_beautify_cnt_m_rate` decimal(38,8) COMMENT '近4周活跃手机美化类app的异动率', 
  `ft_app_act_4week_phone_beautify_valid_cnt` decimal(38,8) COMMENT '近4周手机美化类app有效活跃个数', 
  `ft_app_act_4week_phone_beautify_valid_times` decimal(38,8) COMMENT '近4周手机美化类app有效活跃次数', 
  `ft_app_act_4week_phone_beautify_valid_times_rate` decimal(38,8) COMMENT '近4周手机美化类app有效活跃次数占比', 
  `ft_app_act_4week_ringtone_cnt_cv` decimal(38,8) COMMENT '近4周每周活跃铃声类app的变异系数', 
  `ft_app_act_4week_short_video_cnt_m_rate` decimal(38,8) COMMENT '近4周活跃短视频类app的异动率', 
  `ft_app_act_4week_system_cnt_m_rate` decimal(38,8) COMMENT '近4周活跃系统工具类app的异动率', 
  `ft_app_act_4week_tally_cnt_cv` decimal(38,8) COMMENT '近4周每周活跃记账类app的变异系数', 
  `ft_app_act_4week_tally_cnt_m_rate` decimal(38,8) COMMENT '近4周活跃记账类app的异动率', 
  `ft_app_act_4week_top50_rate` decimal(38,8) COMMENT '近4周活跃app在大盘活跃top50中的比例', 
  `ft_app_act_4week_translation_cnt_m_rate` decimal(38,8) COMMENT '近4周活跃翻译类app的异动率', 
  `ft_app_act_4week_translation_valid_cnt` decimal(38,8) COMMENT '近4周翻译类app有效活跃个数', 
  `ft_app_act_4week_translation_valid_times` decimal(38,8) COMMENT '近4周翻译类app有效活跃次数', 
  `ft_app_act_4week_translation_valid_times_rate` decimal(38,8) COMMENT '近4周翻译类app有效活跃次数占比', 
  `ft_app_act_4week_travel_cnt_rate` decimal(38,8) COMMENT '近4周旅游出行类app活跃个数占比', 
  `ft_app_act_4week_video_cnt_rate` decimal(38,8) COMMENT '近4周影音播放类app活跃个数占比', 
  `ft_app_act_4week_video_v_cnt_std` decimal(38,8) COMMENT '近4周每周活跃视频类app的标准差', 
  `ft_app_act_4week_video_v_cnt_trend_status` decimal(38,8) COMMENT '近4周每周活跃视频类app的趋势类别', 
  `ft_app_act_4week_video_v_days` decimal(38,8) COMMENT '近4周视频类app活跃天数', 
  `ft_app_act_4week_video_v_days_rate` decimal(38,8) COMMENT '近4周视频类app活跃天数占比', 
  `ft_app_act_4week_wallpaper_valid_cnt_rate` decimal(38,8) COMMENT '近4周壁纸类app有效活跃个数占比', 
  `ft_app_act_4week_wifi_cnt_change_status` decimal(38,8) COMMENT '用户近4周每7天WiFi类app活跃个数的变化状态(趋势因子)', 
  `ft_app_act_6m_financialtransactions_cnt` decimal(38,8) COMMENT '过去6个月金融交易类App活跃个数', 
  `ft_app_act_8week_chat_cnt_std` decimal(38,8) COMMENT '近8周每周活跃聊天类app的标准差', 
  `ft_app_act_8week_comprehensive_loan_cnt_cv` decimal(38,8) COMMENT '近8周每周活跃综合借贷类app的变异系数', 
  `ft_app_act_8week_comprehensive_loan_cnt_m_rate` decimal(38,8) COMMENT '近8周活跃综合借贷类app的异动率', 
  `ft_app_act_8week_comprehensive_loan_cnt_rate` decimal(38,8) COMMENT '近8周综合借贷类app活跃个数占比', 
  `ft_app_act_8week_credit_card_valid_times` decimal(38,8) COMMENT '近8周信用卡类app有效活跃次数', 
  `ft_app_act_8week_credit_card_valid_times_rate` decimal(38,8) COMMENT '近8周信用卡类app有效活跃次数占比', 
  `ft_app_act_8week_flying_shotting_cnt_cv` decimal(38,8) COMMENT '近8周每周活跃飞行射击类app的变异系数', 
  `ft_app_act_8week_installment_loan_times_rate` decimal(38,8) COMMENT '近8周分期贷类app活跃次数占比', 
  `ft_app_act_8week_market_top20_rate` decimal(38,8) COMMENT '近8周商城类活跃app在大盘商城类活跃top20中的比例', 
  `ft_app_act_8week_marriage_cnt_cv` decimal(38,8) COMMENT '近8周每周活跃婚恋类app的变异系数', 
  `ft_app_act_8week_marriage_cnt_m_rate` decimal(38,8) COMMENT '近8周活跃婚恋类app的异动率', 
  `ft_app_act_8week_marriage_days` decimal(38,8) COMMENT '近8周婚恋类app活跃天数', 
  `ft_app_act_8week_marriage_valid_times` decimal(38,8) COMMENT '近8周婚恋类app有效活跃次数', 
  `ft_app_act_8week_micro_loan_cnt_rate` decimal(38,8) COMMENT '近8周小额贷款类app活跃个数占比', 
  `ft_app_act_8week_micro_loan_top20_rate` decimal(38,8) COMMENT '近8周小额贷款类活跃app在大盘小额贷款类活跃top20中的比例', 
  `ft_app_act_8week_most_active_auxiliary_tools` decimal(38,8) COMMENT '近8周最活跃的app类别是辅助工具类', 
  `ft_app_act_8week_news_cnt` decimal(38,8) COMMENT '近8周新闻资讯类app活跃个数', 
  `ft_app_act_8week_news_reading_cnt_cv` decimal(38,8) COMMENT '近8周每周活跃新闻阅读类app的变异系数', 
  `ft_app_act_8week_news_reading_cnt_rate` decimal(38,8) COMMENT '近8周新闻阅读类app活跃个数占比', 
  `ft_app_act_8week_office_business_cnt_rate` decimal(38,8) COMMENT '近8周办公商务类app活跃个数占比', 
  `ft_app_act_8week_payment_cnt_rate` decimal(38,8) COMMENT '近8周支付类app活跃个数占比', 
  `ft_app_act_8week_poker_chess_top20_cnt` decimal(38,8) COMMENT '近8周扑克棋牌类活跃app在大盘扑克棋牌类活跃top20中的数量', 
  `ft_app_act_8week_safety_cnt_m_rate` decimal(38,8) COMMENT '近8周活跃安全类app的异动率', 
  `ft_app_act_8week_safety_cnt_rate` decimal(38,8) COMMENT '近8周安全类app活跃个数占比', 
  `ft_app_act_8week_short_video_valid_times_rate` decimal(38,8) COMMENT '近8周短视频类app有效活跃次数占比', 
  `ft_app_act_8week_shortterm_loan_cnt_rate` decimal(38,8) COMMENT '近8周超小额类app活跃个数占比', 
  `ft_app_act_8week_top50_rate` decimal(38,8) COMMENT '近8周活跃app在大盘活跃top50中的比例', 
  `ft_app_act_8week_vehicle_cnt_cv` decimal(38,8) COMMENT '近8周每周活跃汽车类app的变异系数', 
  `ft_app_act_8week_wifi_cnt_rate` decimal(38,8) COMMENT '近8周WiFi类app活跃个数占比', 
  `ft_app_act_action_adventure_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周动作冒险类app活跃个数与上上周动作冒险类app活跃个数的差异值', 
  `ft_app_act_basketball_soccer_lottery_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周足篮彩类app活跃个数与上上周足篮彩类app活跃个数的差异值', 
  `ft_app_act_child_rearing_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周育儿亲子类app活跃个数与上上周育儿亲子类app活跃个数的差异值', 
  `ft_app_act_children_games_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周玩游戏类app活跃个数与上上周玩游戏类app活跃个数的差异值', 
  `ft_app_act_cloud_storage_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周云盘存储类app活跃个数与上上周云盘存储类app活跃个数的差异值', 
  `ft_app_act_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周app活跃个数与上上周app活跃个数的差异值', 
  `ft_app_act_comprehensive_loan_cnt_diff_w_lllw` decimal(38,8) COMMENT '当前周综合借贷类app活跃个数与上上上周综合借贷类app活跃个数的差异值', 
  `ft_app_act_comprehensive_loan_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周综合借贷类app活跃个数与上上周综合借贷类app活跃个数的差异值', 
  `ft_app_act_comprehensive_loan_cnt_diff_w_lw` decimal(38,8) COMMENT '当前周综合借贷类app活跃个数与上周综合借贷类app活跃个数的差异值', 
  `ft_app_act_comprehensive_lottery_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周综合彩票平台类app活跃个数与上上周综合彩票平台类app活跃个数的差异值', 
  `ft_app_act_delivery_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周派送员类app活跃个数与上上周派送员类app活跃个数的差异值', 
  `ft_app_act_double_color_ball_lottery_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周双色球类app活跃个数与上上周双色球类app活跃个数的差异值', 
  `ft_app_act_driving_test_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周驾考类app活跃个数与上上周驾考类app活跃个数的差异值', 
  `ft_app_act_english_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周英语类app活跃个数与上上周英语类app活跃个数的差异值', 
  `ft_app_act_file_mgmt_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周文件管理类app活跃个数与上上周文件管理类app活跃个数的差异值', 
  `ft_app_act_gamble_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周博彩类app活跃个数与上上周博彩类app活跃个数的差异值', 
  `ft_app_act_globel_shopping_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周全球导购类app活跃个数与上上周全球导购类app活跃个数的差异值', 
  `ft_app_act_health_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周养生类app活跃个数与上上周养生类app活跃个数的差异值', 
  `ft_app_act_input_tool_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周输入法类app活跃个数与上上周输入法类app活跃个数的差异值', 
  `ft_app_act_insurance_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周保险类app活跃个数与上上周保险类app活跃个数的差异值', 
  `ft_app_act_joint_stock_bank_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周股份制银行类app活跃个数与上上周股份制银行类app活跃个数的差异值', 
  `ft_app_act_karaoke_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周K歌类app活跃个数与上上周K歌类app活跃个数的差异值', 
  `ft_app_act_leisure_puzzle_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周休闲益智类app活跃个数与上上周休闲益智类app活跃个数的差异值', 
  `ft_app_act_life_casual_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周生活休闲类app活跃个数与上上周生活休闲类app活跃个数的差异值', 
  `ft_app_act_lite_tool_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周小工具类app活跃个数与上上周小工具类app活跃个数的差异值', 
  `ft_app_act_lock_screen_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周锁屏类app活跃个数与上上周锁屏类app活跃个数的差异值', 
  `ft_app_act_lottery_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周彩票类app活跃个数与上上周彩票类app活跃个数的差异值', 
  `ft_app_act_mailbox_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周邮箱类app活跃个数与上上周邮箱类app活跃个数的差异值', 
  `ft_app_act_market_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周商城类app活跃个数与上上周商城类app活跃个数的差异值', 
  `ft_app_act_medical_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周医疗类app活跃个数与上上周医疗类app活跃个数的差异值', 
  `ft_app_act_money_management_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周理财类app活跃个数与上上周理财类app活跃个数的差异值', 
  `ft_app_act_nationalized_bank_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周国有银行类app活跃个数与上上周国有银行类app活跃个数的差异值', 
  `ft_app_act_notes_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周笔记类app活跃个数与上上周笔记类app活跃个数的差异值', 
  `ft_app_act_online_game_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周网络游戏类app活跃个数与上上周网络游戏类app活跃个数的差异值', 
  `ft_app_act_optimization_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周优化类app活跃个数与上上周优化类app活跃个数的差异值', 
  `ft_app_act_parkour_racing_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周跑酷竞速类app活跃个数与上上周跑酷竞速类app活跃个数的差异值', 
  `ft_app_act_payment_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周支付类app活跃个数与上上周支付类app活跃个数的差异值', 
  `ft_app_act_period_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周经期类app活跃个数与上上周经期类app活跃个数的差异值', 
  `ft_app_act_photo_album_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周相册类app活跃个数与上上周相册类app活跃个数的差异值', 
  `ft_app_act_photo_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周摄影图像类app活跃个数与上上周摄影图像类app活跃个数的差异值', 
  `ft_app_act_power_saving_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周省电类app活跃个数与上上周省电类app活跃个数的差异值', 
  `ft_app_act_pregnant_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周怀孕类app活跃个数与上上周怀孕类app活跃个数的差异值', 
  `ft_app_act_ringtone_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周铃声类app活跃个数与上上周铃声类app活跃个数的差异值', 
  `ft_app_act_rural_credit_cooperatives_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周农信、农商类app活跃个数与上上周农信、农商类app活跃个数的差异值', 
  `ft_app_act_shortterm_loan_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周超小额类app活跃个数与上上周超小额类app活跃个数的差异值', 
  `ft_app_act_subway_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周公交地铁类app活跃个数与上上周公交地铁类app活跃个数的差异值', 
  `ft_app_act_system_cnt_diff_w_lw` decimal(38,8) COMMENT '当前周系统工具类app活跃个数与上周系统工具类app活跃个数的差异值', 
  `ft_app_act_testing_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周考试类app活跃个数与上上周考试类app活跃个数的差异值', 
  `ft_app_act_theme_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周主题类app活跃个数与上上周主题类app活跃个数的差异值', 
  `ft_app_act_video_v_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周视频类app活跃个数与上上周视频类app活跃个数的差异值', 
  `ft_app_act_wallpaper_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周壁纸类app活跃个数与上上周壁纸类app活跃个数的差异值', 
  `ft_app_act_weight_loss_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周减肥健身类app活跃个数与上上周减肥健身类app活跃个数的差异值', 
  `ft_app_act_word_memorizing_cnt_diff_w_llw` decimal(38,8) COMMENT '当前周背单词类app活跃个数与上上周背单词类app活跃个数的差异值', 
  `ft_app_history_1m_accommodation_cnt` decimal(38,8) COMMENT '过去1个月住所类App历史全量个数', 
  `ft_app_history_1m_all_cnt` decimal(38,8) COMMENT '过去1个月所有类App历史全量个数', 
  `ft_app_history_1m_comprehensiveloan_cnt` decimal(38,8) COMMENT '过去1个月综合贷款类App历史全量个数', 
  `ft_app_history_1m_creditcard_cnt` decimal(38,8) COMMENT '过去1个月信用卡类App历史全量个数', 
  `ft_app_history_1m_examandstudy_cnt` decimal(38,8) COMMENT '过去1个月考试与学习类App历史全量个数', 
  `ft_app_history_1m_finance_cnt` decimal(38,8) COMMENT '过去1个月金融类App历史全量个数', 
  `ft_app_history_1m_financialtransactions_cnt` decimal(38,8) COMMENT '过去1个月金融交易类App历史全量个数', 
  `ft_app_history_1m_groupbuying_cnt` decimal(38,8) COMMENT '过去1个月团购类App历史全量个数', 
  `ft_app_history_1m_instalmentloan_cnt` decimal(38,8) COMMENT '过去1个月分期贷款类App历史全量个数', 
  `ft_app_history_1m_jointstockbank_cnt` decimal(38,8) COMMENT '过去1个月股份制银行类App历史全量个数', 
  `ft_app_history_1m_karaoke_cnt` decimal(38,8) COMMENT '过去1个月卡拉OK类App历史全量个数', 
  `ft_app_history_1m_leisuregame_cnt` decimal(38,8) COMMENT '过去1个月休闲游戏类App历史全量个数', 
  `ft_app_history_1m_loannormal_cnt` decimal(38,8) COMMENT '过去1个月普通贷款类App历史全量个数', 
  `ft_app_history_1m_makingfriends_cnt` decimal(38,8) COMMENT '过去1个月交友类App历史全量个数', 
  `ft_app_history_1m_microloan_cnt` decimal(38,8) COMMENT '过去1个月小贷类App历史全量个数', 
  `ft_app_history_1m_news_cnt` decimal(38,8) COMMENT '过去1个月新闻类App历史全量个数', 
  `ft_app_history_1m_officialbussiness_cnt` decimal(38,8) COMMENT '过去1个月官方商务类App历史全量个数', 
  `ft_app_history_1m_paydayloan_cnt` decimal(38,8) COMMENT '过去1个月发薪日贷款类App历史全量个数', 
  `ft_app_history_1m_poscashier_cnt` decimal(38,8) COMMENT '过去1个月pos机类App历史全量个数', 
  `ft_app_history_1m_risk18_cnt` decimal(38,8) COMMENT '过去1个月命中风险规则18的App历史全量个数', 
  `ft_app_history_1m_risk23_cnt` decimal(38,8) COMMENT '过去1个月命中风险规则23的App历史全量个数', 
  `ft_app_history_1m_risk38_cnt` decimal(38,8) COMMENT '过去1个月命中风险规则38的App历史全量个数', 
  `ft_app_history_1m_risk43_cnt` decimal(38,8) COMMENT '过去1个月命中风险规则43的App历史全量个数', 
  `ft_app_history_1m_risk48_cnt` decimal(38,8) COMMENT '过去1个月命中风险规则48的App历史全量个数', 
  `ft_app_history_1m_risk49_cnt` decimal(38,8) COMMENT '过去1个月命中风险规则49的App历史全量个数', 
  `ft_app_history_1m_risk51_cnt` decimal(38,8) COMMENT '过去1个月命中风险规则51的App历史全量个数', 
  `ft_app_history_1m_risk52_cnt` decimal(38,8) COMMENT '过去1个月命中风险规则52的App历史全量个数', 
  `ft_app_history_1m_risk53_cnt` decimal(38,8) COMMENT '过去1个月命中风险规则53的App历史全量个数', 
  `ft_app_history_1m_risk54_cnt` decimal(38,8) COMMENT '过去1个月命中风险规则54的App历史全量个数', 
  `ft_app_history_1m_risk56_cnt` decimal(38,8) COMMENT '过去1个月命中风险规则56的App历史全量个数', 
  `ft_app_history_1m_risk57_cnt` decimal(38,8) COMMENT '过去1个月命中风险规则57的App历史全量个数', 
  `ft_app_history_1m_risk58_cnt` decimal(38,8) COMMENT '过去1个月命中风险规则58的App历史全量个数', 
  `ft_app_history_1m_risk59_cnt` decimal(38,8) COMMENT '过去1个月命中风险规则59的App历史全量个数', 
  `ft_app_history_1m_risk60_cnt` decimal(38,8) COMMENT '过去1个月命中风险规则60的App历史全量个数', 
  `ft_app_history_1m_risk61_cnt` decimal(38,8) COMMENT '过去1个月命中风险规则61的App历史全量个数', 
  `ft_app_history_1m_risk62_cnt` decimal(38,8) COMMENT '过去1个月命中风险规则62的App历史全量个数', 
  `ft_app_history_1m_risk63_cnt` decimal(38,8) COMMENT '过去1个月命中风险规则63的App历史全量个数', 
  `ft_app_history_1m_risk9_cnt` decimal(38,8) COMMENT '过去1个月命中风险规则9的App历史全量个数', 
  `ft_app_history_1m_security_cnt` decimal(38,8) COMMENT '过去1个月安全类App历史全量个数', 
  `ft_app_history_1m_stateownedbank_cnt` decimal(38,8) COMMENT '过去1个月国有银行类App历史全量个数', 
  `ft_app_history_1m_supermicroloan_cnt` decimal(38,8) COMMENT '过去1个月超小额贷款类App历史全量个数', 
  `ft_app_history_1m_unclass_cnt` decimal(38,8) COMMENT '过去1个月未分类App历史全量个数', 
  `ft_app_history_1m_wifi_cnt` decimal(38,8) COMMENT '过去1个月WiFi类App历史全量个数', 
  `ft_app_ins_12mon_browser_cnt` decimal(38,8) COMMENT '近12个月浏览器类app曾安装个数', 
  `ft_app_ins_12mon_chronic_cnt` decimal(38,8) COMMENT '用户近12个月健康管理类app曾安装个数', 
  `ft_app_ins_12mon_comprehensive_loan_cnt` decimal(38,8) COMMENT '用户近12个月综合借贷类app曾安装个数', 
  `ft_app_ins_12mon_delivery_cnt` decimal(38,8) COMMENT '用户近12个月派送员类app曾安装个数', 
  `ft_app_ins_12mon_english_rate` decimal(38,8) COMMENT '近12个月英语类app曾安装个数占比', 
  `ft_app_ins_12mon_invest_cnt` decimal(38,8) COMMENT '用户近12个月投资类app曾安装个数', 
  `ft_app_ins_12mon_invest_rate` decimal(38,8) COMMENT '用户近12个月投资类app曾安装个数/用户近12个月app安装总个数', 
  `ft_app_ins_12mon_life_casual_cnt` decimal(38,8) COMMENT '用户近12个月生活休闲类app曾安装个数', 
  `ft_app_ins_12mon_life_casual_rate` decimal(38,8) COMMENT '近12个月生活休闲类app曾安装个数占比', 
  `ft_app_ins_12mon_lite_tool_rate` decimal(38,8) COMMENT '近12个月小工具类app曾安装个数占比', 
  `ft_app_ins_12mon_lottery_cnt` decimal(38,8) COMMENT '用户近12个月彩票类app曾安装个数', 
  `ft_app_ins_12mon_marriage_cnt` decimal(38,8) COMMENT '近12个月婚恋类app曾安装个数', 
  `ft_app_ins_12mon_max_cate_life_casual` decimal(38,8) COMMENT '近12个月曾安装个数最多的app类别是生活休闲类', 
  `ft_app_ins_12mon_online_shopping_rate` decimal(38,8) COMMENT '近12个月网上购物类app曾安装个数占比', 
  `ft_app_ins_12mon_positive_rate` decimal(38,8) COMMENT '近12个月积极类app曾安装个数占比', 
  `ft_app_ins_12mon_power_saving_cnt` decimal(38,8) COMMENT '近12个月省电类app曾安装个数', 
  `ft_app_ins_12mon_real_estate_cnt` decimal(38,8) COMMENT '近12个月房产家居类app曾安装个数', 
  `ft_app_ins_12mon_ringtone_cnt` decimal(38,8) COMMENT '近12个月铃声类app曾安装个数', 
  `ft_app_ins_12mon_safety_cnt` decimal(38,8) COMMENT '近12个月安全类app曾安装个数', 
  `ft_app_ins_12mon_short_video_cnt` decimal(38,8) COMMENT '用户近12个月短视频类app曾安装个数', 
  `ft_app_ins_12mon_strange_social_cnt` decimal(38,8) COMMENT '近12个月陌生社交类app曾安装个数', 
  `ft_app_ins_12mon_subway_rate` decimal(38,8) COMMENT '近12个月公交地铁类app曾安装个数占比', 
  `ft_app_ins_12mon_translation_rate` decimal(38,8) COMMENT '近12个月翻译类app曾安装个数占比', 
  `ft_app_ins_12mon_travel_rate` decimal(38,8) COMMENT '近12个月旅游出行类app曾安装个数占比', 
  `ft_app_ins_12mon_vehicle_rate` decimal(38,8) COMMENT '近12个月汽车类app曾安装个数占比', 
  `ft_app_ins_12mon_virtual_currency_cnt` decimal(38,8) COMMENT '用户近12个月虚拟货币类app曾安装个数', 
  `ft_app_ins_12mon_wifi_cnt` decimal(38,8) COMMENT '用户近12个月WiFi类app曾安装个数', 
  `ft_app_ins_12mon_word_memorizing_rate` decimal(38,8) COMMENT '近12个月背单词类app曾安装个数占比', 
  `ft_app_ins_12month_efficient_office_cnt` decimal(38,8) COMMENT '近12个月曾安装效率办公类app个数', 
  `ft_app_ins_12month_invest_cnt` decimal(38,8) COMMENT '近12个月曾安装投资类app个数', 
  `ft_app_ins_12month_listening_book_cnt` decimal(38,8) COMMENT '近12个月曾安装听书类app个数', 
  `ft_app_ins_12month_shortterm_loan_cnt` decimal(38,8) COMMENT '近12个月曾安装超小额类app个数', 
  `ft_app_ins_12month_travel_cnt` decimal(38,8) COMMENT '近12个月曾安装旅游出行类app个数', 
  `ft_app_ins_3mon_comprehensive_loan_cnt` decimal(38,8) COMMENT '用户近3个月综合借贷类app曾安装个数', 
  `ft_app_ins_3mon_current_child_rearing_cnt_cv` decimal(38,8) COMMENT '近3个月当前安装育儿亲子类app的变异系数', 
  `ft_app_ins_3mon_current_child_rearing_cnt_m_rate` decimal(38,8) COMMENT '近3个月当前安装育儿亲子类app的异动率', 
  `ft_app_ins_3mon_current_cloud_storage_cnt_cv` decimal(38,8) COMMENT '近3个月当前安装云盘存储类app的变异系数', 
  `ft_app_ins_3mon_current_comprehensive_loan_cnt_change_status` decimal(38,8) COMMENT '用户近3个月每个月综合借贷类app安装个数的变化状态(趋势因子)', 
  `ft_app_ins_3mon_current_debit_credit_cnt_change_status` decimal(38,8) COMMENT '用户近3个月每个月借贷类app安装个数的变化状态(趋势因子)', 
  `ft_app_ins_3mon_current_installment_loan_cnt_change_status` decimal(38,8) COMMENT '用户近3个月每个月分期贷类app安装个数的变化状态(趋势因子)', 
  `ft_app_ins_3mon_current_joblooking_cnt_cv` decimal(38,8) COMMENT '近3个月当前安装求职类app的变异系数', 
  `ft_app_ins_3mon_current_joblooking_cnt_m_rate` decimal(38,8) COMMENT '近3个月当前安装求职类app的异动率', 
  `ft_app_ins_3mon_current_marriage_cnt_change_status` decimal(38,8) COMMENT '用户近3个月每个月婚恋类app安装个数的变化状态(趋势因子)', 
  `ft_app_ins_3mon_current_nationalized_bank_cnt_cv` decimal(38,8) COMMENT '近3个月当前安装国有银行类app的变异系数', 
  `ft_app_ins_3mon_current_shortterm_loan_cnt_change_status` decimal(38,8) COMMENT '用户近3个月每个月超小额类app安装个数的变化状态(趋势因子)', 
  `ft_app_ins_3mon_current_strange_social_cnt_cv` decimal(38,8) COMMENT '近3个月当前安装陌生社交类app的变异系数', 
  `ft_app_ins_3mon_current_strange_social_cnt_m_rate` decimal(38,8) COMMENT '近3个月当前安装陌生社交类app的异动率', 
  `ft_app_ins_6mon_accommodation_cnt` decimal(38,8) COMMENT '近6个月住宿类app曾安装个数', 
  `ft_app_ins_6mon_accommodation_rate` decimal(38,8) COMMENT '近6个月住宿类app曾安装个数占比', 
  `ft_app_ins_6mon_bank_rate` decimal(38,8) COMMENT '近6个月银行类app曾安装个数占比', 
  `ft_app_ins_6mon_chat_rate` decimal(38,8) COMMENT '近6个月聊天类app曾安装个数占比', 
  `ft_app_ins_6mon_cloud_storage_cnt` decimal(38,8) COMMENT '近6个月云盘存储类app曾安装个数', 
  `ft_app_ins_6mon_cloud_storage_rate` decimal(38,8) COMMENT '近6个月云盘存储类app曾安装个数占比', 
  `ft_app_ins_6mon_comprehensive_loan_cnt` decimal(38,8) COMMENT '近6个月综合借贷类app曾安装个数', 
  `ft_app_ins_6mon_cuisine_cnt` decimal(38,8) COMMENT '近6个月美食类app曾安装个数', 
  `ft_app_ins_6mon_cuisine_rate` decimal(38,8) COMMENT '近6个月美食类app曾安装个数占比', 
  `ft_app_ins_6mon_current_bank_cnt_cv` decimal(38,8) COMMENT '近6个月当前安装银行类app的变异系数', 
  `ft_app_ins_6mon_current_cash_loan_cnt_change_status` decimal(38,8) COMMENT '用户近6个月每个月现金贷类app安装个数的变化状态(趋势因子)', 
  `ft_app_ins_6mon_current_cloud_storage_cnt_cv` decimal(38,8) COMMENT '近6个月当前安装云盘存储类app的变异系数', 
  `ft_app_ins_6mon_current_comprehensive_loan_cnt_change_status` decimal(38,8) COMMENT '用户近6个月每个月综合借贷类app安装个数的变化状态(趋势因子)', 
  `ft_app_ins_6mon_current_debit_credit_cnt_change_status` decimal(38,8) COMMENT '用户近6个月每个月借贷类app安装个数的变化状态(趋势因子)', 
  `ft_app_ins_6mon_current_finance_cnt_m_rate` decimal(38,8) COMMENT '用户当前月金融类app安装个数/用户近6个月每个月金融类app安装个数的平均值', 
  `ft_app_ins_6mon_current_finance_cnt_std` decimal(38,8) COMMENT '近6个月当前安装金融类app的标准差', 
  `ft_app_ins_6mon_current_installment_loan_cnt_change_status` decimal(38,8) COMMENT '用户近6个月每个月分期贷类app安装个数的变化状态(趋势因子)', 
  `ft_app_ins_6mon_current_marriage_cnt_change_status` decimal(38,8) COMMENT '用户近6个月每个月婚恋类app安装个数的变化状态(趋势因子)', 
  `ft_app_ins_6mon_current_nationalized_bank_cnt_avg` decimal(38,8) COMMENT '近6个月当前安装国有银行类app的平均个数', 
  `ft_app_ins_6mon_current_office_business_cnt_avg` decimal(38,8) COMMENT '近6个月当前安装办公商务类app的平均个数', 
  `ft_app_ins_6mon_current_positive_cnt_cv` decimal(38,8) COMMENT '近6个月当前安装积极类app的变异系数', 
  `ft_app_ins_6mon_current_positive_cnt_m_rate` decimal(38,8) COMMENT '近6个月当前安装积极类app的异动率', 
  `ft_app_ins_6mon_current_shortterm_loan_cnt_change_status` decimal(38,8) COMMENT '用户近6个月每个月超小额类app安装个数的变化状态(趋势因子)', 
  `ft_app_ins_6mon_current_strange_social_cnt_m_rate` decimal(38,8) COMMENT '近6个月当前安装陌生社交类app的异动率', 
  `ft_app_ins_6mon_current_travel_cnt_avg` decimal(38,8) COMMENT '近6个月当前安装旅游出行类app的平均个数', 
  `ft_app_ins_6mon_debit_credit_cnt` decimal(38,8) COMMENT '近6个月借贷类app曾安装个数', 
  `ft_app_ins_6mon_efficient_office_cnt` decimal(38,8) COMMENT '近6个月效率办公类app曾安装个数', 
  `ft_app_ins_6mon_efficient_office_rate` decimal(38,8) COMMENT '近6个月效率办公类app曾安装个数占比', 
  `ft_app_ins_6mon_english_rate` decimal(38,8) COMMENT '近6个月英语类app曾安装个数占比', 
  `ft_app_ins_6mon_fiction_cnt` decimal(38,8) COMMENT '近6个月小说类app曾安装个数', 
  `ft_app_ins_6mon_group_buy_rate` decimal(38,8) COMMENT '近6个月团购类app曾安装个数占比', 
  `ft_app_ins_6mon_installment_loan_cnt` decimal(38,8) COMMENT '近6个月分期贷类app曾安装个数', 
  `ft_app_ins_6mon_learning_cnt` decimal(38,8) COMMENT '用户近6个月学习类app曾安装个数', 
  `ft_app_ins_6mon_life_casual_cnt` decimal(38,8) COMMENT '用户近6个月生活休闲类app曾安装个数', 
  `ft_app_ins_6mon_life_casual_rate` decimal(38,8) COMMENT '近6个月生活休闲类app曾安装个数占比', 
  `ft_app_ins_6mon_nationalized_bank_cnt` decimal(38,8) COMMENT '近6个月国有银行类app曾安装个数', 
  `ft_app_ins_6mon_nationalized_bank_rate` decimal(38,8) COMMENT '近6个月国有银行类app曾安装个数占比', 
  `ft_app_ins_6mon_news_rate` decimal(38,8) COMMENT '近6个月新闻资讯类app曾安装个数占比', 
  `ft_app_ins_6mon_office_business_cnt` decimal(38,8) COMMENT '近6个月办公商务类app曾安装个数', 
  `ft_app_ins_6mon_office_business_rate` decimal(38,8) COMMENT '近6个月办公商务类app曾安装个数占比', 
  `ft_app_ins_6mon_optimization_rate` decimal(38,8) COMMENT '近6个月优化类app曾安装个数占比', 
  `ft_app_ins_6mon_strange_social_cnt` decimal(38,8) COMMENT '近6个月陌生社交类app曾安装个数', 
  `ft_app_ins_6mon_strange_social_rate` decimal(38,8) COMMENT '近6个月陌生社交类app曾安装个数占比', 
  `ft_app_ins_6mon_tickets_rate` decimal(38,8) COMMENT '近6个月购票类app曾安装个数占比', 
  `ft_app_ins_6mon_travel_cnt` decimal(38,8) COMMENT '近6个月旅游出行类app曾安装个数', 
  `ft_app_ins_6mon_travel_guide_cnt` decimal(38,8) COMMENT '近6个月旅行攻略类app曾安装个数', 
  `ft_app_ins_6mon_travel_rate` decimal(38,8) COMMENT '近6个月旅游出行类app曾安装个数占比', 
  `ft_app_ins_6mon_weight_loss_rate` decimal(38,8) COMMENT '近6个月减肥健身类app曾安装个数占比', 
  `ft_app_ins_6mon_wifi_cnt` decimal(38,8) COMMENT '近6个月WiFi类app曾安装个数', 
  `ft_app_ins_6mon_wifi_rate` decimal(38,8) COMMENT '近6个月WiFi类app曾安装个数占比', 
  `ft_app_ins_9mon_city_commercial_bank_rate` decimal(38,8) COMMENT '近9个月城商行类app曾安装个数占比', 
  `ft_app_ins_9mon_cloud_storage_rate` decimal(38,8) COMMENT '近9个月云盘存储类app曾安装个数占比', 
  `ft_app_ins_9mon_communication_rate` decimal(38,8) COMMENT '近9个月电话通讯类app曾安装个数占比', 
  `ft_app_ins_9mon_cuisine_rate` decimal(38,8) COMMENT '近9个月美食类app曾安装个数占比', 
  `ft_app_ins_9mon_fitness_rate` decimal(38,8) COMMENT '近9个月健康运动类app曾安装个数占比', 
  `ft_app_ins_9mon_flying_shotting_rate` decimal(38,8) COMMENT '近9个月飞行射击类app曾安装个数占比', 
  `ft_app_ins_9mon_fund_rate` decimal(38,8) COMMENT '近9个月基金类app曾安装个数占比', 
  `ft_app_ins_9mon_game_rate` decimal(38,8) COMMENT '近9个月游戏类app曾安装个数占比', 
  `ft_app_ins_9mon_group_buy_cnt` decimal(38,8) COMMENT '近9个月团购类app曾安装个数', 
  `ft_app_ins_9mon_group_buy_rate` decimal(38,8) COMMENT '近9个月团购类app曾安装个数占比', 
  `ft_app_ins_9mon_invest_rate` decimal(38,8) COMMENT '用户近9个月投资类app曾安装个数/用户近9个月app安装总个数', 
  `ft_app_ins_9mon_life_casual_rate` decimal(38,8) COMMENT '用户近9个月生活休闲类app曾安装个数/用户近9个月app安装总个数', 
  `ft_app_ins_9mon_mailbox_rate` decimal(38,8) COMMENT '近9个月邮箱类app曾安装个数占比', 
  `ft_app_ins_9mon_max_cate_video` decimal(38,8) COMMENT '近9个月曾安装个数最多的app类别是影音播放类', 
  `ft_app_ins_9mon_medical_rate` decimal(38,8) COMMENT '近9个月医疗类app曾安装个数占比', 
  `ft_app_ins_9mon_office_business_rate` decimal(38,8) COMMENT '近9个月办公商务类app曾安装个数占比', 
  `ft_app_ins_9mon_office_software_cnt` decimal(38,8) COMMENT '近9个月办公软件类app曾安装个数', 
  `ft_app_ins_9mon_office_software_rate` decimal(38,8) COMMENT '近9个月办公软件类app曾安装个数占比', 
  `ft_app_ins_9mon_online_game_rate` decimal(38,8) COMMENT '近9个月网络游戏类app曾安装个数占比', 
  `ft_app_ins_9mon_optimization_cnt` decimal(38,8) COMMENT '近9个月优化类app曾安装个数', 
  `ft_app_ins_9mon_video_rate` decimal(38,8) COMMENT '近9个月影音播放类app曾安装个数占比', 
  `ft_app_ins_9mon_wifi_rate` decimal(38,8) COMMENT '近9个月WiFi类app曾安装个数占比', 
  `ft_app_ins_9month_invest_cnt` decimal(38,8) COMMENT '近9个月曾安装投资类app个数', 
  `ft_app_ins_9month_life_casual_cnt` decimal(38,8) COMMENT '近9个月曾安装生活休闲类app个数', 
  `ft_app_ins_bank_cnt_rate` decimal(38,8) COMMENT '银行类APP当前与历史安装个数比', 
  `ft_app_ins_class1_1d_business_study_cnt` decimal(38,8) COMMENT '用户近1天安装商务学习类app的个数', 
  `ft_app_ins_class1_1d_specific_loan_cnt` decimal(38,8) COMMENT '用户近1天安装借贷类app的个数', 
  `ft_app_ins_class1_1m_business_study_cnt` decimal(38,8) COMMENT '用户近1个月安装商务学习类app的个数', 
  `ft_app_ins_class1_1m_specific_loan_cnt` decimal(38,8) COMMENT '用户近1个月安装借贷类app的个数', 
  `ft_app_ins_class1_1w_business_study_cnt` decimal(38,8) COMMENT '用户近1周安装商务学习类app的个数', 
  `ft_app_ins_class1_1w_specific_loan_cnt` decimal(38,8) COMMENT '用户近1周安装借贷类app的个数', 
  `ft_app_ins_class1_3m_business_study_cnt` decimal(38,8) COMMENT '用户近3个月安装商务学习类app的个数', 
  `ft_app_ins_class1_3m_specific_loan_cnt` decimal(38,8) COMMENT '用户近3个月安装借贷类app的个数', 
  `ft_app_ins_class1_6m_business_study_cnt` decimal(38,8) COMMENT '用户近6个月安装商务学习类app的个数', 
  `ft_app_ins_class1_6m_qualification_cnt` decimal(38,8) COMMENT '用户近6个月安装资格认证类app的个数', 
  `ft_app_ins_class1_6m_specific_loan_cnt` decimal(38,8) COMMENT '用户近6个月安装借贷类app的个数', 
  `ft_app_ins_class2_12m_asset_management_cnt` decimal(38,8) COMMENT '近12个月投资理财类app安装个数', 
  `ft_app_ins_class2_12m_fixed_price2_cnt` decimal(38,8) COMMENT '近12个月定价等级2类app安装个数', 
  `ft_app_ins_class2_12m_high_stable_cnt` decimal(38,8) COMMENT '近12个月高稳定类app安装个数', 
  `ft_app_ins_credit_card_cnt_rate` decimal(38,8) COMMENT '信用卡类APP当前与历史安装个数比', 
  `ft_app_ins_current_bank_cnt` decimal(38,8) COMMENT '银行类APP当前安装个数', 
  `ft_app_ins_current_bank_cnt_diff_m_llm` decimal(38,8) COMMENT '本月当前银行类APP安装个数与上上月当前银行类APP安装个数的差异值', 
  `ft_app_ins_current_bank_cnt_diff_m_lm` decimal(38,8) COMMENT '本月当前银行类APP安装个数与上月当前银行类APP安装个数的差异值', 
  `ft_app_ins_current_cash_loan_rate` decimal(38,8) COMMENT '现金贷类app当前安装个数占比', 
  `ft_app_ins_current_cash_loan_tfidf` decimal(38,8) COMMENT '当前安装现金贷类app中对相对小众app的偏好程度', 
  `ft_app_ins_current_cheating_cnt` decimal(38,8) COMMENT '撸羊毛类APP当前安装个数', 
  `ft_app_ins_current_child_rearing_cnt` decimal(38,8) COMMENT '育儿亲子类APP当前安装个数', 
  `ft_app_ins_current_cloud_storage_cnt` decimal(38,8) COMMENT '云盘存储类app当前安装个数', 
  `ft_app_ins_current_cloud_storage_rate` decimal(38,8) COMMENT '云盘存储类app当前安装个数占比', 
  `ft_app_ins_current_cloud_storage_tfidf` decimal(38,8) COMMENT '当前安装云盘存储类app中对相对小众app的偏好程度', 
  `ft_app_ins_current_comprehensive_loan_tfidf` decimal(38,8) COMMENT '用户当前安装的所有综合借贷类的app对应的tfidf的总和', 
  `ft_app_ins_current_credit_card_cnt` decimal(38,8) COMMENT '信用卡类APP当前安装个数', 
  `ft_app_ins_current_credit_card_cnt_avg` decimal(38,8) COMMENT '近三个月当前信用卡类的APP安装的平均个数', 
  `ft_app_ins_current_credit_card_cnt_diff_m_llm` decimal(38,8) COMMENT '本月当前信用卡类APP安装个数与上上月当前信用卡类APP安装个数的差异值', 
  `ft_app_ins_current_credit_card_cnt_diff_m_lm` decimal(38,8) COMMENT '本月当前信用卡类APP安装个数与上月当前信用卡类APP安装个数的差异值', 
  `ft_app_ins_current_debit_credit_cnt` decimal(38,8) COMMENT '借贷类APP当前安装个数', 
  `ft_app_ins_current_debit_credit_cnt_avg` decimal(38,8) COMMENT '近三个月当前借贷类APP安装的平均个数', 
  `ft_app_ins_current_debit_credit_cnt_change` decimal(38,8) COMMENT '近三月当前借贷类APP安装个数的趋势状态类别', 
  `ft_app_ins_current_debit_credit_cnt_change_status` decimal(38,8) COMMENT '近三月当前借贷类APP安装个数的变化状态(趋势因子)', 
  `ft_app_ins_current_debit_credit_cnt_cv` decimal(38,8) COMMENT '近三月借贷类APP安装个数的变异系数', 
  `ft_app_ins_current_debit_credit_cnt_diff_m_llm` decimal(38,8) COMMENT '当前月借贷类APP安装个数与上上月借贷类APP安装个数的差异值', 
  `ft_app_ins_current_debit_credit_cnt_diff_m_lm` decimal(38,8) COMMENT '当前月借贷类APP安装个数与上月借贷类APP安装个数的差异值', 
  `ft_app_ins_current_debit_credit_cnt_m_rate` decimal(38,8) COMMENT '当前月借贷类APP安装个数的异动率', 
  `ft_app_ins_current_debit_credit_cnt_std` decimal(38,8) COMMENT '近三个月当前借贷类APP安装个数的标准差', 
  `ft_app_ins_current_discounts_cnt` decimal(38,8) COMMENT '优惠类APP当前安装个数', 
  `ft_app_ins_current_efficient_office_cnt` decimal(38,8) COMMENT '效率办公类app当前安装个数', 
  `ft_app_ins_current_efficient_office_rate` decimal(38,8) COMMENT '效率办公类app当前安装个数占比', 
  `ft_app_ins_current_efficient_office_tfidf` decimal(38,8) COMMENT '当前安装效率办公类app中对相对小众app的偏好程度', 
  `ft_app_ins_current_examination_cnt` decimal(38,8) COMMENT '考试学习类APP当前安装个数', 
  `ft_app_ins_current_finance_cnt` decimal(38,8) COMMENT '金融类APP当前安装个数', 
  `ft_app_ins_current_finance_cnt_avg` decimal(38,8) COMMENT '近三个月当前金融类APP安装的平均个数', 
  `ft_app_ins_current_finance_cnt_change` decimal(38,8) COMMENT '近三月当前金融类APP安装个数的趋势状态类别', 
  `ft_app_ins_current_finance_cnt_change_status` decimal(38,8) COMMENT '近三月当前金融类APP安装个数的变化状态(趋势因子)', 
  `ft_app_ins_current_finance_cnt_cv` decimal(38,8) COMMENT '近三月金融类APP安装个数的变异系数', 
  `ft_app_ins_current_finance_cnt_diff_m_llm` decimal(38,8) COMMENT '当前月金融类APP安装个数与上上月金融类APP安装个数的差异值', 
  `ft_app_ins_current_finance_cnt_diff_m_lm` decimal(38,8) COMMENT '当前月金融类APP安装个数与上月金融类APP安装个数的差异值', 
  `ft_app_ins_current_finance_cnt_m_rate` decimal(38,8) COMMENT '当前月金融类APP安装个数的异动率', 
  `ft_app_ins_current_finance_cnt_std` decimal(38,8) COMMENT '近三个月当前金融类APP安装个数的标准差', 
  `ft_app_ins_current_fitness_cnt` decimal(38,8) COMMENT '健康运动类APP当前安装个数', 
  `ft_app_ins_current_fitness_cnt_avg` decimal(38,8) COMMENT '近三个月当前健康运动类的APP安装的平均个数', 
  `ft_app_ins_current_fitness_cnt_diff_m_llm` decimal(38,8) COMMENT '本月当前健康运动类APP安装个数与上上月当前健康运动类APP安装个数的差异值', 
  `ft_app_ins_current_fitness_cnt_m_rate` decimal(38,8) COMMENT '30天当前健康运动类APP安装个数的异动率', 
  `ft_app_ins_current_friending_rate` decimal(38,8) COMMENT '交友类app当前安装个数占比', 
  `ft_app_ins_current_gamble_cnt` decimal(38,8) COMMENT '博彩类APP当前安装个数', 
  `ft_app_ins_current_game_cnt` decimal(38,8) COMMENT '游戏类APP当前安装个数', 
  `ft_app_ins_current_game_cnt_diff_m_llm` decimal(38,8) COMMENT '本月当前游戏类APP安装个数与上上月当前游戏类APP安装个数的差异值', 
  `ft_app_ins_current_gpscheat_cnt` decimal(38,8) COMMENT '虚拟定位类APP当前安装个数', 
  `ft_app_ins_current_imei_alter_cnt` decimal(38,8) COMMENT 'IMEI修改类APP当前安装个数', 
  `ft_app_ins_current_installment_loan_tfidf` decimal(38,8) COMMENT '当前安装分期贷类app中对相对小众app的的偏好程度', 
  `ft_app_ins_current_insurance_cnt` decimal(38,8) COMMENT '保险类APP当前安装个数', 
  `ft_app_ins_current_invest_cnt` decimal(38,8) COMMENT '投资类APP当前安装个数', 
  `ft_app_ins_current_joblooking_rate` decimal(38,8) COMMENT '求职类app当前安装个数占比', 
  `ft_app_ins_current_life_casual_cnt` decimal(38,8) COMMENT '生活休闲类APP当前安装个数', 
  `ft_app_ins_current_life_casual_cnt_diff_m_llm` decimal(38,8) COMMENT '本月当前生活休闲类APP安装个数与上上月当前生活休闲类APP安装个数的差异值', 
  `ft_app_ins_current_life_casual_cnt_m_rate` decimal(38,8) COMMENT '30天当前生活休闲类APP安装个数的异动率', 
  `ft_app_ins_current_life_casual_rate` decimal(38,8) COMMENT '用户生活休闲类app当前安装个数占比', 
  `ft_app_ins_current_life_casual_tfidf` decimal(38,8) COMMENT '当前安装生活休闲类app中对相对小众app的偏好程度', 
  `ft_app_ins_current_lite_tool_cnt` decimal(38,8) COMMENT '小工具类app当前安装个数', 
  `ft_app_ins_current_live_cnt` decimal(38,8) COMMENT '直播类APP当前安装个数', 
  `ft_app_ins_current_live_cnt_diff_m_lm` decimal(38,8) COMMENT '本月当前直播类APP安装个数与上月当前直播类APP安装个数的差异值', 
  `ft_app_ins_current_lottery_cnt` decimal(38,8) COMMENT '彩票类APP当前安装个数', 
  `ft_app_ins_current_malicious_cnt` decimal(38,8) COMMENT '恶意呼叫类APP当前安装个数', 
  `ft_app_ins_current_market_cnt` decimal(38,8) COMMENT '商城类APP当前安装个数', 
  `ft_app_ins_current_market_cnt_avg` decimal(38,8) COMMENT '近三个月当前商城类的APP安装的平均个数', 
  `ft_app_ins_current_market_cnt_diff_m_llm` decimal(38,8) COMMENT '本月当前商城类APP安装个数与上上月当前商城类APP安装个数的差异值', 
  `ft_app_ins_current_market_cnt_diff_m_lm` decimal(38,8) COMMENT '本月当前商城类APP安装个数与上月当前商城类APP安装个数的差异值', 
  `ft_app_ins_current_max_cate_cnt` decimal(38,8) COMMENT '当前app安装个数最多的类别下app个数', 
  `ft_app_ins_current_messaging_social_cnt` decimal(38,8) COMMENT '通讯社交类APP当前安装个数', 
  `ft_app_ins_current_micro_loan_cnt` decimal(38,8) COMMENT '小额贷款类APP当前安装个数', 
  `ft_app_ins_current_micro_loan_cnt_avg` decimal(38,8) COMMENT '近三个月当前小贷类APP安装的平均个数', 
  `ft_app_ins_current_micro_loan_cnt_change` decimal(38,8) COMMENT '近三月当前小贷类APP安装个数的趋势状态类别', 
  `ft_app_ins_current_micro_loan_cnt_change_status` decimal(38,8) COMMENT '近三月当前小贷类APP安装个数的变化状态(趋势因子)', 
  `ft_app_ins_current_micro_loan_cnt_cv` decimal(38,8) COMMENT '近三月小贷类APP安装个数的变异系数', 
  `ft_app_ins_current_micro_loan_cnt_diff_m_llm` decimal(38,8) COMMENT '当前月小贷类APP安装个数与上上月小贷类APP安装个数的差异值', 
  `ft_app_ins_current_micro_loan_cnt_diff_m_lm` decimal(38,8) COMMENT '当前月小贷类APP安装个数与上月小贷类APP安装个数的差异值', 
  `ft_app_ins_current_micro_loan_cnt_m_rate` decimal(38,8) COMMENT '当前月小贷类APP安装个数的异动率', 
  `ft_app_ins_current_micro_loan_cnt_std` decimal(38,8) COMMENT '近三个月当前小贷类APP安装个数的标准差', 
  `ft_app_ins_current_money_management_cnt` decimal(38,8) COMMENT '理财类APP当前安装个数', 
  `ft_app_ins_current_nationalized_bank_cnt` decimal(38,8) COMMENT '国有银行类app当前安装个数', 
  `ft_app_ins_current_nationalized_bank_rate` decimal(38,8) COMMENT '国有银行类app当前安装个数占比', 
  `ft_app_ins_current_nationalized_bank_tfidf` decimal(38,8) COMMENT '当前安装国有银行类app中对相对小众app的偏好程度', 
  `ft_app_ins_current_news_reading_cnt` decimal(38,8) COMMENT '新闻阅读类APP当前安装个数', 
  `ft_app_ins_current_news_reading_cnt_diff_m_lm` decimal(38,8) COMMENT '本月当前新闻阅读类APP安装个数与上月当前新闻阅读类APP安装个数的差异值', 
  `ft_app_ins_current_office_business_cnt` decimal(38,8) COMMENT '办公商务类APP当前安装个数', 
  `ft_app_ins_current_office_business_cnt_avg` decimal(38,8) COMMENT '近三个月当前办公商务类的APP安装的平均个数', 
  `ft_app_ins_current_office_business_rate` decimal(38,8) COMMENT '办公商务类app当前安装个数占比', 
  `ft_app_ins_current_office_business_tfidf` decimal(38,8) COMMENT '当前安装办公商务类app中对相对小众app的偏好程度', 
  `ft_app_ins_current_office_software_cnt` decimal(38,8) COMMENT '办公软件类app当前安装个数', 
  `ft_app_ins_current_office_software_rate` decimal(38,8) COMMENT '办公软件类app当前安装个数占比', 
  `ft_app_ins_current_office_software_tfidf` decimal(38,8) COMMENT '当前安装办公软件类app中对相对小众app的偏好程度', 
  `ft_app_ins_current_online_gamble_cnt` decimal(38,8) COMMENT '线上博彩类APP当前安装个数', 
  `ft_app_ins_current_online_shopping_cnt` decimal(38,8) COMMENT '网上购物类APP当前安装个数', 
  `ft_app_ins_current_online_shopping_cnt_avg` decimal(38,8) COMMENT '近三个月当前网上购物类的APP安装的平均个数', 
  `ft_app_ins_current_online_shopping_cnt_diff_m_llm` decimal(38,8) COMMENT '本月当前网上购物类APP安装个数与上上月当前网上购物类APP安装个数的差异值', 
  `ft_app_ins_current_online_shopping_cnt_diff_m_lm` decimal(38,8) COMMENT '本月当前网上购物类APP安装个数与上月当前网上购物类APP安装个数的差异值', 
  `ft_app_ins_current_payment_cnt` decimal(38,8) COMMENT '支付类APP当前安装个数', 
  `ft_app_ins_current_payment_cnt_m_rate` decimal(38,8) COMMENT '30天当前支付类APP安装个数的异动率', 
  `ft_app_ins_current_payment_tfidf` decimal(38,8) COMMENT '当前安装支付类app中对相对小众app的偏好程度', 
  `ft_app_ins_current_photo_cnt` decimal(38,8) COMMENT '摄影图像类APP当前安装个数', 
  `ft_app_ins_current_photo_cnt_avg` decimal(38,8) COMMENT '近三个月当前摄影图像类的APP安装的平均个数', 
  `ft_app_ins_current_positive_cnt` decimal(38,8) COMMENT '积极类app当前安装个数', 
  `ft_app_ins_current_positive_rate` decimal(38,8) COMMENT '积极类app当前安装个数占比', 
  `ft_app_ins_current_positive_tfidf` decimal(38,8) COMMENT '当前安装积极类app中对相对小众app的偏好程度', 
  `ft_app_ins_current_risk_cnt` decimal(38,8) COMMENT '风险类APP当前安装个数', 
  `ft_app_ins_current_short_video_cnt` decimal(38,8) COMMENT '短视频类APP当前安装个数', 
  `ft_app_ins_current_short_video_rate` decimal(38,8) COMMENT '短视频类app当前安装个数占比', 
  `ft_app_ins_current_shortterm_loan` decimal(38,8) COMMENT '超小额现金贷类APP当前安装个数', 
  `ft_app_ins_current_shortterm_loan_avg` decimal(38,8) COMMENT '近三个月当前超小额现金贷类的APP安装的平均个数', 
  `ft_app_ins_current_shortterm_loan_cv` decimal(38,8) COMMENT '近三月当前超小额现金贷类APP安装个数的变异系数', 
  `ft_app_ins_current_shortterm_loan_diff_m_llm` decimal(38,8) COMMENT '本月当前超小额现金贷类APP安装个数与上上月当前超小额现金贷类APP安装个数的差异值', 
  `ft_app_ins_current_shortterm_loan_diff_m_lm` decimal(38,8) COMMENT '本月当前超小额现金贷类APP安装个数与上月当前超小额现金贷类APP安装个数的差异值', 
  `ft_app_ins_current_shortterm_loan_m_rate` decimal(38,8) COMMENT '30天当前超小额现金贷类APP安装个数的异动率', 
  `ft_app_ins_current_shortterm_loan_std` decimal(38,8) COMMENT '近三个月当前超小额现金贷类APP安装个数的标准差', 
  `ft_app_ins_current_simulator_cnt` decimal(38,8) COMMENT '模拟器类APP当前安装个数', 
  `ft_app_ins_current_system_rate` decimal(38,8) COMMENT '系统工具类app当前安装个数占比', 
  `ft_app_ins_current_tally_cnt` decimal(38,8) COMMENT '记账类APP当前安装个数', 
  `ft_app_ins_current_tally_cnt_diff_m_llm` decimal(38,8) COMMENT '本月当前记账类APP安装个数与上上月当前记账类APP安装个数的差异值', 
  `ft_app_ins_current_tally_cnt_diff_m_lm` decimal(38,8) COMMENT '本月当前记账类APP安装个数与上月当前记账类APP安装个数的差异值', 
  `ft_app_ins_current_tickets_tfidf` decimal(38,8) COMMENT '当前安装购票类app中对相对小众app的偏好程度', 
  `ft_app_ins_current_travel_cnt` decimal(38,8) COMMENT '旅游出行类APP当前安装个数', 
  `ft_app_ins_current_travel_cnt_avg` decimal(38,8) COMMENT '近三个月当前旅游出行类的APP安装的平均个数', 
  `ft_app_ins_current_travel_cnt_m_rate` decimal(38,8) COMMENT '30天当前旅游出行类APP安装个数的异动率', 
  `ft_app_ins_current_travel_tfidf` decimal(38,8) COMMENT '当前安装旅游出行类app中对相对小众app的偏好程度', 
  `ft_app_ins_current_video_cnt` decimal(38,8) COMMENT '影音播放类APP当前安装个数', 
  `ft_app_ins_current_video_cnt_diff_m_llm` decimal(38,8) COMMENT '本月当前影音播放类APP安装个数与上上月当前影音播放类APP安装个数的差异值', 
  `ft_app_ins_current_wifi_rate` decimal(38,8) COMMENT 'WiFi类app当前安装个数占比', 
  `ft_app_ins_current_wifi_tfidf` decimal(38,8) COMMENT '当前安装WiFi类app中对相对小众app的偏好程度', 
  `ft_app_ins_debit_credit_cnt_rate` decimal(38,8) COMMENT '借贷类APP当前与历史安装个数比', 
  `ft_app_ins_finance_cnt_rate` decimal(38,8) COMMENT '金融类APP当前与历史安装个数比', 
  `ft_app_ins_gamble_cnt_rate` decimal(38,8) COMMENT '博彩类APP当前与历史安装个数比', 
  `ft_app_ins_history_bank_cnt` decimal(38,8) COMMENT '银行类APP历史安装个数', 
  `ft_app_ins_history_bank_cnt_diff_m_llm` decimal(38,8) COMMENT '本月历史银行类APP安装个数与上上月历史银行类APP安装个数的差异值', 
  `ft_app_ins_history_bank_cnt_diff_m_lm` decimal(38,8) COMMENT '本月历史银行类APP安装个数与上月历史银行类APP安装个数的差异值', 
  `ft_app_ins_history_cheating_cnt` decimal(38,8) COMMENT '撸羊毛类APP历史安装个数', 
  `ft_app_ins_history_child_rearin_cnt` decimal(38,8) COMMENT '育儿亲子类APP历史安装个数', 
  `ft_app_ins_history_credit_card_cnt` decimal(38,8) COMMENT '信用卡类APP历史安装个数', 
  `ft_app_ins_history_credit_card_cnt_avg` decimal(38,8) COMMENT '近三个月历史信用卡类的APP安装的平均个数', 
  `ft_app_ins_history_credit_card_cnt_diff_m_llm` decimal(38,8) COMMENT '本月历史信用卡类APP安装个数与上上月历史信用卡类APP安装个数的差异值', 
  `ft_app_ins_history_credit_card_cnt_diff_m_lm` decimal(38,8) COMMENT '本月历史信用卡类APP安装个数与上月历史信用卡类APP安装个数的差异值', 
  `ft_app_ins_history_debit_credit_cnt` decimal(38,8) COMMENT '借贷类APP历史安装个数', 
  `ft_app_ins_history_debit_credit_cnt_avg` decimal(38,8) COMMENT '近三个月历史借贷类的APP安装的平均个数', 
  `ft_app_ins_history_debit_credit_cnt_diff_m_llm` decimal(38,8) COMMENT '本月历史借贷类APP安装个数与上上月历史借贷类APP安装个数的差异值', 
  `ft_app_ins_history_debit_credit_cnt_diff_m_lm` decimal(38,8) COMMENT '本月历史借贷类APP安装个数与上月历史借贷类APP安装个数的差异值', 
  `ft_app_ins_history_debit_credit_cnt_std` decimal(38,8) COMMENT '近三个月历史借贷类APP安装个数的标准差', 
  `ft_app_ins_history_discounts_cnt` decimal(38,8) COMMENT '优惠类APP历史安装个数', 
  `ft_app_ins_history_discounts_cnt_avg` decimal(38,8) COMMENT '近三个月历史优惠类的APP安装的平均个数', 
  `ft_app_ins_history_examination_cnt` decimal(38,8) COMMENT '考试学习类APP历史安装个数', 
  `ft_app_ins_history_finance_cnt` decimal(38,8) COMMENT '金融类APP历史安装个数', 
  `ft_app_ins_history_finance_cnt_avg` decimal(38,8) COMMENT '近三个月历史金融类的APP安装的平均个数', 
  `ft_app_ins_history_finance_cnt_diff_m_llm` decimal(38,8) COMMENT '本月历史金融类APP安装个数与上上月历史金融类APP安装个数的差异值', 
  `ft_app_ins_history_finance_cnt_diff_m_lm` decimal(38,8) COMMENT '本月历史金融类APP安装个数与上月历史金融类APP安装个数的差异值', 
  `ft_app_ins_history_finance_cnt_std` decimal(38,8) COMMENT '近三个月历史金融类APP安装个数的标准差', 
  `ft_app_ins_history_fitness_cnt` decimal(38,8) COMMENT '健康运动类APP历史安装个数', 
  `ft_app_ins_history_gamble_cnt` decimal(38,8) COMMENT '博彩类APP历史安装个数', 
  `ft_app_ins_history_gamble_cnt_cv` decimal(38,8) COMMENT '近三月历史博彩类APP安装个数的变异系数', 
  `ft_app_ins_history_gamble_cnt_m_rate` decimal(38,8) COMMENT '30天历史博彩类APP安装个数的异动率', 
  `ft_app_ins_history_game_cnt` decimal(38,8) COMMENT '游戏类APP历史安装个数', 
  `ft_app_ins_history_game_cnt_diff_m_lm` decimal(38,8) COMMENT '本月历史游戏类APP安装个数与上月历史游戏类APP安装个数的差异值', 
  `ft_app_ins_history_gpscheat_cnt` decimal(38,8) COMMENT '虚拟定位类APP历史安装个数', 
  `ft_app_ins_history_imei_alter_cnt` decimal(38,8) COMMENT 'IMEI修改类APP历史安装个数', 
  `ft_app_ins_history_insurance_cnt` decimal(38,8) COMMENT '保险类APP历史安装个数', 
  `ft_app_ins_history_invest_cnt` decimal(38,8) COMMENT '投资类APP历史安装个数', 
  `ft_app_ins_history_invest_cnt_cv` decimal(38,8) COMMENT '近三月历史投资类APP安装个数的变异系数', 
  `ft_app_ins_history_invest_cnt_diff_m_llm` decimal(38,8) COMMENT '本月历史投资类APP安装个数与上上月历史投资类APP安装个数的差异值', 
  `ft_app_ins_history_invest_cnt_m_rate` decimal(38,8) COMMENT '30天历史投资类APP安装个数的异动率', 
  `ft_app_ins_history_life_casual_cnt` decimal(38,8) COMMENT '生活休闲类APP历史安装个数', 
  `ft_app_ins_history_life_casual_cnt_diff_m_lm` decimal(38,8) COMMENT '本月历史生活休闲类APP安装个数与上月历史生活休闲类APP安装个数的差异值', 
  `ft_app_ins_history_live_cnt` decimal(38,8) COMMENT '直播类APP历史安装个数', 
  `ft_app_ins_history_live_cnt_avg` decimal(38,8) COMMENT '近三个月历史直播类的APP安装的平均个数', 
  `ft_app_ins_history_lottery_cnt` decimal(38,8) COMMENT '彩票类APP历史安装个数', 
  `ft_app_ins_history_malicious_cnt` decimal(38,8) COMMENT '恶意呼叫类APP历史安装个数', 
  `ft_app_ins_history_market_cnt` decimal(38,8) COMMENT '商城类APP历史安装个数', 
  `ft_app_ins_history_market_cnt_diff_m_llm` decimal(38,8) COMMENT '本月历史商城类APP安装个数与上上月历史商城类APP安装个数的差异值', 
  `ft_app_ins_history_market_cnt_diff_m_lm` decimal(38,8) COMMENT '本月历史商城类APP安装个数与上月历史商城类APP安装个数的差异值', 
  `ft_app_ins_history_market_cnt_std` decimal(38,8) COMMENT '近三个月历史商城类APP安装个数的标准差', 
  `ft_app_ins_history_messaging_social_cnt` decimal(38,8) COMMENT '通讯社交类APP历史安装个数', 
  `ft_app_ins_history_micro_loan_cnt` decimal(38,8) COMMENT '小额贷款类APP历史安装个数', 
  `ft_app_ins_history_micro_loan_cnt_avg` decimal(38,8) COMMENT '近三个月历史小额贷款类的APP安装的平均个数', 
  `ft_app_ins_history_micro_loan_cnt_diff_m_llm` decimal(38,8) COMMENT '本月历史小额贷款类APP安装个数与上上月历史小额贷款类APP安装个数的差异值', 
  `ft_app_ins_history_micro_loan_cnt_diff_m_lm` decimal(38,8) COMMENT '本月历史小额贷款类APP安装个数与上月历史小额贷款类APP安装个数的差异值', 
  `ft_app_ins_history_micro_loan_cnt_std` decimal(38,8) COMMENT '近三个月历史小额贷款类APP安装个数的标准差', 
  `ft_app_ins_history_money_management_cnt` decimal(38,8) COMMENT '理财类APP历史安装个数', 
  `ft_app_ins_history_money_management_cnt_avg` decimal(38,8) COMMENT '近三个月历史理财类的APP安装的平均个数', 
  `ft_app_ins_history_money_management_cnt_cv` decimal(38,8) COMMENT '近三月历史理财类APP安装个数的变异系数', 
  `ft_app_ins_history_money_management_cnt_diff_m_llm` decimal(38,8) COMMENT '本月历史理财类APP安装个数与上上月历史理财类APP安装个数的差异值', 
  `ft_app_ins_history_money_management_cnt_diff_m_lm` decimal(38,8) COMMENT '本月历史理财类APP安装个数与上月历史理财类APP安装个数的差异值', 
  `ft_app_ins_history_money_management_cnt_m_rate` decimal(38,8) COMMENT '30天历史理财类APP安装个数的异动率', 
  `ft_app_ins_history_news_reading_cnt` decimal(38,8) COMMENT '新闻阅读类APP历史安装个数', 
  `ft_app_ins_history_office_business_cnt` decimal(38,8) COMMENT '办公商务类APP历史安装个数', 
  `ft_app_ins_history_online_gamble_cnt` decimal(38,8) COMMENT '线上博彩类APP历史安装个数', 
  `ft_app_ins_history_online_gamble_cnt_avg` decimal(38,8) COMMENT '近三个月历史线上博彩类的APP安装的平均个数', 
  `ft_app_ins_history_online_gamble_cnt_cv` decimal(38,8) COMMENT '近三月历史线上博彩类APP安装个数的变异系数', 
  `ft_app_ins_history_online_gamble_cnt_m_rate` decimal(38,8) COMMENT '30天历史线上博彩类APP安装个数的异动率', 
  `ft_app_ins_history_online_shopping_cnt` decimal(38,8) COMMENT '网上购物类APP历史安装个数', 
  `ft_app_ins_history_online_shopping_cnt_diff_m_llm` decimal(38,8) COMMENT '本月历史网上购物类APP安装个数与上上月历史网上购物类APP安装个数的差异值', 
  `ft_app_ins_history_online_shopping_cnt_diff_m_lm` decimal(38,8) COMMENT '本月历史网上购物类APP安装个数与上月历史网上购物类APP安装个数的差异值', 
  `ft_app_ins_history_online_shopping_cnt_std` decimal(38,8) COMMENT '近三个月历史网上购物类APP安装个数的标准差', 
  `ft_app_ins_history_payment_cnt` decimal(38,8) COMMENT '支付类APP历史安装个数', 
  `ft_app_ins_history_payment_cnt_avg` decimal(38,8) COMMENT '近三个月历史支付类的APP安装的平均个数', 
  `ft_app_ins_history_payment_cnt_diff_m_llm` decimal(38,8) COMMENT '本月历史支付类APP安装个数与上上月历史支付类APP安装个数的差异值', 
  `ft_app_ins_history_payment_cnt_diff_m_lm` decimal(38,8) COMMENT '本月历史支付类APP安装个数与上月历史支付类APP安装个数的差异值', 
  `ft_app_ins_history_photo_cnt` decimal(38,8) COMMENT '摄影图像类APP历史安装个数', 
  `ft_app_ins_history_risk_cnt` decimal(38,8) COMMENT '风险类APP历史安装个数', 
  `ft_app_ins_history_short_video_cnt` decimal(38,8) COMMENT '短视频类APP历史安装个数', 
  `ft_app_ins_history_shortterm_loan` decimal(38,8) COMMENT '超小额现金贷类APP历史安装个数', 
  `ft_app_ins_history_shortterm_loan_avg` decimal(38,8) COMMENT '近三个月历史超小额现金贷类的APP安装的平均个数', 
  `ft_app_ins_history_shortterm_loan_diff_m_llm` decimal(38,8) COMMENT '本月历史超小额现金贷类APP安装个数与上上月历史超小额现金贷类APP安装个数的差异值', 
  `ft_app_ins_history_shortterm_loan_diff_m_lm` decimal(38,8) COMMENT '本月历史超小额现金贷类APP安装个数与上月历史超小额现金贷类APP安装个数的差异值', 
  `ft_app_ins_history_shortterm_loan_m_rate` decimal(38,8) COMMENT '30天历史超小额现金贷类APP安装个数的异动率', 
  `ft_app_ins_history_shortterm_loan_std` decimal(38,8) COMMENT '近三个月历史超小额现金贷类APP安装个数的标准差', 
  `ft_app_ins_history_simulator_cnt` decimal(38,8) COMMENT '模拟器类APP历史安装个数', 
  `ft_app_ins_history_tally_cnt` decimal(38,8) COMMENT '记账类APP历史安装个数', 
  `ft_app_ins_history_tally_cnt_avg` decimal(38,8) COMMENT '近三个月历史记账类的APP安装的平均个数', 
  `ft_app_ins_history_tally_cnt_cv` decimal(38,8) COMMENT '近三月历史记账类APP安装个数的变异系数', 
  `ft_app_ins_history_tally_cnt_diff_m_llm` decimal(38,8) COMMENT '本月历史记账类APP安装个数与上上月历史记账类APP安装个数的差异值', 
  `ft_app_ins_history_tally_cnt_diff_m_lm` decimal(38,8) COMMENT '本月历史记账类APP安装个数与上月历史记账类APP安装个数的差异值', 
  `ft_app_ins_history_tally_cnt_m_rate` decimal(38,8) COMMENT '30天历史记账类APP安装个数的异动率', 
  `ft_app_ins_history_travel_cnt` decimal(38,8) COMMENT '旅游出行类APP历史安装个数', 
  `ft_app_ins_history_travel_cnt_diff_m_llm` decimal(38,8) COMMENT '本月历史旅游出行类APP安装个数与上上月历史旅游出行类APP安装个数的差异值', 
  `ft_app_ins_history_video_cnt` decimal(38,8) COMMENT '影音播放类APP历史安装个数', 
  `ft_app_ins_insurance_cnt_rate` decimal(38,8) COMMENT '保险类APP当前与历史安装个数比', 
  `ft_app_ins_invest_cnt_rate` decimal(38,8) COMMENT '投资类APP当前与历史安装个数比', 
  `ft_app_ins_lottery_cnt_rate` decimal(38,8) COMMENT '彩票类APP当前与历史安装个数比', 
  `ft_app_ins_micro_loan_cnt_rate` decimal(38,8) COMMENT '小额贷款类APP当前与历史安装个数比', 
  `ft_app_ins_money_management_cnt_rate` decimal(38,8) COMMENT '理财类APP当前与历史安装个数比', 
  `ft_app_ins_online_gamble_cnt_rate` decimal(38,8) COMMENT '线上博彩类APP当前与历史安装个数比', 
  `ft_app_ins_payment_cnt_rate` decimal(38,8) COMMENT '支付类APP当前与历史安装个数比', 
  `ft_app_ins_shortterm_loan_rate` decimal(38,8) COMMENT '超小额现金贷类APP当前与历史安装个数比', 
  `ft_app_ins_tally_cnt_rate` decimal(38,8) COMMENT '记账类APP当前与历史安装个数比', 
  `ft_app_install_category_160000` decimal(38,8) COMMENT '用户近4周新安装app类别:金融理财', 
  `ft_app_newi_12m_financialtransactions_cnt` decimal(38,8) COMMENT '过去12个月金融交易类App新增安装个数', 
  `ft_app_newi_3m_finance_cnt` decimal(38,8) COMMENT '过去3个月金融类App新增安装个数', 
  `ft_app_newi_6m_finance_cnt` decimal(38,8) COMMENT '过去6个月金融类App新增安装个数', 
  `ft_app_newins_1week_cash_loan_rate` decimal(38,8) COMMENT '近1周新增现金贷类app的个数占比', 
  `ft_app_newins_1week_cash_loan_top20_cnt` decimal(38,8) COMMENT '近1周新增现金贷类app在大盘近1周新增现金贷类app top20中的数量', 
  `ft_app_newins_1week_cash_loan_top20_rate` decimal(38,8) COMMENT '近1周新增现金贷类app在大盘近1周新增现金贷类app top20中的比例', 
  `ft_app_newins_1week_cate_cnt` decimal(38,8) COMMENT '近1周新增app的类别个数', 
  `ft_app_newins_1week_cnt` decimal(38,8) COMMENT '近1周新增所有app的个数', 
  `ft_app_newins_1week_cnt_rank_avg` decimal(38,8) COMMENT '近1周新增app对应的新增人数排名平均值', 
  `ft_app_newins_1week_comprehensive_loan_rate` decimal(38,8) COMMENT '近1周新增综合借贷类app的个数占比', 
  `ft_app_newins_1week_comprehensive_loan_top20_cnt` decimal(38,8) COMMENT '近1周新增综合借贷类app在大盘近1周新增综合借贷类app top20中的数量', 
  `ft_app_newins_1week_comprehensive_loan_top20_rate` decimal(38,8) COMMENT '近1周新增综合借贷类app在大盘近1周新增综合借贷类app top20中的比例', 
  `ft_app_newins_1week_debit_credit_rate` decimal(38,8) COMMENT '近1周新增借贷类app的个数占比', 
  `ft_app_newins_1week_debit_credit_top20_cnt` decimal(38,8) COMMENT '近1周新增借贷类app在大盘近1周新增借贷类app top20中的数量', 
  `ft_app_newins_1week_debit_credit_top20_rate` decimal(38,8) COMMENT '近1周新增借贷类app在大盘近1周新增借贷类app top20中的比例', 
  `ft_app_newins_1week_finance_rate` decimal(38,8) COMMENT '近1周新增金融类app的个数占比', 
  `ft_app_newins_1week_has_installment_loan` decimal(38,8) COMMENT '近1周新增的app类别中包含分期贷类', 
  `ft_app_newins_1week_installment_loan_cnt` decimal(38,8) COMMENT '近1周新增分期贷类app的个数', 
  `ft_app_newins_1week_installment_loan_rate` decimal(38,8) COMMENT '近1周新增分期贷类app的个数占比', 
  `ft_app_newins_1week_installment_loan_top20_cnt` decimal(38,8) COMMENT '近1周新增分期贷类app在大盘近1周新增分期贷类app top20中的数量', 
  `ft_app_newins_1week_installment_loan_top20_rate` decimal(38,8) COMMENT '近1周新增分期贷类app在大盘近1周新增分期贷类app top20中的比例', 
  `ft_app_newins_1week_max_cate_cnt` decimal(38,8) COMMENT '近1周新增最多的app类别下app个数', 
  `ft_app_newins_1week_micro_loan_cnt` decimal(38,8) COMMENT '近1周新增小额贷款类app的个数', 
  `ft_app_newins_1week_top50_rate` decimal(38,8) COMMENT '近1周新增app在大盘近1周新增app top50中的比例', 
  `ft_app_newins_2week_cash_loan_cnt` decimal(38,8) COMMENT '近2周新增现金贷类app的个数', 
  `ft_app_newins_2week_cash_loan_rate` decimal(38,8) COMMENT '近2周新增现金贷类app的个数占比', 
  `ft_app_newins_2week_cate_cnt` decimal(38,8) COMMENT '近2周新增app的类别个数', 
  `ft_app_newins_2week_chronic_top20_rate` decimal(38,8) COMMENT '近2周新健康管理类app在大盘近2周新增健康管理类app top20中的比例', 
  `ft_app_newins_2week_comprehensive_loan_cnt` decimal(38,8) COMMENT '近2周新增综合借贷类app的个数', 
  `ft_app_newins_2week_comprehensive_loan_rate` decimal(38,8) COMMENT '近2周新增综合借贷类app的个数占比', 
  `ft_app_newins_2week_debit_credit_cnt` decimal(38,8) COMMENT '近2周新增借贷类app的个数', 
  `ft_app_newins_2week_debit_credit_rate` decimal(38,8) COMMENT '近2周新增借贷类app的个数占比', 
  `ft_app_newins_2week_debit_credit_top20_cnt` decimal(38,8) COMMENT '近2周新增借贷类app在大盘近2周新增借贷类app top20中的数量', 
  `ft_app_newins_2week_has_bitcoin` decimal(38,8) COMMENT '近2周新增的app类别中包含比特币类', 
  `ft_app_newins_2week_has_installment_loan` decimal(38,8) COMMENT '近2周新增的app类别中包含分期贷类', 
  `ft_app_newins_2week_has_micro_loan` decimal(38,8) COMMENT '近2周新增的app类别中包含小额贷款类', 
  `ft_app_newins_2week_installment_loan_cnt` decimal(38,8) COMMENT '近2周新增分期贷类app的个数', 
  `ft_app_newins_2week_installment_loan_rate` decimal(38,8) COMMENT '近2周新增分期贷类app的个数占比', 
  `ft_app_newins_2week_max_cate_bitcoin` decimal(38,8) COMMENT '近2周新增最多的app类别是比特币类', 
  `ft_app_newins_2week_max_cate_installment_loan` decimal(38,8) COMMENT '近2周新增最多的app类别是分期贷类', 
  `ft_app_newins_2week_max_cate_micro_loan` decimal(38,8) COMMENT '近2周新增最多的app类别是小额贷款类', 
  `ft_app_newins_2week_max_cate_shortterm_loan` decimal(38,8) COMMENT '近2周新增最多的app类别是超小额类', 
  `ft_app_newins_2week_micro_loan_cnt` decimal(38,8) COMMENT '近2周新增小额贷款类app的个数', 
  `ft_app_newins_2week_shortterm_loan_cnt` decimal(38,8) COMMENT '近2周新增超小额类app的个数', 
  `ft_app_newins_2week_system_rate` decimal(38,8) COMMENT '近2周新增系统工具类app的个数占比', 
  `ft_app_newins_4week_cash_loan_cnt` decimal(38,8) COMMENT '近4周新增现金贷类app的个数', 
  `ft_app_newins_4week_cash_loan_rate` decimal(38,8) COMMENT '近4周新增现金贷类app的个数占比', 
  `ft_app_newins_4week_cash_loan_top20_cnt` decimal(38,8) COMMENT '近4周新增现金贷类app在大盘近4周新增现金贷类app top20中的数量', 
  `ft_app_newins_4week_cash_loan_top20_rate` decimal(38,8) COMMENT '近4周新增现金贷类app在大盘近4周新增现金贷类app top20中的比例', 
  `ft_app_newins_4week_cate_cnt` decimal(38,8) COMMENT '近4周新增app的类别个数', 
  `ft_app_newins_4week_cnt` decimal(38,8) COMMENT '近4周新增所有app的个数', 
  `ft_app_newins_4week_comprehensive_loan_cnt` decimal(38,8) COMMENT '近4周新增综合借贷类app的个数', 
  `ft_app_newins_4week_comprehensive_loan_rate` decimal(38,8) COMMENT '近4周新增综合借贷类app的个数占比', 
  `ft_app_newins_4week_comprehensive_loan_top20_cnt` decimal(38,8) COMMENT '近4周新增综合借贷类app在大盘近4周新增综合借贷类app top20中的数量', 
  `ft_app_newins_4week_comprehensive_loan_top20_rate` decimal(38,8) COMMENT '近4周新增综合借贷类app在大盘近4周新增综合借贷类app top20中的比例', 
  `ft_app_newins_4week_debit_credit_cnt` decimal(38,8) COMMENT '近4周新增借贷类app的个数', 
  `ft_app_newins_4week_debit_credit_rate` decimal(38,8) COMMENT '近4周新增借贷类app的个数占比', 
  `ft_app_newins_4week_debit_credit_top20_cnt` decimal(38,8) COMMENT '近4周新增借贷类app在大盘近4周新增借贷类app top20中的数量', 
  `ft_app_newins_4week_debit_credit_top20_rate` decimal(38,8) COMMENT '近4周新增借贷类app在大盘近4周新增借贷类app top20中的比例', 
  `ft_app_newins_4week_finance_cnt` decimal(38,8) COMMENT '近4周新增金融类app的个数', 
  `ft_app_newins_4week_has_installment_loan` decimal(38,8) COMMENT '近4周新增的app类别中包含分期贷类', 
  `ft_app_newins_4week_installment_loan_cnt` decimal(38,8) COMMENT '近4周新增分期贷类app的个数', 
  `ft_app_newins_4week_installment_loan_rate` decimal(38,8) COMMENT '近4周新增分期贷类app的个数占比', 
  `ft_app_newins_4week_installment_loan_top20_cnt` decimal(38,8) COMMENT '近4周新增分期贷类app在大盘近4周新增分期贷类app top20中的数量', 
  `ft_app_newins_4week_installment_loan_top20_rate` decimal(38,8) COMMENT '近4周新增分期贷类app在大盘近4周新增分期贷类app top20中的比例', 
  `ft_app_newins_4week_marriage_cnt_change_status` decimal(38,8) COMMENT '用户近4周每7天婚恋类app新增个数的变化状态(趋势因子)', 
  `ft_app_newins_4week_micro_loan_cnt` decimal(38,8) COMMENT '近4周新增小额贷款类app的个数', 
  `ft_app_newins_4week_micro_loan_rate` decimal(38,8) COMMENT '近4周新增小额贷款类app的个数占比', 
  `ft_app_newins_4week_micro_loan_top20_cnt` decimal(38,8) COMMENT '近4周新增小额贷款类app在大盘近4周新增小额贷款类app top20中的数量', 
  `ft_app_newins_4week_micro_loan_top20_rate` decimal(38,8) COMMENT '近4周新增小额贷款类app在大盘近4周新增小额贷款类app top20中的比例', 
  `ft_app_newins_4week_shortterm_loan_cnt` decimal(38,8) COMMENT '近4周新增超小额类app的个数', 
  `ft_app_newins_4week_shortterm_loan_rate` decimal(38,8) COMMENT '近4周新增超小额类app的个数占比', 
  `ft_app_newins_4week_shortterm_loan_top20_cnt` decimal(38,8) COMMENT '近4周新增超小额类app在大盘近4周新增超小额类app top20中的数量', 
  `ft_app_newins_4week_system_rate` decimal(38,8) COMMENT '近4周新增系统工具类app的个数占比', 
  `ft_app_newins_8week_cash_loan_cnt` decimal(38,8) COMMENT '近8周新增现金贷类app的个数', 
  `ft_app_newins_8week_cash_loan_rate` decimal(38,8) COMMENT '近8周新增现金贷类app的个数占比', 
  `ft_app_newins_8week_cash_loan_top20_cnt` decimal(38,8) COMMENT '近8周新增现金贷类app在大盘近8周新增现金贷类app top20中的数量', 
  `ft_app_newins_8week_cash_loan_top20_rate` decimal(38,8) COMMENT '近8周新增现金贷类app在大盘近8周新增现金贷类app top20中的比例', 
  `ft_app_newins_8week_cate_cnt` decimal(38,8) COMMENT '近8周新增app的类别个数', 
  `ft_app_newins_8week_cnt` decimal(38,8) COMMENT '近8周新增所有app的个数', 
  `ft_app_newins_8week_cnt_avg` decimal(38,8) COMMENT '近8周每周新增app的平均个数', 
  `ft_app_newins_8week_cnt_cv` decimal(38,8) COMMENT '近8周每周新增app的变异系数', 
  `ft_app_newins_8week_cnt_m_rate` decimal(38,8) COMMENT '近8周每周新增app的异动率', 
  `ft_app_newins_8week_comprehensive_loan_cnt` decimal(38,8) COMMENT '近8周新增综合借贷类app的个数', 
  `ft_app_newins_8week_comprehensive_loan_cnt_avg` decimal(38,8) COMMENT '近8周每周新增综合借贷类app的平均个数', 
  `ft_app_newins_8week_comprehensive_loan_cnt_cv` decimal(38,8) COMMENT '近8周每周新增综合借贷类app的变异系数', 
  `ft_app_newins_8week_comprehensive_loan_cnt_m_rate` decimal(38,8) COMMENT '近8周新增综合借贷类app的异动率', 
  `ft_app_newins_8week_comprehensive_loan_rate` decimal(38,8) COMMENT '近8周新增综合借贷类app的个数占比', 
  `ft_app_newins_8week_comprehensive_loan_top20_cnt` decimal(38,8) COMMENT '近8周新增综合借贷类app在大盘近8周新增综合借贷类app top20中的数量', 
  `ft_app_newins_8week_comprehensive_loan_top20_rate` decimal(38,8) COMMENT '近8周新增综合借贷类app在大盘近8周新增综合借贷类app top20中的比例', 
  `ft_app_newins_8week_debit_credit_cnt` decimal(38,8) COMMENT '近8周新增借贷类app的个数', 
  `ft_app_newins_8week_debit_credit_rate` decimal(38,8) COMMENT '近8周新增借贷类app的个数占比', 
  `ft_app_newins_8week_debit_credit_top20_cnt` decimal(38,8) COMMENT '近8周新增借贷类app在大盘近8周新增借贷类app top20中的数量', 
  `ft_app_newins_8week_debit_credit_top20_rate` decimal(38,8) COMMENT '近8周新增借贷类app在大盘近8周新增借贷类app top20中的比例', 
  `ft_app_newins_8week_finance_cnt` decimal(38,8) COMMENT '近8周新增金融类app的个数', 
  `ft_app_newins_8week_fitness_cnt_avg` decimal(38,8) COMMENT '近8周每周新增健康运动类app的平均个数', 
  `ft_app_newins_8week_game_cnt_std` decimal(38,8) COMMENT '近8周每周新增游戏类app的标准差', 
  `ft_app_newins_8week_has_installment_loan` decimal(38,8) COMMENT '近8周新增的app类别中包含分期贷类', 
  `ft_app_newins_8week_installment_loan_cnt` decimal(38,8) COMMENT '近8周新增分期贷类app的个数', 
  `ft_app_newins_8week_installment_loan_rate` decimal(38,8) COMMENT '近8周新增分期贷类app的个数占比', 
  `ft_app_newins_8week_installment_loan_top20_cnt` decimal(38,8) COMMENT '近8周新增分期贷类app在大盘近8周新增分期贷类app top20中的数量', 
  `ft_app_newins_8week_installment_loan_top20_rate` decimal(38,8) COMMENT '近8周新增分期贷类app在大盘近8周新增分期贷类app top20中的比例', 
  `ft_app_newins_8week_insurance_cnt_std` decimal(38,8) COMMENT '近8周每周新增保险类app的标准差', 
  `ft_app_newins_8week_invest_cnt_avg` decimal(38,8) COMMENT '近8周每周新增投资类app的平均个数', 
  `ft_app_newins_8week_invest_cnt_cv` decimal(38,8) COMMENT '近8周每周新增投资类app的变异系数', 
  `ft_app_newins_8week_invest_cnt_m_rate` decimal(38,8) COMMENT '近8周新增投资类app的异动率', 
  `ft_app_newins_8week_invest_cnt_std` decimal(38,8) COMMENT '近8周每周新增投资类app的标准差', 
  `ft_app_newins_8week_karaoke_cnt_std` decimal(38,8) COMMENT '近8周每周新增K歌类app的标准差', 
  `ft_app_newins_8week_learning_cnt_cv` decimal(38,8) COMMENT '近8周每周新增学习类app的变异系数', 
  `ft_app_newins_8week_learning_cnt_m_rate` decimal(38,8) COMMENT '近8周新增学习类app的异动率', 
  `ft_app_newins_8week_learning_cnt_std` decimal(38,8) COMMENT '近8周每周新增学习类app的标准差', 
  `ft_app_newins_8week_life_casual_cnt_cv` decimal(38,8) COMMENT '近8周每周新增生活休闲类app的变异系数', 
  `ft_app_newins_8week_live_cnt_cv` decimal(38,8) COMMENT '近8周每周新增直播类app的变异系数', 
  `ft_app_newins_8week_marriage_cnt_avg` decimal(38,8) COMMENT '近8周每周新增婚恋类app的平均个数', 
  `ft_app_newins_8week_messaging_social_cnt_avg` decimal(38,8) COMMENT '近8周每周新增通讯社交类app的平均个数', 
  `ft_app_newins_8week_messaging_social_cnt_cv` decimal(38,8) COMMENT '近8周每周新增通讯社交类app的变异系数', 
  `ft_app_newins_8week_messaging_social_cnt_m_rate` decimal(38,8) COMMENT '近8周新增通讯社交类app的异动率', 
  `ft_app_newins_8week_messaging_social_cnt_std` decimal(38,8) COMMENT '近8周每周新增通讯社交类app的标准差', 
  `ft_app_newins_8week_micro_loan_cnt` decimal(38,8) COMMENT '近8周新增小额贷款类app的个数', 
  `ft_app_newins_8week_micro_loan_rate` decimal(38,8) COMMENT '近8周新增小额贷款类app的个数占比', 
  `ft_app_newins_8week_micro_loan_top20_cnt` decimal(38,8) COMMENT '近8周新增小额贷款类app在大盘近8周新增小额贷款类app top20中的数量', 
  `ft_app_newins_8week_micro_loan_top20_rate` decimal(38,8) COMMENT '近8周新增小额贷款类app在大盘近8周新增小额贷款类app top20中的比例', 
  `ft_app_newins_8week_news_cnt_cv` decimal(38,8) COMMENT '近8周每周新增新闻资讯类app的变异系数', 
  `ft_app_newins_8week_news_reading_cnt_std` decimal(38,8) COMMENT '近8周每周新增新闻阅读类app的标准差', 
  `ft_app_newins_8week_online_shopping_cnt_cv` decimal(38,8) COMMENT '近8周每周新增网上购物类app的变异系数', 
  `ft_app_newins_8week_power_saving_cnt_avg` decimal(38,8) COMMENT '近8周每周新增省电类app的平均个数', 
  `ft_app_newins_8week_power_saving_cnt_std` decimal(38,8) COMMENT '近8周每周新增省电类app的标准差', 
  `ft_app_newins_8week_safety_cnt_avg` decimal(38,8) COMMENT '近8周每周新增安全类app的平均个数', 
  `ft_app_newins_8week_safety_cnt_std` decimal(38,8) COMMENT '近8周每周新增安全类app的标准差', 
  `ft_app_newins_8week_shortterm_loan_cnt` decimal(38,8) COMMENT '近8周新增超小额类app的个数', 
  `ft_app_newins_8week_shortterm_loan_rate` decimal(38,8) COMMENT '近8周新增超小额类app的个数占比', 
  `ft_app_newins_8week_shortterm_loan_top20_cnt` decimal(38,8) COMMENT '近8周新增超小额类app在大盘近8周新增超小额类app top20中的数量', 
  `ft_app_newins_8week_system_cnt_cv` decimal(38,8) COMMENT '近8周每周新增系统工具类app的变异系数', 
  `ft_app_newins_8week_system_cnt_std` decimal(38,8) COMMENT '近8周每周新增系统工具类app的标准差', 
  `ft_app_newins_8week_system_rate` decimal(38,8) COMMENT '近8周新增系统工具类app的个数占比', 
  `ft_app_newins_8week_video_cnt_avg` decimal(38,8) COMMENT '近8周每周新增影音播放类app的平均个数', 
  `ft_app_newins_8week_video_cnt_change_status` decimal(38,8) COMMENT '用户近8周每7天影音播放类app新增个数的变化状态(趋势因子)', 
  `ft_app_newins_8week_video_cnt_cv` decimal(38,8) COMMENT '近8周每周新增影音播放类app的变异系数', 
  `ft_app_newins_8week_video_cnt_m_rate` decimal(38,8) COMMENT '近8周新增影音播放类app的异动率', 
  `ft_app_newins_8week_video_cnt_std` decimal(38,8) COMMENT '近8周每周新增影音播放类app的标准差', 
  `ft_app_newui_3m_makingfriends_cnt` decimal(38,8) COMMENT '过去3个月交友类App新增卸载个数', 
  `ft_app_unins_1week_comprehensive_loan_cnt` decimal(38,8) COMMENT '近1周卸载综合借贷类app的个数', 
  `ft_app_unins_1week_debit_credit_cnt` decimal(38,8) COMMENT '近1周卸载借贷类app的个数', 
  `ft_app_unins_1week_finance_cnt` decimal(38,8) COMMENT '近1周卸载金融类app的个数', 
  `ft_app_unins_1week_max_cate_cnt` decimal(38,8) COMMENT '近1周卸载最多的app类别下app个数', 
  `ft_app_unins_1week_micro_loan_cnt` decimal(38,8) COMMENT '近1周卸载小额贷款类app的个数', 
  `ft_app_unins_2week_cash_loan_cnt` decimal(38,8) COMMENT '近2周卸载现金贷类app的个数', 
  `ft_app_unins_2week_cnt_rank_avg` decimal(38,8) COMMENT '近2周卸载app对应的卸载人数排名平均值', 
  `ft_app_unins_2week_comprehensive_loan_cnt` decimal(38,8) COMMENT '近2周卸载综合借贷类app的个数', 
  `ft_app_unins_2week_comprehensive_loan_top20_rate` decimal(38,8) COMMENT '近2周卸载综合借贷类app在大盘近2周卸载综合借贷类app top20中的比例', 
  `ft_app_unins_2week_debit_credit_cnt` decimal(38,8) COMMENT '近2周卸载借贷类app的个数', 
  `ft_app_unins_2week_debit_credit_top20_rate` decimal(38,8) COMMENT '近2周卸载借贷类app在大盘近2周卸载借贷类app top20中的比例', 
  `ft_app_unins_2week_finance_cnt` decimal(38,8) COMMENT '近2周卸载金融类app的个数', 
  `ft_app_unins_2week_has_installment_loan` decimal(38,8) COMMENT '近2周卸载的app类别中包含分期贷类', 
  `ft_app_unins_2week_installment_loan_cnt` decimal(38,8) COMMENT '近2周卸载分期贷类app的个数', 
  `ft_app_unins_2week_installment_loan_rate` decimal(38,8) COMMENT '近2周卸载分期贷类app的个数占比', 
  `ft_app_unins_2week_installment_loan_top20_cnt` decimal(38,8) COMMENT '近2周卸载分期贷类app在大盘近2周卸载分期贷类app top20中的数量', 
  `ft_app_unins_2week_installment_loan_top20_rate` decimal(38,8) COMMENT '近2周卸载分期贷类app在大盘近2周卸载分期贷类app top20中的比例', 
  `ft_app_unins_2week_max_cate_cnt` decimal(38,8) COMMENT '近2周卸载最多的app类别下app个数', 
  `ft_app_unins_2week_micro_loan_cnt` decimal(38,8) COMMENT '近2周卸载小额贷款类app的个数', 
  `ft_app_unins_2week_micro_loan_rate` decimal(38,8) COMMENT '近2周卸载小额贷款类app的个数占比', 
  `ft_app_unins_2week_micro_loan_top20_cnt` decimal(38,8) COMMENT '近2周卸载小额贷款类app在大盘近2周卸载小额贷款类app top20中的数量', 
  `ft_app_unins_2week_shortterm_loan_cnt` decimal(38,8) COMMENT '近2周卸载超小额类app的个数', 
  `ft_app_unins_2week_shortterm_loan_top20_cnt` decimal(38,8) COMMENT '近2周卸载超小额类app在大盘近2周卸载超小额类app top20中的数量', 
  `ft_app_unins_4week_cash_loan_cnt` decimal(38,8) COMMENT '近4周卸载现金贷类app的个数', 
  `ft_app_unins_4week_cash_loan_top20_cnt` decimal(38,8) COMMENT '近4周卸载现金贷类app在大盘近4周卸载现金贷类app top20中的数量', 
  `ft_app_unins_4week_cash_loan_top20_rate` decimal(38,8) COMMENT '近4周卸载现金贷类app在大盘近4周卸载现金贷类app top20中的比例', 
  `ft_app_unins_4week_cate_cnt` decimal(38,8) COMMENT '用户近4周卸载app的类别个数', 
  `ft_app_unins_4week_comprehensive_loan_cnt` decimal(38,8) COMMENT '近4周卸载综合借贷类app的个数', 
  `ft_app_unins_4week_comprehensive_loan_top20_cnt` decimal(38,8) COMMENT '近4周卸载综合借贷类app在大盘近4周卸载综合借贷类app top20中的数量', 
  `ft_app_unins_4week_comprehensive_loan_top20_rate` decimal(38,8) COMMENT '近4周卸载综合借贷类app在大盘近4周卸载综合借贷类app top20中的比例', 
  `ft_app_unins_4week_debit_credit_cnt` decimal(38,8) COMMENT '近4周卸载借贷类app的个数', 
  `ft_app_unins_4week_debit_credit_top20_cnt` decimal(38,8) COMMENT '近4周卸载借贷类app在大盘近4周卸载借贷类app top20中的数量', 
  `ft_app_unins_4week_debit_credit_top20_rate` decimal(38,8) COMMENT '近4周卸载借贷类app在大盘近4周卸载借贷类app top20中的比例', 
  `ft_app_unins_4week_has_installment_loan` decimal(38,8) COMMENT '近4周卸载的app类别中包含分期贷类', 
  `ft_app_unins_4week_installment_loan_cnt` decimal(38,8) COMMENT '近4周卸载分期贷类app的个数', 
  `ft_app_unins_4week_installment_loan_cnt_change_status` decimal(38,8) COMMENT '用户近4周每7天分期贷类app卸载个数的变化状态(趋势因子)', 
  `ft_app_unins_4week_installment_loan_rate` decimal(38,8) COMMENT '近4周卸载分期贷类app的个数占比', 
  `ft_app_unins_4week_installment_loan_top20_cnt` decimal(38,8) COMMENT '近4周卸载分期贷类app在大盘近4周卸载分期贷类app top20中的数量', 
  `ft_app_unins_4week_installment_loan_top20_rate` decimal(38,8) COMMENT '近4周卸载分期贷类app在大盘近4周卸载分期贷类app top20中的比例', 
  `ft_app_unins_4week_micro_loan_cnt` decimal(38,8) COMMENT '近4周卸载小额贷款类app的个数', 
  `ft_app_unins_4week_shortterm_loan_cnt` decimal(38,8) COMMENT '近4周卸载超小额类app的个数', 
  `ft_app_unins_8week_cash_loan_cnt` decimal(38,8) COMMENT '近8周卸载现金贷类app的个数', 
  `ft_app_unins_8week_cash_loan_cnt_change_status` decimal(38,8) COMMENT '用户近8周每7天现金贷类app卸载个数的变化状态(趋势因子)', 
  `ft_app_unins_8week_cash_loan_top20_cnt` decimal(38,8) COMMENT '近8周卸载现金贷类app在大盘近8周卸载现金贷类app top20中的数量', 
  `ft_app_unins_8week_cash_loan_top20_rate` decimal(38,8) COMMENT '近8周卸载现金贷类app在大盘近8周卸载现金贷类app top20中的比例', 
  `ft_app_unins_8week_cnt` decimal(38,8) COMMENT '近8周卸载所有app的个数', 
  `ft_app_unins_8week_comprehensive_loan_cnt` decimal(38,8) COMMENT '近8周卸载综合借贷类app的个数', 
  `ft_app_unins_8week_comprehensive_loan_top20_cnt` decimal(38,8) COMMENT '近8周卸载综合借贷类app在大盘近8周卸载综合借贷类app top20中的数量', 
  `ft_app_unins_8week_comprehensive_loan_top20_rate` decimal(38,8) COMMENT '近8周卸载综合借贷类app在大盘近8周卸载综合借贷类app top20中的比例', 
  `ft_app_unins_8week_debit_credit_cnt` decimal(38,8) COMMENT '近8周卸载借贷类app的个数', 
  `ft_app_unins_8week_debit_credit_cnt_change_status` decimal(38,8) COMMENT '用户近8周每7天借贷类app卸载个数的变化状态(趋势因子)', 
  `ft_app_unins_8week_debit_credit_top20_cnt` decimal(38,8) COMMENT '近8周卸载借贷类app在大盘近8周卸载借贷类app top20中的数量', 
  `ft_app_unins_8week_debit_credit_top20_rate` decimal(38,8) COMMENT '近8周卸载借贷类app在大盘近8周卸载借贷类app top20中的比例', 
  `ft_app_unins_8week_finance_cnt` decimal(38,8) COMMENT '近8周卸载金融类app的个数', 
  `ft_app_unins_8week_finance_top20_rate` decimal(38,8) COMMENT '近8周卸载金融类app在大盘近8周卸载金融类app top20中的比例', 
  `ft_app_unins_8week_has_installment_loan` decimal(38,8) COMMENT '近8周卸载的app类别中包含分期贷类', 
  `ft_app_unins_8week_installment_loan_cnt` decimal(38,8) COMMENT '近8周卸载分期贷类app的个数', 
  `ft_app_unins_8week_installment_loan_cnt_change_status` decimal(38,8) COMMENT '用户近8周每7天分期贷类app卸载个数的变化状态(趋势因子)', 
  `ft_app_unins_8week_installment_loan_rate` decimal(38,8) COMMENT '近8周卸载分期贷类app的个数占比', 
  `ft_app_unins_8week_installment_loan_top20_cnt` decimal(38,8) COMMENT '近8周卸载分期贷类app在大盘近8周卸载分期贷类app top20中的数量', 
  `ft_app_unins_8week_installment_loan_top20_rate` decimal(38,8) COMMENT '近8周卸载分期贷类app在大盘近8周卸载分期贷类app top20中的比例', 
  `ft_app_unins_8week_life_casual_rate` decimal(38,8) COMMENT '近8周卸载生活休闲类app的个数占比', 
  `ft_app_unins_8week_micro_loan_cnt` decimal(38,8) COMMENT '近8周卸载小额贷款类app的个数', 
  `ft_app_unins_8week_micro_loan_cnt_change_status` decimal(38,8) COMMENT '用户近8周每7天小额贷款类app卸载个数的变化状态(趋势因子)', 
  `ft_app_unins_8week_micro_loan_top20_cnt` decimal(38,8) COMMENT '近8周卸载小额贷款类app在大盘近8周卸载小额贷款类app top20中的数量', 
  `ft_app_unins_8week_micro_loan_top20_rate` decimal(38,8) COMMENT '近8周卸载小额贷款类app在大盘近8周卸载小额贷款类app top20中的比例', 
  `ft_app_unins_8week_shortterm_loan_cnt` decimal(38,8) COMMENT '近8周卸载超小额类app的个数', 
  `ft_app_unins_8week_shortterm_loan_top20_cnt` decimal(38,8) COMMENT '近8周卸载超小额类app在大盘近8周卸载超小额类app top20中的数量', 
  `ft_app_uninstall_category_160000` decimal(38,8) COMMENT '用户近4周卸载app类别_金融理财', 
  `ft_app_update_12m_comprehensiveloan_cnt` decimal(38,8) COMMENT '过去12个月综合贷款类App更新个数', 
  `ft_app_update_12m_hy1_comprehensiveloan_cnt` decimal(38,8) COMMENT '从过去开始第1个半年综合贷款类App更新个数', 
  `ft_app_update_12m_hy1_loannormal_cnt` decimal(38,8) COMMENT '从过去开始第1个半年普通贷款类App更新个数', 
  `ft_app_update_12m_hy1_officialbussiness_cnt` decimal(38,8) COMMENT '从过去开始第1个半年官方商务类App更新个数', 
  `ft_app_update_12m_hy1_paydayloan_cnt` decimal(38,8) COMMENT '从过去开始第1个半年发薪日贷款类App更新个数', 
  `ft_app_update_12m_hy1_riskrule48_cnt` decimal(38,8) COMMENT '从过去开始第1个半年命中风险规则48的App更新个数', 
  `ft_app_update_12m_hy1_riskrule54_cnt` decimal(38,8) COMMENT '从过去开始第1个半年命中风险规则54的App更新个数', 
  `ft_app_update_12m_hy2_comprehensiveloan_cnt` decimal(38,8) COMMENT '从过去开始第2个半年综合贷款类App更新个数', 
  `ft_app_update_12m_hy2_loannormal_cnt` decimal(38,8) COMMENT '从过去开始第2个半年普通贷款类App更新个数', 
  `ft_app_update_12m_hy2_officialbussiness_cnt` decimal(38,8) COMMENT '从过去开始第2个半年官方商务类App更新个数', 
  `ft_app_update_12m_hy2_paydayloan_cnt` decimal(38,8) COMMENT '从过去开始第2个半年发薪日贷款类App更新个数', 
  `ft_app_update_12m_hy2_riskrule48_cnt` decimal(38,8) COMMENT '从过去开始第2个半年命中风险规则48的App更新个数', 
  `ft_app_update_12m_hy2_riskrule54_cnt` decimal(38,8) COMMENT '从过去开始第2个半年命中风险规则54的App更新个数', 
  `ft_app_update_12m_hy2_riskrule58_cnt` decimal(38,8) COMMENT '从过去开始第2个半年命中风险规则58的App更新个数', 
  `ft_app_update_12m_hy2_riskrule62_cnt` decimal(38,8) COMMENT '从过去开始第2个半年命中风险规则62的App更新个数', 
  `ft_app_update_12m_loannormal_cnt` decimal(38,8) COMMENT '过去12个月普通贷款类App更新个数', 
  `ft_app_update_12m_m10_comprehensiveloan_cnt` decimal(38,8) COMMENT '往前第10个自然月综合贷款类App更新个数', 
  `ft_app_update_12m_m10_loannormal_cnt` decimal(38,8) COMMENT '往前第10个自然月普通贷款类App更新个数', 
  `ft_app_update_12m_m10_riskrule48_cnt` decimal(38,8) COMMENT '往前第10月命中风险规则48的APP更新个数', 
  `ft_app_update_12m_m10_riskrule54_cnt` decimal(38,8) COMMENT '往前第10月命中风险规则54的APP更新个数', 
  `ft_app_update_12m_m11_comprehensiveloan_cnt` decimal(38,8) COMMENT '往前第11个自然月综合贷款类App更新个数', 
  `ft_app_update_12m_m11_loannormal_cnt` decimal(38,8) COMMENT '往前第11个自然月普通贷款类App更新个数', 
  `ft_app_update_12m_m11_riskrule48_cnt` decimal(38,8) COMMENT '往前第11月命中风险规则48的APP更新个数', 
  `ft_app_update_12m_m11_riskrule54_cnt` decimal(38,8) COMMENT '往前第11月命中风险规则54的APP更新个数', 
  `ft_app_update_12m_m5_riskrule48_cnt` decimal(38,8) COMMENT '往前第5月命中风险规则48的APP更新个数', 
  `ft_app_update_12m_m6_comprehensiveloan_cnt` decimal(38,8) COMMENT '往前第6个自然月综合贷款类App更新个数', 
  `ft_app_update_12m_m6_loannormal_cnt` decimal(38,8) COMMENT '往前第6个自然月普通贷款类App更新个数', 
  `ft_app_update_12m_m6_riskrule54_cnt` decimal(38,8) COMMENT '往前第6月命中风险规则54的APP更新个数', 
  `ft_app_update_12m_m7_comprehensiveloan_cnt` decimal(38,8) COMMENT '往前第7个自然月综合贷款类App更新个数', 
  `ft_app_update_12m_m7_loannormal_cnt` decimal(38,8) COMMENT '往前第7个自然月普通贷款类App更新个数', 
  `ft_app_update_12m_m7_riskrule48_cnt` decimal(38,8) COMMENT '往前第7月命中风险规则48的APP更新个数', 
  `ft_app_update_12m_m7_riskrule54_cnt` decimal(38,8) COMMENT '往前第7月命中风险规则54的APP更新个数', 
  `ft_app_update_12m_m7_riskrule62_cnt` decimal(38,8) COMMENT '往前第7月命中风险规则62的APP更新个数', 
  `ft_app_update_12m_m8_comprehensiveloan_cnt` decimal(38,8) COMMENT '往前第8个自然月综合贷款类App更新个数', 
  `ft_app_update_12m_m8_loannormal_cnt` decimal(38,8) COMMENT '往前第8个自然月普通贷款类App更新个数', 
  `ft_app_update_12m_m8_paydayloan_cnt` decimal(38,8) COMMENT '往前第8个自然月发薪日贷款类App更新个数', 
  `ft_app_update_12m_m8_riskrule48_cnt` decimal(38,8) COMMENT '往前第8月命中风险规则48的APP更新个数', 
  `ft_app_update_12m_m8_riskrule54_cnt` decimal(38,8) COMMENT '往前第8月命中风险规则54的APP更新个数', 
  `ft_app_update_12m_m8_riskrule62_cnt` decimal(38,8) COMMENT '往前第8月命中风险规则62的APP更新个数', 
  `ft_app_update_12m_m9_comprehensiveloan_cnt` decimal(38,8) COMMENT '往前第9个自然月综合贷款类App更新个数', 
  `ft_app_update_12m_m9_loannormal_cnt` decimal(38,8) COMMENT '往前第9个自然月普通贷款类App更新个数', 
  `ft_app_update_12m_m9_officialbussiness_cnt` decimal(38,8) COMMENT '往前第9个自然月官方商务类App更新个数', 
  `ft_app_update_12m_m9_riskrule48_cnt` decimal(38,8) COMMENT '往前第9月命中风险规则48的APP更新个数', 
  `ft_app_update_12m_m9_riskrule54_cnt` decimal(38,8) COMMENT '往前第9月命中风险规则54的APP更新个数', 
  `ft_app_update_12m_m9_riskrule62_cnt` decimal(38,8) COMMENT '往前第9月命中风险规则62的APP更新个数', 
  `ft_app_update_12m_officialbussiness_cnt` decimal(38,8) COMMENT '过去12个月官方商务类App更新个数', 
  `ft_app_update_12m_paydayloan_cnt` decimal(38,8) COMMENT '过去12个月发薪日贷款类App更新个数', 
  `ft_app_update_12m_riskrule48_cnt` decimal(38,8) COMMENT '过去12个月命中风险规则48的App更新个数', 
  `ft_app_update_12m_riskrule54_cnt` decimal(38,8) COMMENT '过去12个月命中风险规则54的App更新个数', 
  `ft_app_update_12m_riskrule58_cnt` decimal(38,8) COMMENT '过去12个月命中风险规则58的App更新个数', 
  `ft_app_update_3m_comprehensiveloan_cnt` decimal(38,8) COMMENT '过去3个月综合贷款类App更新个数', 
  `ft_app_update_3m_loannormal_cnt` decimal(38,8) COMMENT '过去3个月普通贷款类App更新个数', 
  `ft_app_update_3m_riskrule48_cnt` decimal(38,8) COMMENT '过去3个月命中风险规则48的App更新个数', 
  `ft_app_update_6m_comprehensiveloan_cnt` decimal(38,8) COMMENT '过去6个月综合贷款类App更新个数', 
  `ft_app_update_6m_loannormal_cnt` decimal(38,8) COMMENT '过去6个月普通贷款类App更新个数', 
  `ft_app_update_6m_officialbussiness_cnt` decimal(38,8) COMMENT '过去6个月官方商务类App更新个数', 
  `ft_app_update_6m_paydayloan_cnt` decimal(38,8) COMMENT '过去6个月发薪日贷款类App更新个数', 
  `ft_app_update_6m_q1_comprehensiveloan_cnt` decimal(38,8) COMMENT '从过去开始第1个季度综合贷款类App更新个数', 
  `ft_app_update_6m_q1_loannormal_cnt` decimal(38,8) COMMENT '从过去开始第1个季度普通贷款类App更新个数', 
  `ft_app_update_6m_q1_riskrule48_cnt` decimal(38,8) COMMENT '从过去开始第1个季度命中风险规则48的App更新个数', 
  `ft_app_update_6m_q2_comprehensiveloan_cnt` decimal(38,8) COMMENT '从过去开始第2个季度综合贷款类App更新个数', 
  `ft_app_update_6m_q2_loannormal_cnt` decimal(38,8) COMMENT '从过去开始第2个季度普通贷款类App更新个数', 
  `ft_app_update_6m_q2_officialbussiness_cnt` decimal(38,8) COMMENT '从过去开始第2个季度官方商务类App更新个数', 
  `ft_app_update_6m_q2_paydayloan_cnt` decimal(38,8) COMMENT '从过去开始第2个季度发薪日贷款类App更新个数', 
  `ft_app_update_6m_q2_riskrule48_cnt` decimal(38,8) COMMENT '从过去开始第2个季度命中风险规则48的 App更新个数', 
  `ft_app_update_6m_q2_riskrule54_cnt` decimal(38,8) COMMENT '从过去开始第2个季度命中风险规则54的App更新个数', 
  `ft_app_update_6m_q2_riskrule62_cnt` decimal(38,8) COMMENT '从过去开始第2个季度命中风险规则62的App更新个数', 
  `ft_app_update_6m_riskrule48_cnt` decimal(38,8) COMMENT '过去6个月命中风险规则48的App更新个数', 
  `ft_app_update_6m_riskrule54_cnt` decimal(38,8) COMMENT '过去6个月命中风险规则54的App更新个数', 
  `ft_asset_score_a_rule` decimal(38,8) COMMENT '基于规则的资产特征分A', 
  `ft_asset_score_b_rule` decimal(38,8) COMMENT '基于规则的资产特征分B', 
  `ft_asset_score_c_rule` decimal(38,8) COMMENT '基于规则的资产特征分C', 
  `ft_asset_score_d_rule` decimal(38,8) COMMENT '基于规则的资产特征分D', 
  `ft_asset_score_e_rule` decimal(38,8) COMMENT '基于规则的资产特征分E', 
  `ft_asset_score_f_rule` decimal(38,8) COMMENT '基于规则的资产特征分F', 
  `ft_consumption_score_a_rule` decimal(38,8) COMMENT '基于规则的消费特征分A', 
  `ft_consumption_score_b_rule` decimal(38,8) COMMENT '基于规则的消费特征分B', 
  `ft_consumption_score_c_rule` decimal(38,8) COMMENT '基于规则的消费特征分C', 
  `ft_consumption_score_d_rule` decimal(38,8) COMMENT '基于规则的消费特征分D', 
  `ft_consumption_score_e_rule` decimal(38,8) COMMENT '基于规则的消费特征分E', 
  `ft_consumption_score_f_rule` decimal(38,8) COMMENT '基于规则的消费特征分F', 
  `ft_cross_act_160000_tag_0844` decimal(38,8) COMMENT '用户近两周活跃的app类别_金融理财与手机品牌:华为', 
  `ft_cross_ins_credit_ins_largest_cate_cnt` decimal(38,8) COMMENT '信贷类APP的安装与 用户本周每个app类别安装最多个数', 
  `ft_cross_ins_loan_tag_business_travel` decimal(38,8) COMMENT '小贷类APP的安装与商务旅行', 
  `ft_cross_ins_loan_tag_p2p` decimal(38,8) COMMENT '小贷类APP的安装与网贷标签', 
  `ft_cross_ins_wifilocating_tag_credit_card` decimal(38,8) COMMENT 'WiFi工具类的安装与 信用卡标签', 
  `ft_cross_lbs_4wr_act_cnt_app_4w_unins` decimal(38,8) COMMENT '近一个月休息日最活跃时段活跃次数与 用户近4周是否卸载app', 
  `ft_cross_lbs_staycity_ins_160000` decimal(38,8) COMMENT '用户近28天至少停留1天城市个数与 用户本周app安装个数最多的类别_金融理财', 
  `ft_cross_lbs_staycity_tag_021700` decimal(38,8) COMMENT '用户近28天至少停留1天城市个数与网贷标签', 
  `ft_cross_most_act_cate_lbs_staycity` decimal(38,8) COMMENT '用户近两周活跃的app类别个数与稳定停驻点个数', 
  `ft_cross_tag_city_level1_housing_price_v2` decimal(38,8) COMMENT '一线居住城市与居住区域房屋套均价', 
  `ft_cross_tag_city_level1_price_v2` decimal(38,8) COMMENT '一线居住城市与车价', 
  `ft_cross_tag_city_level2_housing_price_v2` decimal(38,8) COMMENT '二线居住城市与居住区域房屋套均价', 
  `ft_cross_tag_city_level2_price_v2` decimal(38,8) COMMENT '二线居住城市与车价', 
  `ft_cross_tag_city_level3_housing_price_v2` decimal(38,8) COMMENT '三线居住城市与居住区域房屋套均价', 
  `ft_cross_tag_city_level3_price_v2` decimal(38,8) COMMENT '三线居住城市与车价', 
  `ft_cross_tag_city_level4_housing_price_v2` decimal(38,8) COMMENT '四线及以下居住城市与居住区域房屋套均价', 
  `ft_cross_tag_city_level4_price_v2` decimal(38,8) COMMENT '四线及以下居住城市与车价', 
  `ft_cross_tag_college_student_tag_p2p` decimal(38,8) COMMENT '大学生与网贷标签', 
  `ft_cross_tag_p2p_tag_lifeservice` decimal(38,8) COMMENT '生活服务标签与网贷标签', 
  `ft_cross_tag_travel_macao_cnt` decimal(38,8) COMMENT '旅游标签与近28天到访澳门天数', 
  `ft_cross_unins_app_ins_160000` decimal(38,8) COMMENT '用户近四周是否卸载app与 用户本周app安装个数最多的类别_金融理财', 
  `ft_dev_all_nighter` decimal(38,8) COMMENT '熬夜通宵', 
  `ft_dev_battery_all_30d_whole_allday_hours` decimal(38,8) COMMENT '电池电量30天计数', 
  `ft_dev_battery_all_90d_whole_allday_hours` decimal(38,8) COMMENT '电池电量90天计数', 
  `ft_dev_battery_charge_30d_weekday_allday_hours` decimal(38,8) COMMENT '近30天工作日充电状态小时数', 
  `ft_dev_battery_charge_30d_weekend_allday_hours` decimal(38,8) COMMENT '近30天周末充电状态小时数', 
  `ft_dev_battery_charge_30d_whole_allday_hours` decimal(38,8) COMMENT '全天充电状态小时数', 
  `ft_dev_battery_charge_90d_weekday_allday_hours` decimal(38,8) COMMENT '近90天工作日充电状态小时数', 
  `ft_dev_battery_charge_90d_weekend_allday_hours` decimal(38,8) COMMENT '近90天周末充电状态小时数', 
  `ft_dev_battery_charge_90d_whole_allday_hours` decimal(38,8) COMMENT '近90天全天充电状态小时数', 
  `ft_dev_battery_full_30d_weekday_allday_hours` decimal(38,8) COMMENT '近30天工作日满电状态小时数', 
  `ft_dev_battery_full_30d_weekend_allday_hours` decimal(38,8) COMMENT '近30天周末满电状态小时数', 
  `ft_dev_battery_full_30d_whole_allday_hours` decimal(38,8) COMMENT '近30天全天满电状态小时数', 
  `ft_dev_battery_full_90d_weekday_allday_hours` decimal(38,8) COMMENT '近90天工作日满电状态小时数', 
  `ft_dev_battery_full_90d_weekend_allday_hours` decimal(38,8) COMMENT '近90天周末满电状态小时数', 
  `ft_dev_battery_full_90d_whole_allday_hours` decimal(38,8) COMMENT '近90天全天满电状态小时数', 
  `ft_dev_battery_use_30d_weekday_allday_hours` decimal(38,8) COMMENT '近30天工作日全天电量使用中状态小时数', 
  `ft_dev_battery_use_30d_weekday_closetime_hours` decimal(38,8) COMMENT '近30天工作日下班时间（晚19点至21点）电量使用中状态小时数', 
  `ft_dev_battery_use_30d_weekday_nighttime_hours` decimal(38,8) COMMENT '近30天工作日夜间（凌晨01点至06点）电量使用中状态小时数', 
  `ft_dev_battery_use_30d_weekday_worktime_hours` decimal(38,8) COMMENT '近30天工作日工作时间（早8点至18点）电量使用中状态小时数', 
  `ft_dev_battery_use_30d_weekend_allday_hours` decimal(38,8) COMMENT '近30天周末全天电量使用中状态小时数', 
  `ft_dev_battery_use_30d_whole_allday_hours` decimal(38,8) COMMENT '近30天全天电量使用中状态小时数', 
  `ft_dev_battery_use_30d_whole_closetime_hours` decimal(38,8) COMMENT '近30天下班时间（晚19点至21点）电量使用中状态小时数', 
  `ft_dev_battery_use_30d_whole_nighttime_hours` decimal(38,8) COMMENT '近30天夜间（凌晨01点至06点）电量使用中状态小时数', 
  `ft_dev_battery_use_30d_whole_worktime_hours` decimal(38,8) COMMENT '近30天工作时间（早8点至18点）电量使用中状态小时数', 
  `ft_dev_battery_use_90d_weekday_allday_hours` decimal(38,8) COMMENT '近90天工作日全天电量使用中状态小时数', 
  `ft_dev_battery_use_90d_weekday_closetime_hours` decimal(38,8) COMMENT '近90天工作日下班时间（晚19点至21点）电量使用中状态小时数', 
  `ft_dev_battery_use_90d_weekday_nighttime_hours` decimal(38,8) COMMENT '近90天工作日夜间（凌晨01点至06点）电量使用中状态小时数', 
  `ft_dev_battery_use_90d_weekday_worktime_hours` decimal(38,8) COMMENT '近90天工作日工作时间（早8点至18点）电量使用中状态小时数', 
  `ft_dev_battery_use_90d_weekend_allday_hours` decimal(38,8) COMMENT '近90天周末全天电量使用中状态小时数', 
  `ft_dev_battery_use_90d_whole_allday_hours` decimal(38,8) COMMENT '近90天全天电量使用中状态小时数', 
  `ft_dev_battery_use_90d_whole_closetime_hours` decimal(38,8) COMMENT '近90天下班时间（晚19点至21点）电量使用中状态小时数', 
  `ft_dev_battery_use_90d_whole_nighttime_hours` decimal(38,8) COMMENT '近90天夜间（凌晨01点至06点）电量使用中状态小时数', 
  `ft_dev_battery_use_90d_whole_worktime_hours` decimal(38,8) COMMENT '近90天工作时间（早8点至18点）电量使用中状态小时数', 
  `ft_dev_deprecia_price` decimal(38,8) COMMENT '设备折旧价格', 
  `ft_dev_free_storage` decimal(38,8) COMMENT '存储空间剩余可用大小', 
  `ft_dev_gid2imei_2w_cnt` decimal(38,8) COMMENT '过去两周设备imei个数', 
  `ft_dev_gid2imsi_2w_cnt` decimal(38,8) COMMENT '过去两周设备imsi个数', 
  `ft_dev_gid2mac_2w_cnt` decimal(38,8) COMMENT '过去两周设备mac个数', 
  `ft_dev_ip_30d_weekday_allday_cnt` decimal(38,8) COMMENT '近30天工作日连接IP总个数', 
  `ft_dev_ip_30d_weekday_closetime_cnt` decimal(38,8) COMMENT '近30天工作日下班时间（晚19点至21点）连接IP总个数', 
  `ft_dev_ip_30d_weekday_nighttime_cnt` decimal(38,8) COMMENT '近30天工作日夜间（凌晨01点至06点）连接IP总个数', 
  `ft_dev_ip_30d_weekday_worktime_cnt` decimal(38,8) COMMENT '近30天工作日工作时间（早8点至18点）连接IP总个数', 
  `ft_dev_ip_30d_weekend_allday_cnt` decimal(38,8) COMMENT '近30天周末连接IP总个数', 
  `ft_dev_ip_30d_whole_allday_cnt` decimal(38,8) COMMENT '近30天连接IP总个数', 
  `ft_dev_ip_30d_whole_closetime_cnt` decimal(38,8) COMMENT '近30天下班时间（晚19点至21点）连接IP总个数', 
  `ft_dev_ip_30d_whole_nighttime_cnt` decimal(38,8) COMMENT '近30天夜间（凌晨01点至06点）连接IP总个数', 
  `ft_dev_ip_30d_whole_worktime_cnt` decimal(38,8) COMMENT '近30天工作时间（早8点至18点）连接IP总个数', 
  `ft_dev_market_price` decimal(38,8) COMMENT '设备上市价格', 
  `ft_dev_market_year` decimal(38,8) COMMENT '设备上市年份', 
  `ft_dev_phone_brand` decimal(38,8) COMMENT '手机品牌', 
  `ft_dev_phone_model` decimal(38,8) COMMENT '机型', 
  `ft_dev_root` decimal(38,8) COMMENT '是否root', 
  `ft_dev_storage` decimal(38,8) COMMENT '存储空间大小', 
  `ft_dev_storage_usage_ratio` decimal(38,8) COMMENT '存储空间已使用比例', 
  `ft_dev_timezone` decimal(38,8) COMMENT '时区', 
  `ft_dev_trust` decimal(38,8) COMMENT '是否为可信安卓设备', 
  `ft_dev_virtual` decimal(38,8) COMMENT '是否为虚拟机', 
  `ft_dev_wifimac_30d_weekday_allday_cnt` decimal(38,8) COMMENT '近30天工作日连接WIFI总个数', 
  `ft_dev_wifimac_30d_weekday_allday_days` decimal(38,8) COMMENT '近30天工作日连接WIFI总天数', 
  `ft_dev_wifimac_30d_weekday_closetime_cnt` decimal(38,8) COMMENT '近30天工作日下班时间（晚19点至21点）连接WIFI总个数', 
  `ft_dev_wifimac_30d_weekday_closetime_days` decimal(38,8) COMMENT '近30天工作日下班时间（晚19点至21点）连接WIFI总天数', 
  `ft_dev_wifimac_30d_weekday_nighttime_cnt` decimal(38,8) COMMENT '近30天工作日夜间（凌晨01点至06点）连接WIFI总个数', 
  `ft_dev_wifimac_30d_weekday_nighttime_days` decimal(38,8) COMMENT '近30天工作日夜间（凌晨01点至06点）连接WIFI总天数', 
  `ft_dev_wifimac_30d_weekday_worktime_cnt` decimal(38,8) COMMENT '近30天工作日工作时间（早8点至18点）连接WIFI总个数', 
  `ft_dev_wifimac_30d_weekday_worktime_days` decimal(38,8) COMMENT '近30天工作日工作时间（早8点至18点）连接WIFI总天数', 
  `ft_dev_wifimac_30d_weekend_allday_cnt` decimal(38,8) COMMENT '近30天周末连接WIFI总个数', 
  `ft_dev_wifimac_30d_weekend_allday_days` decimal(38,8) COMMENT '近30天周末连接WIFI总天数', 
  `ft_dev_wifimac_30d_whole_allday_cnt` decimal(38,8) COMMENT '近30天连接WIFI总个数', 
  `ft_dev_wifimac_30d_whole_allday_days` decimal(38,8) COMMENT '近30天连接WIFI总天数', 
  `ft_dev_wifimac_30d_whole_closetime_cnt` decimal(38,8) COMMENT '近30天下班时间（晚19点至21点）连接WIFI总个数', 
  `ft_dev_wifimac_30d_whole_closetime_days` decimal(38,8) COMMENT '近30天下班时间（晚19点至21点）连接WIFI总天数', 
  `ft_dev_wifimac_30d_whole_nighttime_cnt` decimal(38,8) COMMENT '近30天夜间（凌晨01点至06点）连接WIFI总个数', 
  `ft_dev_wifimac_30d_whole_nighttime_days` decimal(38,8) COMMENT '近30天夜间（凌晨01点至06点）连接WIFI总天数', 
  `ft_dev_wifimac_30d_whole_worktime_cnt` decimal(38,8) COMMENT '近30天工作时间（早8点至18点）连接WIFI总个数', 
  `ft_dev_wifimac_30d_whole_worktime_days` decimal(38,8) COMMENT '近30天工作时间（早8点至18点）连接WIFI总天数', 
  `ft_dev_xposed` decimal(38,8) COMMENT '是否xposed框架', 
  `ft_duotou_act_score` decimal(38,8) COMMENT '活跃类多头分', 
  `ft_duotou_dev_score` decimal(38,8) COMMENT '设备类多头分', 
  `ft_duotou_ins_score` decimal(38,8) COMMENT '安装类多头分', 
  `ft_duotou_loan_score` decimal(38,8) COMMENT '借贷类多头分', 
  `ft_duotou_score` decimal(38,8) COMMENT '多头模型分', 
  `ft_finance_score_c_rule` decimal(38,8) COMMENT '基于规则的金融特征分C', 
  `ft_finance_score_d_rule` decimal(38,8) COMMENT '基于规则的金融特征分D', 
  `ft_finance_score_e_rule` decimal(38,8) COMMENT '基于规则的金融特征分E', 
  `ft_finance_score_f_rule` decimal(38,8) COMMENT '基于规则的金融特征分F', 
  `ft_gezhen_multi_loan_level` decimal(38,8) COMMENT '多头风险分级', 
  `ft_gezhen_multi_loan_score` decimal(38,8) COMMENT '多头风险分值', 
  `ft_gz_black_list` decimal(38,8) COMMENT '风险黑名单', 
  `ft_gz_car_price_v2` decimal(38,8) COMMENT '车价', 
  `ft_gz_grey_list` decimal(38,8) COMMENT '风险灰名单', 
  `ft_gz_housing_price_homeaddr_cnt_v2` decimal(38,8) COMMENT '房价与近一年历史家庭地数量', 
  `ft_gz_income_1_v2` decimal(38,8) COMMENT '收入水平', 
  `ft_ins_app_install_category_160000` decimal(38,8) COMMENT '用户近4周新安装app类别包含金融理财', 
  `ft_ins_app_uninstall_category_120000` decimal(38,8) COMMENT '用户近4周新卸载app类别包含系统工具', 
  `ft_ins_app_uninstall_category_140000` decimal(38,8) COMMENT '用户近4周新卸载app类别包含视频', 
  `ft_ins_app_uninstall_category_150000` decimal(38,8) COMMENT '用户近4周新卸载app类别包含新闻阅读', 
  `ft_ins_app_uninstall_category_160000` decimal(38,8) COMMENT '用户近4周新卸载app类别包含为金融理财', 
  `ft_ins_app_uninstall_category_190000` decimal(38,8) COMMENT '用户近4周新卸载app类别包含教育培训', 
  `ft_ins_app_uninstall_category_200000` decimal(38,8) COMMENT '用户近4周新卸载app类别包含聊天社交', 
  `ft_ins_app_uninstall_category_210000` decimal(38,8) COMMENT '用户近4周新卸载app类别包含生活服务', 
  `ft_ins_app_uninstall_category_230000` decimal(38,8) COMMENT '用户近4周新卸载app类别包含音乐', 
  `ft_ins_app_uninstall_category_240000` decimal(38,8) COMMENT '用户近4周新卸载app类别包含图像', 
  `ft_ins_app_uninstall_category_270000` decimal(38,8) COMMENT '用户近4周新卸载app类别包含购物', 
  `ft_ins_app_uninstall_category_300000` decimal(38,8) COMMENT '用户近4周新卸载app类别包含旅游出行', 
  `ft_ins_app_uninstall_category_900400` decimal(38,8) COMMENT '用户近4周新卸载app类别包含网络游戏', 
  `ft_ins_cate_app_cnt_ls_120000` decimal(38,8) COMMENT '用户当前系统工具app类别安装个数', 
  `ft_ins_cate_app_cnt_ls_130000` decimal(38,8) COMMENT '用户当前美化手机app类别安装个数', 
  `ft_ins_cate_app_cnt_ls_160000` decimal(38,8) COMMENT '用户当前金融理财app类别安装个数', 
  `ft_ins_cate_app_cnt_ls_190000` decimal(38,8) COMMENT '用户当前电话通讯app类别安装个数', 
  `ft_ins_cate_app_cnt_ls_200000` decimal(38,8) COMMENT '用户当前聊天社交app类别安装个数', 
  `ft_ins_cate_app_cnt_ls_210000` decimal(38,8) COMMENT '用户当前生活服务app类别安装个数', 
  `ft_ins_cate_app_cnt_ls_220000` decimal(38,8) COMMENT '用户当前交通导航app类别安装个数', 
  `ft_ins_cate_app_cnt_ls_230000` decimal(38,8) COMMENT '用户当前音乐app类别安装个数', 
  `ft_ins_cate_app_cnt_ls_240000` decimal(38,8) COMMENT '用户当前图像app类别安装个数', 
  `ft_ins_cate_app_cnt_ls_250000` decimal(38,8) COMMENT '用户当前丽人母婴app类别安装个数', 
  `ft_ins_cate_app_cnt_ls_290000` decimal(38,8) COMMENT '用户当前图片编辑app类别安装个数', 
  `ft_ins_cate_app_cnt_ls_900400` decimal(38,8) COMMENT '用户当前网络游戏app类别安装个数', 
  `ft_ins_cate_app_cnt_ls_900500` decimal(38,8) COMMENT '用户当前动作射击app类别安装个数', 
  `ft_ins_cate_app_cnt_ls_900600` decimal(38,8) COMMENT '用户当前扑克棋牌app类别安装个数', 
  `ft_ins_cate_app_cnt_ls_900700` decimal(38,8) COMMENT '用户当前儿童益智app类别安装个数', 
  `ft_ins_category_cnt` decimal(38,8) COMMENT '用户当前设备上有app类别个数', 
  `ft_ins_largest_cate_cnt` decimal(38,8) COMMENT '用户app安装个数最多的类别下app个数', 
  `ft_ins_largest_cate_ls_120000` decimal(38,8) COMMENT '用户当前app安装个数最多的类别系统工具', 
  `ft_ins_largest_cate_ls_140000` decimal(38,8) COMMENT '用户当前app安装个数最多的类别视频', 
  `ft_ins_largest_cate_ls_150000` decimal(38,8) COMMENT '用户当前app安装个数最多的类别新闻阅读', 
  `ft_ins_largest_cate_ls_190000` decimal(38,8) COMMENT '用户当前app安装个数最多的类别教育培训', 
  `ft_ins_largest_cate_ls_200000` decimal(38,8) COMMENT '用户当前app安装个数最多的类别聊天社交', 
  `ft_ins_largest_cate_ls_210000` decimal(38,8) COMMENT '用户当前app安装个数最多的类别生活服务', 
  `ft_ins_largest_cate_ls_270000` decimal(38,8) COMMENT '用户当前app安装个数最多的类别购物', 
  `ft_ins_multi_model1_4week` decimal(38,8) COMMENT '近4周安装多头模型分2', 
  `ft_ins_pkg_cnt` decimal(38,8) COMMENT '用户当前设备上有app个数', 
  `ft_lbs_12w_day_cnt` decimal(38,8) COMMENT '近12周lbs活跃天数', 
  `ft_lbs_12w_rest_day_cnt` decimal(38,8) COMMENT '近12周休息日lbs活跃天数', 
  `ft_lbs_12w_rest_most_geo6_day_cnt` decimal(38,8) COMMENT '近12周休息日lbs总活跃天数最大的线下场景的活跃天数', 
  `ft_lbs_12w_weekly_day_avg` decimal(38,8) COMMENT '近12周每7天的lbs总活跃天数的均值', 
  `ft_lbs_12w_weekly_day_std` decimal(38,8) COMMENT '近12周每7天的lbs总活跃天数的标准差', 
  `ft_lbs_12w_weekly_hour_cv` decimal(38,8) COMMENT '近12周每7天的lbs总活跃小时数的变异系数', 
  `ft_lbs_12w_weekly_info_cv` decimal(38,8) COMMENT '近12周每7天的lbs总信息集数的变异系数', 
  `ft_lbs_12w_weekly_times_cv` decimal(38,8) COMMENT '近12周每7天的lbs总活跃次数的变异系数', 
  `ft_lbs_4w_day_cnt` decimal(38,8) COMMENT '近4周lbs活跃天数', 
  `ft_lbs_4w_rest_day_cnt` decimal(38,8) COMMENT '近4周休息日lbs活跃天数的总值', 
  `ft_lbs_4w_rest_most_geo6_day_cnt` decimal(38,8) COMMENT '近4周休息日lbs活跃天数最大的线下场景的活跃天数', 
  `ft_lbs_4w_weekly_day_avg` decimal(38,8) COMMENT '近4周每7天的lbs总活跃天数的均值', 
  `ft_lbs_4w_weekly_day_cv` decimal(38,8) COMMENT '近4周每7天的lbs总活跃天数的变异系数', 
  `ft_lbs_8w_day_cnt` decimal(38,8) COMMENT '近8周lbs活跃天数', 
  `ft_lbs_8w_most_geo6_day_cnt` decimal(38,8) COMMENT '近8周lbs总活跃天数最大的线下场景的活跃天数', 
  `ft_lbs_8w_rest_day_cnt` decimal(38,8) COMMENT '近8周休息日lbs活跃天数', 
  `ft_lbs_8w_rest_most_geo6_day_cnt` decimal(38,8) COMMENT '近8周休息日lbs总活跃天数最大的线下场景的活跃天数', 
  `ft_lbs_8w_weekly_day_avg` decimal(38,8) COMMENT '近8周每7天的lbs总活跃天数的均值', 
  `ft_lbs_airport_4w_times` decimal(38,8) COMMENT '近4周到访飞机场次数等级', 
  `ft_lbs_city_stay_oneday_cnt` decimal(38,8) COMMENT '用户近28天至少停留1天城市个数', 
  `ft_lbs_city_stay_twoday_cnt` decimal(38,8) COMMENT '用户近28天至少停留2天城市个数', 
  `ft_lbs_dis_label` decimal(38,8) COMMENT '用户近4周通勤距离区间', 
  `ft_lbs_entertainment_a_12w_days` decimal(38,8) COMMENT '近12周到访特定区域天数-娱乐场所A类别', 
  `ft_lbs_entertainment_b_12w_days` decimal(38,8) COMMENT '近12周到访特定区域天数-娱乐场所B类别', 
  `ft_lbs_entertainment_c_12w_days` decimal(38,8) COMMENT '近12周到访特定区域天数-娱乐场所C类别', 
  `ft_lbs_entertainment_d_12w_days` decimal(38,8) COMMENT '近12周到访特定区域天数-娱乐场所D类别', 
  `ft_lbs_entertainment_e_12w_days` decimal(38,8) COMMENT '近12周到访特定区域天数-娱乐场所E类别', 
  `ft_lbs_entertainment_f_12w_days` decimal(38,8) COMMENT '近12周到访特定区域天数-娱乐场所F类别', 
  `ft_lbs_family_12w_change_cnt` decimal(38,8) COMMENT '近12周家庭地变动次数', 
  `ft_lbs_family_12w_cnt` decimal(38,8) COMMENT '近12周家庭地个数', 
  `ft_lbs_geo7_unusual` decimal(38,8) COMMENT '近4周位置汇报聚集度', 
  `ft_lbs_home_cons_ls_high` decimal(38,8) COMMENT '用户近4周家庭地周边人群里高消费水平人群占比', 
  `ft_lbs_home_cons_ls_low` decimal(38,8) COMMENT '用户近4周家庭地周边人群里低消费水平人群占比', 
  `ft_lbs_home_cons_ls_middle` decimal(38,8) COMMENT '用户近4周家庭地周边人群里中消费水平人群占比', 
  `ft_lbs_hospital_12w_days` decimal(38,8) COMMENT '近12周到访特定区域天数-医院', 
  `ft_lbs_hotel_4w_days` decimal(38,8) COMMENT '近4周到访宾馆天数等级', 
  `ft_lbs_hotel_4w_level` decimal(38,8) COMMENT '近4周到访最高宾馆档次', 
  `ft_lbs_house_price_v2` decimal(38,8) COMMENT '房价', 
  `ft_lbs_latest_home_fee` decimal(38,8) COMMENT '近期家庭地物业费', 
  `ft_lbs_latest_home_price` decimal(38,8) COMMENT '近期家庭地房价', 
  `ft_lbs_property_fee_v2` decimal(38,8) COMMENT '物业费', 
  `ft_lbs_pwoi_all_mostoften_consume_high` decimal(38,8) COMMENT '用户近8周最常去线下场景里的高消费水平人群占比', 
  `ft_lbs_pwoi_all_mostoften_consume_low` decimal(38,8) COMMENT '用户近8周最常去线下场景里的低消费水平人群占比', 
  `ft_lbs_pwoi_all_mostoften_consume_middle` decimal(38,8) COMMENT '用户近8周最常去线下场景里的中消费水平人群占比', 
  `ft_lbs_pwoi_all_often_consum_high` decimal(38,8) COMMENT '用户近8周常去线下场景里的高消费水平人群占比', 
  `ft_lbs_pwoi_all_often_consum_low` decimal(38,8) COMMENT '用户近8周常去线下场景里的低消费水平人群占比', 
  `ft_lbs_pwoi_all_often_consum_middle` decimal(38,8) COMMENT '用户近8周常去线下场景里的中消费水平人群占比', 
  `ft_lbs_residence_stability` decimal(38,8) COMMENT '用户居住地稳定性', 
  `ft_lbs_same_night_stay_wifimac_cnt_v2` decimal(38,8) COMMENT '近28天夜间同网人数', 
  `ft_lbs_stable_stops_v2` decimal(38,8) COMMENT '近4周稳定停驻点个数', 
  `ft_lbs_trainstation_4w_times` decimal(38,8) COMMENT '近4周到访火车站次数等级', 
  `ft_lbs_work_12w_change_cnt` decimal(38,8) COMMENT '近12周工作地变动次数', 
  `ft_lbs_work_12w_cnt` decimal(38,8) COMMENT '近12周工作地个数', 
  `ft_lbs_work_cons_ls_high` decimal(38,8) COMMENT '用户近4周工作地周边人群里高消费水平人群占比', 
  `ft_lbs_work_cons_ls_low` decimal(38,8) COMMENT '用户近4周工作地周边人群里低消费水平人群占比', 
  `ft_lbs_work_cons_ls_middle` decimal(38,8) COMMENT '用户近4周工作地周边人群里中消费水平人群占比', 
  `ft_lbs_workplace_stability` decimal(38,8) COMMENT '用户工作地稳定性', 
  `ft_most_act_cate_ls_160000` decimal(38,8) COMMENT '用户近两周最活跃的APP类别_金融理财', 
  `ft_plus_attribute_bluecollar` decimal(38,8) COMMENT '蓝领', 
  `ft_plus_attribute_whitecollar` decimal(38,8) COMMENT '白领', 
  `ft_plus_industry_amusement` decimal(38,8) COMMENT '娱乐行业', 
  `ft_plus_industry_driver` decimal(38,8) COMMENT '司机行业', 
  `ft_plus_industry_finance` decimal(38,8) COMMENT '金融行业', 
  `ft_plus_industry_it` decimal(38,8) COMMENT 'IT行业', 
  `ft_plus_industry_logistics` decimal(38,8) COMMENT '物流行业', 
  `ft_plus_industry_service` decimal(38,8) COMMENT '服务行业', 
  `ft_plus_occupation_accounting` decimal(38,8) COMMENT '会计从业人员', 
  `ft_plus_occupation_actors` decimal(38,8) COMMENT '演艺人员', 
  `ft_plus_occupation_agriculture` decimal(38,8) COMMENT '农业', 
  `ft_plus_occupation_anchor` decimal(38,8) COMMENT '主播', 
  `ft_plus_occupation_bank` decimal(38,8) COMMENT '银行从业人员', 
  `ft_plus_occupation_beauty` decimal(38,8) COMMENT '美业', 
  `ft_plus_occupation_builder` decimal(38,8) COMMENT '建筑工人', 
  `ft_plus_occupation_college_student` decimal(38,8) COMMENT '大学生', 
  `ft_plus_occupation_consulting` decimal(38,8) COMMENT '咨询', 
  `ft_plus_occupation_courier` decimal(38,8) COMMENT '快递员', 
  `ft_plus_occupation_delivery` decimal(38,8) COMMENT '外卖配送员', 
  `ft_plus_occupation_distributor` decimal(38,8) COMMENT '经销商', 
  `ft_plus_occupation_doctor` decimal(38,8) COMMENT '医生', 
  `ft_plus_occupation_ecommerce` decimal(38,8) COMMENT '电商', 
  `ft_plus_occupation_guide` decimal(38,8) COMMENT '导游', 
  `ft_plus_occupation_housekeeper` decimal(38,8) COMMENT '家政人员', 
  `ft_plus_occupation_hr` decimal(38,8) COMMENT '人力资源人员', 
  `ft_plus_occupation_insurance` decimal(38,8) COMMENT '保险从业人员', 
  `ft_plus_occupation_labour` decimal(38,8) COMMENT '工人', 
  `ft_plus_occupation_lawyer` decimal(38,8) COMMENT '律师', 
  `ft_plus_occupation_manufacturing` decimal(38,8) COMMENT '制造业', 
  `ft_plus_occupation_media` decimal(38,8) COMMENT '传媒', 
  `ft_plus_occupation_product_manager` decimal(38,8) COMMENT '产品经理', 
  `ft_plus_occupation_programmer` decimal(38,8) COMMENT '程序员', 
  `ft_plus_occupation_property_management` decimal(38,8) COMMENT '物业人员', 
  `ft_plus_occupation_retail` decimal(38,8) COMMENT '零售', 
  `ft_plus_occupation_retiree` decimal(38,8) COMMENT '退休人员', 
  `ft_plus_occupation_rideshare_driver` decimal(38,8) COMMENT '网约车司机', 
  `ft_plus_occupation_scientific` decimal(38,8) COMMENT '科研人员', 
  `ft_plus_occupation_securities` decimal(38,8) COMMENT '证券从业人员', 
  `ft_plus_occupation_sole_trader` decimal(38,8) COMMENT '个体户', 
  `ft_plus_occupation_stable` decimal(38,8) COMMENT '高稳定', 
  `ft_plus_occupation_teacher` decimal(38,8) COMMENT '教师', 
  `ft_plus_occupation_truck_driver` decimal(38,8) COMMENT '货车司机', 
  `ft_plus_occupation_valet` decimal(38,8) COMMENT '代驾', 
  `ft_prod_modelscore_012` string COMMENT '', 
  `ft_prod_modelscore_022` string COMMENT '', 
  `ft_prod_modelscore_025` string COMMENT '', 
  `ft_prod_modelscore_030` decimal(38,8) COMMENT '欺诈分V3_30', 
  `ft_prod_modelscore_057` decimal(38,8) COMMENT '信用分V3_57', 
  `ft_prod_modelscore_071` string COMMENT '', 
  `ft_prod_modelscore_074` string COMMENT '', 
  `ft_safe_score_c_rule` decimal(38,8) COMMENT '基于规则的安全特征分C', 
  `ft_safe_score_d_rule` decimal(38,8) COMMENT '基于规则的安全特征分D', 
  `ft_safe_score_e_rule` decimal(38,8) COMMENT '基于规则的安全特征分E', 
  `ft_safe_score_f_rule` decimal(38,8) COMMENT '基于规则的安全特征分F', 
  `ft_stable_imsi_active_days` decimal(38,8) COMMENT '号码活跃时长', 
  `ft_stable_imsi_changes_v2` decimal(38,8) COMMENT '近28天换卡次数', 
  `ft_stable_imsi_used_days` decimal(38,8) COMMENT '号码使用时长', 
  `ft_stable_score_a_rule` decimal(38,8) COMMENT '基于规则的稳定特征分A', 
  `ft_stable_score_b_rule` decimal(38,8) COMMENT '基于规则的稳定特征分B', 
  `ft_stable_score_c_rule` decimal(38,8) COMMENT '基于规则的稳定特征分C', 
  `ft_stable_score_d_rule` decimal(38,8) COMMENT '基于规则的稳定特征分D', 
  `ft_stable_score_e_rule` decimal(38,8) COMMENT '基于规则的稳定特征分E', 
  `ft_stable_score_f_rule` decimal(38,8) COMMENT '基于规则的稳定特征分F', 
  `ft_tag_age` decimal(38,8) COMMENT '年龄', 
  `ft_tag_asset_management` decimal(38,8) COMMENT '投资理财标签', 
  `ft_tag_banking` decimal(38,8) COMMENT '银行标签', 
  `ft_tag_bas_fraudster` decimal(38,8) COMMENT 'APP刷量', 
  `ft_tag_bookkeeping` decimal(38,8) COMMENT '记账标签', 
  `ft_tag_bourgeois` decimal(38,8) COMMENT '土豪', 
  `ft_tag_car_ownership_v2` decimal(38,8) COMMENT '有车', 
  `ft_tag_city` decimal(38,8) COMMENT '常住城市', 
  `ft_tag_city_tier` decimal(38,8) COMMENT '城市线级', 
  `ft_tag_consumption_level` decimal(38,8) COMMENT '消费水平', 
  `ft_tag_consumption_range` decimal(38,8) COMMENT '消费水平（细分）', 
  `ft_tag_credit_card` decimal(38,8) COMMENT '信用卡标签', 
  `ft_tag_education` decimal(38,8) COMMENT '学历', 
  `ft_tag_fitness` decimal(38,8) COMMENT '运动健身', 
  `ft_tag_gender` decimal(38,8) COMMENT '性别', 
  `ft_tag_health` decimal(38,8) COMMENT '健康医疗', 
  `ft_tag_hotel` decimal(38,8) COMMENT '酒店·住宿标签', 
  `ft_tag_industry_ad` decimal(38,8) COMMENT '行业_广告', 
  `ft_tag_language_learing` decimal(38,8) COMMENT '语言学习', 
  `ft_tag_lottery` decimal(38,8) COMMENT '彩票标签', 
  `ft_tag_marrige` decimal(38,8) COMMENT '婚姻情况', 
  `ft_tag_mother` decimal(38,8) COMMENT '妈妈', 
  `ft_tag_occupation_entrepreneur` decimal(38,8) COMMENT '职业_经营者', 
  `ft_tag_online_learing` decimal(38,8) COMMENT '再教育_在线学习', 
  `ft_tag_p2p` decimal(38,8) COMMENT '网贷', 
  `ft_tag_parent` decimal(38,8) COMMENT '父母', 
  `ft_tag_parent_0to2y` decimal(38,8) COMMENT '0-2岁小孩父母', 
  `ft_tag_parent_3to6y` decimal(38,8) COMMENT '3-6岁小孩父母', 
  `ft_tag_parent_k1tok6` decimal(38,8) COMMENT '小学生家长', 
  `ft_tag_parent_k7tok12` decimal(38,8) COMMENT '中学生家长', 
  `ft_tag_primary_purchaser` decimal(38,8) COMMENT '家庭主购者', 
  `ft_tag_property_owner_v2` decimal(38,8) COMMENT '有房', 
  `ft_tag_province` decimal(38,8) COMMENT '常住省份', 
  `ft_tag_purchaser` decimal(38,8) COMMENT '购物类兴趣爱好', 
  `ft_tag_residence` decimal(38,8) COMMENT '居住类购物偏好', 
  `ft_tag_score_activity` decimal(38,8) COMMENT '活跃度', 
  `ft_tag_shopping` decimal(38,8) COMMENT '综合电商', 
  `ft_tag_stock` decimal(38,8) COMMENT '股票交易标签', 
  `ft_tag_travel` decimal(38,8) COMMENT '外出类兴趣爱好', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '云真信设备综合画像'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/yzx_device_portrait_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717051743', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717051743')
;
DROP TABLE IF EXISTS adm_sys.zgfy_dishonest_executor_org_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zgfy_dishonest_executor_org_record`(
  `load_time` string COMMENT '数据加载时间', 
  `ah` string COMMENT '案号', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fbrq` timestamp COMMENT '发布时间（日期）', 
  `fm_report_id` string COMMENT '行内报告id', 
  `larq` timestamp COMMENT '立案时间（日期）', 
  `lxqk` string COMMENT '被执行人的履行情况', 
  `qyfr` string COMMENT '企业法人', 
  `sf` string COMMENT '省份', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `xwqx` string COMMENT '失信被执行人行为具体情形', 
  `yw` string COMMENT '生效法律文书确定的义务', 
  `zxfy` string COMMENT '执行法院', 
  `zxyjdw` string COMMENT '出执行依据单位', 
  `zxyjwh` string COMMENT '执行依据文号', 
  `zzjgdm` string COMMENT '组织机构代码')
COMMENT '中国法研企业失信被执行'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zgfy_dishonest_executor_org_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717051744', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717051744')
;
DROP TABLE IF EXISTS adm_sys.zgfy_dishonest_executor_people_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zgfy_dishonest_executor_people_record`(
  `load_time` string COMMENT '数据加载时间', 
  `ah` string COMMENT '案号', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fbrq` timestamp COMMENT '发布时间（日期）', 
  `fm_report_id` string COMMENT '行内报告id', 
  `larq` timestamp COMMENT '立案时间（日期）', 
  `lxqk` string COMMENT '被执行人的履行情况', 
  `sf` string COMMENT '省份', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `xb` string COMMENT '性别', 
  `xwqx` string COMMENT '生效法律文书确定的义务', 
  `yw` string COMMENT '组织机构代码', 
  `zxfy` string COMMENT '执行法院', 
  `zxyjdw` string COMMENT '出执行依据单位', 
  `zxyjwh` string COMMENT '执行依据文号')
COMMENT '中国法研个人失信被执行'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zgfy_dishonest_executor_people_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717051745', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717051745')
;
DROP TABLE IF EXISTS adm_sys.zgfy_limit_consume_executor_org_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zgfy_limit_consume_executor_org_record`(
  `load_time` string COMMENT '数据加载时间', 
  `ah` string COMMENT '案号', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fbrq` timestamp COMMENT '发布时间（日期）', 
  `fm_report_id` string COMMENT '行内报告id', 
  `id` string COMMENT '标识', 
  `larq` timestamp COMMENT '立案时间（日期）', 
  `qyfr` string COMMENT '企业法人', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `zxfy` string COMMENT '执行法院')
COMMENT '中国法研企业限高'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zgfy_limit_consume_executor_org_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717051745', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717051745')
;
DROP TABLE IF EXISTS adm_sys.zgfy_limit_consume_executor_people_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zgfy_limit_consume_executor_people_record`(
  `load_time` string COMMENT '数据加载时间', 
  `ah` string COMMENT '案号', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fbrq` timestamp COMMENT '发布时间（日期）', 
  `fm_report_id` string COMMENT '行内报告id', 
  `id` string COMMENT '标识', 
  `larq` timestamp COMMENT '立案时间（日期）', 
  `qymc` string COMMENT '企业名称', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `zxfy` string COMMENT '执行法院')
COMMENT '中国法研个人限高'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zgfy_limit_consume_executor_people_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717051745', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717051745')
;
DROP TABLE IF EXISTS adm_sys.zgfy_litigation_info_org_administrative_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zgfy_litigation_info_org_administrative_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `area_stat` string COMMENT '涉案地点分布', 
  `ay_stat` string COMMENT '涉案案由分布', 
  `c_ah` string COMMENT '案号', 
  `c_ah_hx` string COMMENT '后续案号', 
  `c_ah_ys` string COMMENT '原审案号', 
  `c_gkws_dsr` string COMMENT '当事人', 
  `c_gkws_glah` string COMMENT '相关案件号', 
  `c_gkws_id` string COMMENT '公开文书', 
  `c_gkws_pjjg` string COMMENT '判决结果', 
  `c_slfsxx` string COMMENT '审理方式信息', 
  `c_sqbqbdw` string COMMENT '申请保全标的物', 
  `c_ssdy` string COMMENT '所属地域', 
  `count_beigao` decimal(38,8) COMMENT '被告总数', 
  `count_jie_beigao` decimal(38,8) COMMENT '被告已结案总数', 
  `count_jie_other` decimal(38,8) COMMENT '第三人已结案总数', 
  `count_jie_total` decimal(38,8) COMMENT '已结案总数', 
  `count_jie_yuangao` decimal(38,8) COMMENT '原告已结案总数', 
  `count_other` decimal(38,8) COMMENT '第三人总数', 
  `count_total` decimal(38,8) COMMENT '案件总数', 
  `count_wei_beigao` decimal(38,8) COMMENT '被告未结案总数', 
  `count_wei_other` decimal(38,8) COMMENT '第三人未结案总数', 
  `count_wei_total` decimal(38,8) COMMENT '未结案总数', 
  `count_wei_yuangao` decimal(38,8) COMMENT '原告未结案总数', 
  `count_yuangao` decimal(38,8) COMMENT '原告总数', 
  `d_jarq` string COMMENT '结案时间', 
  `d_larq` timestamp COMMENT '立案时间', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `jafs_stat` string COMMENT '结案方式分布', 
  `larq_stat` string COMMENT '涉案时间分布', 
  `money_beigao` decimal(38,8) COMMENT '被告金额', 
  `money_jie_beigao` decimal(38,8) COMMENT '被告已结案金额', 
  `money_jie_other` decimal(38,8) COMMENT '第三人已结案金额', 
  `money_jie_total` decimal(38,8) COMMENT '已结案金额', 
  `money_jie_yuangao` decimal(38,8) COMMENT '原告已结金额', 
  `money_other` decimal(38,8) COMMENT '第三人金额', 
  `money_total` decimal(38,8) COMMENT '涉案总金额', 
  `money_wei_beigao` decimal(38,8) COMMENT '被告未结案金额', 
  `money_wei_other` decimal(38,8) COMMENT '第三人未结案金额', 
  `money_wei_percent` decimal(38,8) COMMENT '未结案金额百分比', 
  `money_wei_total` decimal(38,8) COMMENT '未结案金额', 
  `money_wei_yuangao` decimal(38,8) COMMENT '原告未结案金额', 
  `money_yuangao` decimal(38,8) COMMENT '原告金额', 
  `n_ajbs` string COMMENT '案件标识', 
  `n_ajjzjd` string COMMENT '案件进展阶段', 
  `n_ajlx` string COMMENT '案件类型', 
  `n_bqqpcje` decimal(38,8) COMMENT '被请求赔偿金额', 
  `n_bqqpcje_level` decimal(38,8) COMMENT '被请求赔偿金额等级', 
  `n_ccxzxje` decimal(38,8) COMMENT '财产刑执行金额', 
  `n_ccxzxje_gj` decimal(38,8) COMMENT '财产刑执行金额估计', 
  `n_ccxzxje_gj_level` decimal(38,8) COMMENT '财产刑执行金额估计等级', 
  `n_ccxzxje_level` decimal(38,8) COMMENT '财产刑执行金额等级', 
  `n_dzzm` string COMMENT '定罪罪名', 
  `n_dzzm_tree` string COMMENT '定罪罪名详细', 
  `n_fzje` decimal(38,8) COMMENT '犯罪金额', 
  `n_fzje_level` decimal(38,8) COMMENT '犯罪金额等级', 
  `n_jaay` string COMMENT '结案案由', 
  `n_jaay_tag` string COMMENT '结案案由标签', 
  `n_jaay_tree` string COMMENT '结案案由详细', 
  `n_jabdje` decimal(38,8) COMMENT '结案标的金额', 
  `n_jabdje_gj` decimal(38,8) COMMENT '结案标的金额估计', 
  `n_jabdje_gj_level` decimal(38,8) COMMENT '结案标的金额估计等级', 
  `n_jabdje_level` decimal(38,8) COMMENT '结案标的金额等级', 
  `n_jafs` string COMMENT '结案方式', 
  `n_jbfy` string COMMENT '经办法院', 
  `n_jbfy_cj` string COMMENT '法院所属层级', 
  `n_laay` string COMMENT '立案案由', 
  `n_laay_tag` string COMMENT '立案案由标签', 
  `n_laay_tree` string COMMENT '立案案由详细', 
  `n_pcjg` string COMMENT '判处结果', 
  `n_pcpcje` decimal(38,8) COMMENT '判处赔偿金额', 
  `n_pcpcje_gj` decimal(38,8) COMMENT '判处赔偿金额估计', 
  `n_pcpcje_gj_level` decimal(38,8) COMMENT '判处赔偿金额估计等级', 
  `n_pcpcje_level` decimal(38,8) COMMENT '判处赔偿金额等级', 
  `n_pj_victory` string COMMENT '胜诉估计', 
  `n_qsbdje` decimal(38,8) COMMENT '起诉标的金额', 
  `n_qsbdje_gj` decimal(38,8) COMMENT '起诉标的金额估计', 
  `n_qsbdje_gj_level` decimal(38,8) COMMENT '起诉标的金额估计等级', 
  `n_qsbdje_level` decimal(38,8) COMMENT '起诉标的金额等级', 
  `n_sjdwje` decimal(38,8) COMMENT '实际到位金额', 
  `n_slcx` string COMMENT '审理程序', 
  `n_sqbqse` string COMMENT '申请保全数额', 
  `n_sqbqse_level` decimal(38,8) COMMENT '申请保全数额等级', 
  `n_sqzxbdje` decimal(38,8) COMMENT '申请执行标的金额', 
  `n_ssdw` string COMMENT '诉讼地位', 
  `n_ssdw_ys` string COMMENT '一审诉讼地位', 
  `n_wzxje` decimal(38,8) COMMENT '未执行金额', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中国法研企业涉诉信息行政案件信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zgfy_litigation_info_org_administrative_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717051746', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717051746')
;
DROP TABLE IF EXISTS adm_sys.zgfy_litigation_info_org_bankrupt_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zgfy_litigation_info_org_bankrupt_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `area_stat` string COMMENT '涉案地点分布', 
  `ay_stat` string COMMENT '涉案案由分布', 
  `c_ah` string COMMENT '案号', 
  `c_ah_hx` string COMMENT '后续案号', 
  `c_ah_ys` string COMMENT '原审案号', 
  `c_gkws_dsr` string COMMENT '当事人', 
  `c_gkws_glah` string COMMENT '相关案件号', 
  `c_gkws_id` string COMMENT '公开文书', 
  `c_gkws_pjjg` string COMMENT '判决结果', 
  `c_slfsxx` string COMMENT '审理方式信息', 
  `c_sqbqbdw` string COMMENT '申请保全标的物', 
  `c_ssdy` string COMMENT '所属地域', 
  `count_beigao` decimal(38,8) COMMENT '被告总数', 
  `count_jie_beigao` decimal(38,8) COMMENT '被告已结案总数', 
  `count_jie_other` decimal(38,8) COMMENT '第三人已结案总数', 
  `count_jie_total` decimal(38,8) COMMENT '已结案总数', 
  `count_jie_yuangao` decimal(38,8) COMMENT '原告已结案总数', 
  `count_other` decimal(38,8) COMMENT '第三人总数', 
  `count_total` decimal(38,8) COMMENT '案件总数', 
  `count_wei_beigao` decimal(38,8) COMMENT '被告未结案总数', 
  `count_wei_other` decimal(38,8) COMMENT '第三人未结案总数', 
  `count_wei_total` decimal(38,8) COMMENT '未结案总数', 
  `count_wei_yuangao` decimal(38,8) COMMENT '原告未结案总数', 
  `count_yuangao` decimal(38,8) COMMENT '原告总数', 
  `d_jarq` string COMMENT '结案时间', 
  `d_larq` timestamp COMMENT '立案时间', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `jafs_stat` string COMMENT '结案方式分布', 
  `larq_stat` string COMMENT '涉案时间分布', 
  `money_beigao` decimal(38,8) COMMENT '被告金额', 
  `money_jie_beigao` decimal(38,8) COMMENT '被告已结案金额', 
  `money_jie_other` decimal(38,8) COMMENT '第三人已结案金额', 
  `money_jie_total` decimal(38,8) COMMENT '已结案金额', 
  `money_jie_yuangao` decimal(38,8) COMMENT '原告已结金额', 
  `money_other` decimal(38,8) COMMENT '第三人金额', 
  `money_total` decimal(38,8) COMMENT '涉案总金额', 
  `money_wei_beigao` decimal(38,8) COMMENT '被告未结案金额', 
  `money_wei_other` decimal(38,8) COMMENT '第三人未结案金额', 
  `money_wei_percent` decimal(38,8) COMMENT '未结案金额百分比', 
  `money_wei_total` decimal(38,8) COMMENT '未结案金额', 
  `money_wei_yuangao` decimal(38,8) COMMENT '原告未结案金额', 
  `money_yuangao` decimal(38,8) COMMENT '原告金额', 
  `n_ajbs` string COMMENT '案件标识', 
  `n_ajjzjd` string COMMENT '案件进展阶段', 
  `n_ajlx` string COMMENT '案件类型', 
  `n_bqqpcje` decimal(38,8) COMMENT '被请求赔偿金额', 
  `n_bqqpcje_level` decimal(38,8) COMMENT '被请求赔偿金额等级', 
  `n_ccxzxje` decimal(38,8) COMMENT '财产刑执行金额', 
  `n_ccxzxje_gj` decimal(38,8) COMMENT '财产刑执行金额估计', 
  `n_ccxzxje_gj_level` decimal(38,8) COMMENT '财产刑执行金额估计等级', 
  `n_ccxzxje_level` decimal(38,8) COMMENT '财产刑执行金额等级', 
  `n_dzzm` string COMMENT '定罪罪名', 
  `n_dzzm_tree` string COMMENT '定罪罪名详细', 
  `n_fzje` decimal(38,8) COMMENT '犯罪金额', 
  `n_fzje_level` decimal(38,8) COMMENT '犯罪金额等级', 
  `n_jaay` string COMMENT '结案案由', 
  `n_jaay_tag` string COMMENT '结案案由标签', 
  `n_jaay_tree` string COMMENT '结案案由详细', 
  `n_jabdje` decimal(38,8) COMMENT '结案标的金额', 
  `n_jabdje_gj` decimal(38,8) COMMENT '结案标的金额估计', 
  `n_jabdje_gj_level` decimal(38,8) COMMENT '结案标的金额估计等级', 
  `n_jabdje_level` decimal(38,8) COMMENT '结案标的金额等级', 
  `n_jafs` string COMMENT '结案方式', 
  `n_jbfy` string COMMENT '经办法院', 
  `n_jbfy_cj` string COMMENT '法院所属层级', 
  `n_laay` string COMMENT '立案案由', 
  `n_laay_tag` string COMMENT '立案案由标签', 
  `n_laay_tree` string COMMENT '立案案由详细', 
  `n_pcjg` string COMMENT '判处结果', 
  `n_pcpcje` decimal(38,8) COMMENT '判处赔偿金额', 
  `n_pcpcje_gj` decimal(38,8) COMMENT '判处赔偿金额估计', 
  `n_pcpcje_gj_level` decimal(38,8) COMMENT '判处赔偿金额估计等级', 
  `n_pcpcje_level` decimal(38,8) COMMENT '判处赔偿金额等级', 
  `n_pj_victory` string COMMENT '胜诉估计', 
  `n_qsbdje` decimal(38,8) COMMENT '起诉标的金额', 
  `n_qsbdje_gj` decimal(38,8) COMMENT '起诉标的金额估计', 
  `n_qsbdje_gj_level` decimal(38,8) COMMENT '起诉标的金额估计等级', 
  `n_qsbdje_level` decimal(38,8) COMMENT '起诉标的金额等级', 
  `n_sjdwje` decimal(38,8) COMMENT '实际到位金额', 
  `n_slcx` string COMMENT '审理程序', 
  `n_sqbqse` string COMMENT '申请保全数额', 
  `n_sqbqse_level` decimal(38,8) COMMENT '申请保全数额等级', 
  `n_sqzxbdje` decimal(38,8) COMMENT '申请执行标的金额', 
  `n_ssdw` string COMMENT '诉讼地位', 
  `n_ssdw_ys` string COMMENT '一审诉讼地位', 
  `n_wzxje` decimal(38,8) COMMENT '未执行金额', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中国法研企业涉诉信息强制清算与破产案件信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zgfy_litigation_info_org_bankrupt_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717051746', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717051746')
;
DROP TABLE IF EXISTS adm_sys.zgfy_litigation_info_org_cases_tree_administrative_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zgfy_litigation_info_org_cases_tree_administrative_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `c_ah` string COMMENT '案号', 
  `case_type` string COMMENT '案件类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `n_ajbs` string COMMENT '案件标识', 
  `next1_c_ah` string COMMENT '第一阶段案号', 
  `next1_case_type` string COMMENT '第一阶段案件类型', 
  `next1_n_ajbs` string COMMENT '第一阶段案件标识', 
  `next1_stage_type` string COMMENT '第一阶段类型', 
  `next2_c_ah` string COMMENT '第二阶段案号', 
  `next2_case_type` string COMMENT '第二阶段案件类型', 
  `next2_n_ajbs` string COMMENT '第二阶段案件标识', 
  `next2_stage_type` string COMMENT '第二阶段类型', 
  `stage_type` string COMMENT '审理阶段类型', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中国法研企业涉诉信息行政案件串联树信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zgfy_litigation_info_org_cases_tree_administrative_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826111')
;
DROP TABLE IF EXISTS adm_sys.zgfy_litigation_info_org_cases_tree_bankrupt_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zgfy_litigation_info_org_cases_tree_bankrupt_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `c_ah` string COMMENT '案号', 
  `case_type` string COMMENT '案件类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `n_ajbs` string COMMENT '案件标识', 
  `next1_c_ah` string COMMENT '第一阶段案号', 
  `next1_case_type` string COMMENT '第一阶段案件类型', 
  `next1_n_ajbs` string COMMENT '第一阶段案件标识', 
  `next1_stage_type` string COMMENT '第一阶段类型', 
  `next2_c_ah` string COMMENT '第二阶段案号', 
  `next2_case_type` string COMMENT '第二阶段案件类型', 
  `next2_n_ajbs` string COMMENT '第二阶段案件标识', 
  `next2_stage_type` string COMMENT '第二阶段类型', 
  `stage_type` string COMMENT '审理阶段类型', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中国法研企业涉诉信息强制清算与破产案件串联树信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zgfy_litigation_info_org_cases_tree_bankrupt_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826115')
;
DROP TABLE IF EXISTS adm_sys.zgfy_litigation_info_org_cases_tree_civil_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zgfy_litigation_info_org_cases_tree_civil_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `c_ah` string COMMENT '案号', 
  `case_type` string COMMENT '案件类型', 
  `code` int COMMENT '码值', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `n_ajbs` string COMMENT '案件标识', 
  `stage_type` string COMMENT '审理阶段类型', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中国法研企业涉诉信息民事案件串联树信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zgfy_litigation_info_org_cases_tree_civil_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826119')
;
DROP TABLE IF EXISTS adm_sys.zgfy_litigation_info_org_cases_tree_criminal_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zgfy_litigation_info_org_cases_tree_criminal_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `c_ah` string COMMENT '案号', 
  `case_type` string COMMENT '案件类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `n_ajbs` string COMMENT '案件标识', 
  `next1_c_ah` string COMMENT '第一阶段案号', 
  `next1_case_type` string COMMENT '第一阶段案件类型', 
  `next1_n_ajbs` string COMMENT '第一阶段案件标识', 
  `next1_stage_type` string COMMENT '第一阶段类型', 
  `next2_c_ah` string COMMENT '第二阶段案号', 
  `next2_case_type` string COMMENT '第二阶段案件类型', 
  `next2_n_ajbs` string COMMENT '第二阶段案件标识', 
  `next2_stage_type` string COMMENT '第二阶段类型', 
  `stage_type` string COMMENT '审理阶段类型', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中国法研企业涉诉信息刑事案件串联树信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zgfy_litigation_info_org_cases_tree_criminal_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826122')
;
DROP TABLE IF EXISTS adm_sys.zgfy_litigation_info_org_cases_tree_implement_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zgfy_litigation_info_org_cases_tree_implement_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `c_ah` string COMMENT '案号', 
  `case_type` string COMMENT '案件类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `n_ajbs` string COMMENT '案件标识', 
  `next1_c_ah` string COMMENT '第一阶段案号', 
  `next1_case_type` string COMMENT '第一阶段案件类型', 
  `next1_n_ajbs` string COMMENT '第一阶段案件标识', 
  `next1_stage_type` string COMMENT '第一阶段类型', 
  `next2_c_ah` string COMMENT '第二阶段案号', 
  `next2_case_type` string COMMENT '第二阶段案件类型', 
  `next2_n_ajbs` string COMMENT '第二阶段案件标识', 
  `next2_stage_type` string COMMENT '第二阶段类型', 
  `stage_type` string COMMENT '审理阶段类型', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中国法研企业涉诉信息执行案件串联树信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zgfy_litigation_info_org_cases_tree_implement_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826127')
;
DROP TABLE IF EXISTS adm_sys.zgfy_litigation_info_org_cases_tree_preservation_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zgfy_litigation_info_org_cases_tree_preservation_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `c_ah` string COMMENT '案号', 
  `case_type` string COMMENT '案件类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `n_ajbs` string COMMENT '案件标识', 
  `next1_c_ah` string COMMENT '第一阶段案号', 
  `next1_case_type` string COMMENT '第一阶段案件类型', 
  `next1_n_ajbs` string COMMENT '第一阶段案件标识', 
  `next1_stage_type` string COMMENT '第一阶段类型', 
  `next2_c_ah` string COMMENT '第二阶段案号', 
  `next2_case_type` string COMMENT '第二阶段案件类型', 
  `next2_n_ajbs` string COMMENT '第二阶段案件标识', 
  `next2_stage_type` string COMMENT '第二阶段类型', 
  `stage_type` string COMMENT '审理阶段类型', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中国法研企业涉诉信息非诉保全审查串联树信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zgfy_litigation_info_org_cases_tree_preservation_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826131')
;
DROP TABLE IF EXISTS adm_sys.zgfy_litigation_info_org_civil_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zgfy_litigation_info_org_civil_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `area_stat` string COMMENT '涉案地点分布', 
  `ay_stat` string COMMENT '涉案案由分布', 
  `c_ah` string COMMENT '案号', 
  `c_ah_hx` string COMMENT '后续案号', 
  `c_ah_ys` string COMMENT '原审案号', 
  `c_gkws_dsr` string COMMENT '当事人', 
  `c_gkws_glah` string COMMENT '相关案件号', 
  `c_gkws_id` string COMMENT '公开文书', 
  `c_gkws_pjjg` string COMMENT '判决结果', 
  `c_slfsxx` string COMMENT '审理方式信息', 
  `c_sqbqbdw` string COMMENT '申请保全标的物', 
  `c_ssdy` string COMMENT '所属地域', 
  `count_beigao` decimal(38,8) COMMENT '被告总数', 
  `count_jie_beigao` decimal(38,8) COMMENT '被告已结案总数', 
  `count_jie_other` decimal(38,8) COMMENT '第三人已结案总数', 
  `count_jie_total` decimal(38,8) COMMENT '已结案总数', 
  `count_jie_yuangao` decimal(38,8) COMMENT '原告已结案总数', 
  `count_other` decimal(38,8) COMMENT '第三人总数', 
  `count_total` decimal(38,8) COMMENT '案件总数', 
  `count_wei_beigao` decimal(38,8) COMMENT '被告未结案总数', 
  `count_wei_other` decimal(38,8) COMMENT '第三人未结案总数', 
  `count_wei_total` decimal(38,8) COMMENT '未结案总数', 
  `count_wei_yuangao` decimal(38,8) COMMENT '原告未结案总数', 
  `count_yuangao` decimal(38,8) COMMENT '原告总数', 
  `d_jarq` string COMMENT '结案时间', 
  `d_larq` timestamp COMMENT '立案时间', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `jafs_stat` string COMMENT '结案方式分布', 
  `larq_stat` string COMMENT '涉案时间分布', 
  `money_beigao` decimal(38,8) COMMENT '被告金额', 
  `money_jie_beigao` decimal(38,8) COMMENT '被告已结案金额', 
  `money_jie_other` decimal(38,8) COMMENT '第三人已结案金额', 
  `money_jie_total` decimal(38,8) COMMENT '已结案金额', 
  `money_jie_yuangao` decimal(38,8) COMMENT '原告已结金额', 
  `money_other` decimal(38,8) COMMENT '第三人金额', 
  `money_total` decimal(38,8) COMMENT '涉案总金额', 
  `money_wei_beigao` decimal(38,8) COMMENT '被告未结案金额', 
  `money_wei_other` decimal(38,8) COMMENT '第三人未结案金额', 
  `money_wei_percent` decimal(38,8) COMMENT '未结案金额百分比', 
  `money_wei_total` decimal(38,8) COMMENT '未结案金额', 
  `money_wei_yuangao` decimal(38,8) COMMENT '原告未结案金额', 
  `money_yuangao` decimal(38,8) COMMENT '原告金额', 
  `n_ajbs` string COMMENT '案件标识', 
  `n_ajjzjd` string COMMENT '案件进展阶段', 
  `n_ajlx` string COMMENT '案件类型', 
  `n_bqqpcje` decimal(38,8) COMMENT '被请求赔偿金额', 
  `n_bqqpcje_level` decimal(38,8) COMMENT '被请求赔偿金额等级', 
  `n_ccxzxje` decimal(38,8) COMMENT '财产刑执行金额', 
  `n_ccxzxje_gj` decimal(38,8) COMMENT '财产刑执行金额估计', 
  `n_ccxzxje_gj_level` decimal(38,8) COMMENT '财产刑执行金额估计等级', 
  `n_ccxzxje_level` decimal(38,8) COMMENT '财产刑执行金额等级', 
  `n_dzzm` string COMMENT '定罪罪名', 
  `n_dzzm_tree` string COMMENT '定罪罪名详细', 
  `n_fzje` decimal(38,8) COMMENT '犯罪金额', 
  `n_fzje_level` decimal(38,8) COMMENT '犯罪金额等级', 
  `n_jaay` string COMMENT '结案案由', 
  `n_jaay_tag` string COMMENT '结案案由标签', 
  `n_jaay_tree` string COMMENT '结案案由详细', 
  `n_jabdje` decimal(38,8) COMMENT '结案标的金额', 
  `n_jabdje_gj` decimal(38,8) COMMENT '结案标的金额估计', 
  `n_jabdje_gj_level` decimal(38,8) COMMENT '结案标的金额估计等级', 
  `n_jabdje_level` decimal(38,8) COMMENT '结案标的金额等级', 
  `n_jafs` string COMMENT '结案方式', 
  `n_jbfy` string COMMENT '经办法院', 
  `n_jbfy_cj` string COMMENT '法院所属层级', 
  `n_laay` string COMMENT '立案案由', 
  `n_laay_tag` string COMMENT '立案案由标签', 
  `n_laay_tree` string COMMENT '立案案由详细', 
  `n_pcjg` string COMMENT '判处结果', 
  `n_pcpcje` decimal(38,8) COMMENT '判处赔偿金额', 
  `n_pcpcje_gj` decimal(38,8) COMMENT '判处赔偿金额估计', 
  `n_pcpcje_gj_level` decimal(38,8) COMMENT '判处赔偿金额估计等级', 
  `n_pcpcje_level` decimal(38,8) COMMENT '判处赔偿金额等级', 
  `n_pj_victory` string COMMENT '胜诉估计', 
  `n_qsbdje` decimal(38,8) COMMENT '起诉标的金额', 
  `n_qsbdje_gj` decimal(38,8) COMMENT '起诉标的金额估计', 
  `n_qsbdje_gj_level` decimal(38,8) COMMENT '起诉标的金额估计等级', 
  `n_qsbdje_level` decimal(38,8) COMMENT '起诉标的金额等级', 
  `n_sjdwje` decimal(38,8) COMMENT '实际到位金额', 
  `n_slcx` string COMMENT '审理程序', 
  `n_sqbqse` string COMMENT '申请保全数额', 
  `n_sqbqse_level` decimal(38,8) COMMENT '申请保全数额等级', 
  `n_sqzxbdje` decimal(38,8) COMMENT '申请执行标的金额', 
  `n_ssdw` string COMMENT '诉讼地位', 
  `n_ssdw_ys` string COMMENT '一审诉讼地位', 
  `n_wzxje` decimal(38,8) COMMENT '未执行金额', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中国法研企业涉诉信息民事案件信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zgfy_litigation_info_org_civil_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717051746', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717051746')
;
DROP TABLE IF EXISTS adm_sys.zgfy_litigation_info_org_count_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zgfy_litigation_info_org_count_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `area_stat` string COMMENT '涉案地点分布', 
  `ay_stat` string COMMENT '涉案案由分布', 
  `c_ah` string COMMENT '案号', 
  `c_ah_hx` string COMMENT '后续案号', 
  `c_ah_ys` string COMMENT '原审案号', 
  `c_gkws_dsr` string COMMENT '当事人', 
  `c_gkws_glah` string COMMENT '相关案件号', 
  `c_gkws_id` string COMMENT '公开文书', 
  `c_gkws_pjjg` string COMMENT '判决结果', 
  `c_slfsxx` string COMMENT '审理方式信息', 
  `c_sqbqbdw` string COMMENT '申请保全标的物', 
  `c_ssdy` string COMMENT '所属地域', 
  `count_beigao` decimal(38,8) COMMENT '被告总数', 
  `count_jie_beigao` decimal(38,8) COMMENT '被告已结案总数', 
  `count_jie_other` decimal(38,8) COMMENT '第三人已结案总数', 
  `count_jie_total` decimal(38,8) COMMENT '已结案总数', 
  `count_jie_yuangao` decimal(38,8) COMMENT '原告已结案总数', 
  `count_other` decimal(38,8) COMMENT '第三人总数', 
  `count_total` decimal(38,8) COMMENT '案件总数', 
  `count_wei_beigao` decimal(38,8) COMMENT '被告未结案总数', 
  `count_wei_other` decimal(38,8) COMMENT '第三人未结案总数', 
  `count_wei_total` decimal(38,8) COMMENT '未结案总数', 
  `count_wei_yuangao` decimal(38,8) COMMENT '原告未结案总数', 
  `count_yuangao` decimal(38,8) COMMENT '原告总数', 
  `d_jarq` string COMMENT '结案时间', 
  `d_larq` timestamp COMMENT '立案时间', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `jafs_stat` string COMMENT '结案方式分布', 
  `larq_stat` string COMMENT '涉案时间分布', 
  `money_beigao` decimal(38,8) COMMENT '被告金额', 
  `money_jie_beigao` decimal(38,8) COMMENT '被告已结案金额', 
  `money_jie_other` decimal(38,8) COMMENT '第三人已结案金额', 
  `money_jie_total` decimal(38,8) COMMENT '已结案金额', 
  `money_jie_yuangao` decimal(38,8) COMMENT '原告已结金额', 
  `money_other` decimal(38,8) COMMENT '第三人金额', 
  `money_total` decimal(38,8) COMMENT '涉案总金额', 
  `money_wei_beigao` decimal(38,8) COMMENT '被告未结案金额', 
  `money_wei_other` decimal(38,8) COMMENT '第三人未结案金额', 
  `money_wei_percent` decimal(38,8) COMMENT '未结案金额百分比', 
  `money_wei_total` decimal(38,8) COMMENT '未结案金额', 
  `money_wei_yuangao` decimal(38,8) COMMENT '原告未结案金额', 
  `money_yuangao` decimal(38,8) COMMENT '原告金额', 
  `n_ajbs` string COMMENT '案件标识', 
  `n_ajjzjd` string COMMENT '案件进展阶段', 
  `n_ajlx` string COMMENT '案件类型', 
  `n_bqqpcje` decimal(38,8) COMMENT '被请求赔偿金额', 
  `n_bqqpcje_level` decimal(38,8) COMMENT '被请求赔偿金额等级', 
  `n_ccxzxje` decimal(38,8) COMMENT '财产刑执行金额', 
  `n_ccxzxje_gj` decimal(38,8) COMMENT '财产刑执行金额估计', 
  `n_ccxzxje_gj_level` decimal(38,8) COMMENT '财产刑执行金额估计等级', 
  `n_ccxzxje_level` decimal(38,8) COMMENT '财产刑执行金额等级', 
  `n_dzzm` string COMMENT '定罪罪名', 
  `n_dzzm_tree` string COMMENT '定罪罪名详细', 
  `n_fzje` decimal(38,8) COMMENT '犯罪金额', 
  `n_fzje_level` decimal(38,8) COMMENT '犯罪金额等级', 
  `n_jaay` string COMMENT '结案案由', 
  `n_jaay_tag` string COMMENT '结案案由标签', 
  `n_jaay_tree` string COMMENT '结案案由详细', 
  `n_jabdje` decimal(38,8) COMMENT '结案标的金额', 
  `n_jabdje_gj` decimal(38,8) COMMENT '结案标的金额估计', 
  `n_jabdje_gj_level` decimal(38,8) COMMENT '结案标的金额估计等级', 
  `n_jabdje_level` decimal(38,8) COMMENT '结案标的金额等级', 
  `n_jafs` string COMMENT '结案方式', 
  `n_jbfy` string COMMENT '经办法院', 
  `n_jbfy_cj` string COMMENT '法院所属层级', 
  `n_laay` string COMMENT '立案案由', 
  `n_laay_tag` string COMMENT '立案案由标签', 
  `n_laay_tree` string COMMENT '立案案由详细', 
  `n_pcjg` string COMMENT '判处结果', 
  `n_pcpcje` decimal(38,8) COMMENT '判处赔偿金额', 
  `n_pcpcje_gj` decimal(38,8) COMMENT '判处赔偿金额估计', 
  `n_pcpcje_gj_level` decimal(38,8) COMMENT '判处赔偿金额估计等级', 
  `n_pcpcje_level` decimal(38,8) COMMENT '判处赔偿金额等级', 
  `n_pj_victory` string COMMENT '胜诉估计', 
  `n_qsbdje` decimal(38,8) COMMENT '起诉标的金额', 
  `n_qsbdje_gj` decimal(38,8) COMMENT '起诉标的金额估计', 
  `n_qsbdje_gj_level` decimal(38,8) COMMENT '起诉标的金额估计等级', 
  `n_qsbdje_level` decimal(38,8) COMMENT '起诉标的金额等级', 
  `n_sjdwje` decimal(38,8) COMMENT '实际到位金额', 
  `n_slcx` string COMMENT '审理程序', 
  `n_sqbqse` string COMMENT '申请保全数额', 
  `n_sqbqse_level` decimal(38,8) COMMENT '申请保全数额等级', 
  `n_sqzxbdje` decimal(38,8) COMMENT '申请执行标的金额', 
  `n_ssdw` string COMMENT '诉讼地位', 
  `n_ssdw_ys` string COMMENT '一审诉讼地位', 
  `n_wzxje` decimal(38,8) COMMENT '未执行金额', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中国法研企业涉诉信息汇总信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zgfy_litigation_info_org_count_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717051746', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717051746')
;
DROP TABLE IF EXISTS adm_sys.zgfy_litigation_info_org_criminal_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zgfy_litigation_info_org_criminal_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `area_stat` string COMMENT '涉案地点分布', 
  `ay_stat` string COMMENT '涉案案由分布', 
  `c_ah` string COMMENT '案号', 
  `c_ah_hx` string COMMENT '后续案号', 
  `c_ah_ys` string COMMENT '原审案号', 
  `c_gkws_dsr` string COMMENT '当事人', 
  `c_gkws_glah` string COMMENT '相关案件号', 
  `c_gkws_id` string COMMENT '公开文书', 
  `c_gkws_pjjg` string COMMENT '判决结果', 
  `c_slfsxx` string COMMENT '审理方式信息', 
  `c_sqbqbdw` string COMMENT '申请保全标的物', 
  `c_ssdy` string COMMENT '所属地域', 
  `count_beigao` decimal(38,8) COMMENT '被告总数', 
  `count_jie_beigao` decimal(38,8) COMMENT '被告已结案总数', 
  `count_jie_other` decimal(38,8) COMMENT '第三人已结案总数', 
  `count_jie_total` decimal(38,8) COMMENT '已结案总数', 
  `count_jie_yuangao` decimal(38,8) COMMENT '原告已结案总数', 
  `count_other` decimal(38,8) COMMENT '第三人总数', 
  `count_total` decimal(38,8) COMMENT '案件总数', 
  `count_wei_beigao` decimal(38,8) COMMENT '被告未结案总数', 
  `count_wei_other` decimal(38,8) COMMENT '第三人未结案总数', 
  `count_wei_total` decimal(38,8) COMMENT '未结案总数', 
  `count_wei_yuangao` decimal(38,8) COMMENT '原告未结案总数', 
  `count_yuangao` decimal(38,8) COMMENT '原告总数', 
  `d_jarq` string COMMENT '结案时间', 
  `d_larq` timestamp COMMENT '立案时间', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `jafs_stat` string COMMENT '结案方式分布', 
  `larq_stat` string COMMENT '涉案时间分布', 
  `money_beigao` decimal(38,8) COMMENT '被告金额', 
  `money_jie_beigao` decimal(38,8) COMMENT '被告已结案金额', 
  `money_jie_other` decimal(38,8) COMMENT '第三人已结案金额', 
  `money_jie_total` decimal(38,8) COMMENT '已结案金额', 
  `money_jie_yuangao` decimal(38,8) COMMENT '原告已结金额', 
  `money_other` decimal(38,8) COMMENT '第三人金额', 
  `money_total` decimal(38,8) COMMENT '涉案总金额', 
  `money_wei_beigao` decimal(38,8) COMMENT '被告未结案金额', 
  `money_wei_other` decimal(38,8) COMMENT '第三人未结案金额', 
  `money_wei_percent` decimal(38,8) COMMENT '未结案金额百分比', 
  `money_wei_total` decimal(38,8) COMMENT '未结案金额', 
  `money_wei_yuangao` decimal(38,8) COMMENT '原告未结案金额', 
  `money_yuangao` decimal(38,8) COMMENT '原告金额', 
  `n_ajbs` string COMMENT '案件标识', 
  `n_ajjzjd` string COMMENT '案件进展阶段', 
  `n_ajlx` string COMMENT '案件类型', 
  `n_bqqpcje` decimal(38,8) COMMENT '被请求赔偿金额', 
  `n_bqqpcje_level` decimal(38,8) COMMENT '被请求赔偿金额等级', 
  `n_ccxzxje` decimal(38,8) COMMENT '财产刑执行金额', 
  `n_ccxzxje_gj` decimal(38,8) COMMENT '财产刑执行金额估计', 
  `n_ccxzxje_gj_level` decimal(38,8) COMMENT '财产刑执行金额估计等级', 
  `n_ccxzxje_level` decimal(38,8) COMMENT '财产刑执行金额等级', 
  `n_dzzm` string COMMENT '定罪罪名', 
  `n_dzzm_tree` string COMMENT '定罪罪名详细', 
  `n_fzje` decimal(38,8) COMMENT '犯罪金额', 
  `n_fzje_level` decimal(38,8) COMMENT '犯罪金额等级', 
  `n_jaay` string COMMENT '结案案由', 
  `n_jaay_tag` string COMMENT '结案案由标签', 
  `n_jaay_tree` string COMMENT '结案案由详细', 
  `n_jabdje` decimal(38,8) COMMENT '结案标的金额', 
  `n_jabdje_gj` decimal(38,8) COMMENT '结案标的金额估计', 
  `n_jabdje_gj_level` decimal(38,8) COMMENT '结案标的金额估计等级', 
  `n_jabdje_level` decimal(38,8) COMMENT '结案标的金额等级', 
  `n_jafs` string COMMENT '结案方式', 
  `n_jbfy` string COMMENT '经办法院', 
  `n_jbfy_cj` string COMMENT '法院所属层级', 
  `n_laay` string COMMENT '立案案由', 
  `n_laay_tag` string COMMENT '立案案由标签', 
  `n_laay_tree` string COMMENT '立案案由详细', 
  `n_pcjg` string COMMENT '判处结果', 
  `n_pcpcje` decimal(38,8) COMMENT '判处赔偿金额', 
  `n_pcpcje_gj` decimal(38,8) COMMENT '判处赔偿金额估计', 
  `n_pcpcje_gj_level` decimal(38,8) COMMENT '判处赔偿金额估计等级', 
  `n_pcpcje_level` decimal(38,8) COMMENT '判处赔偿金额等级', 
  `n_pj_victory` string COMMENT '胜诉估计', 
  `n_qsbdje` decimal(38,8) COMMENT '起诉标的金额', 
  `n_qsbdje_gj` decimal(38,8) COMMENT '起诉标的金额估计', 
  `n_qsbdje_gj_level` decimal(38,8) COMMENT '起诉标的金额估计等级', 
  `n_qsbdje_level` decimal(38,8) COMMENT '起诉标的金额等级', 
  `n_sjdwje` decimal(38,8) COMMENT '实际到位金额', 
  `n_slcx` string COMMENT '审理程序', 
  `n_sqbqse` string COMMENT '申请保全数额', 
  `n_sqbqse_level` decimal(38,8) COMMENT '申请保全数额等级', 
  `n_sqzxbdje` decimal(38,8) COMMENT '申请执行标的金额', 
  `n_ssdw` string COMMENT '诉讼地位', 
  `n_ssdw_ys` string COMMENT '一审诉讼地位', 
  `n_wzxje` decimal(38,8) COMMENT '未执行金额', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中国法研企业涉诉信息刑事案件信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zgfy_litigation_info_org_criminal_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717051747', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717051747')
;
DROP TABLE IF EXISTS adm_sys.zgfy_litigation_info_org_implement_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zgfy_litigation_info_org_implement_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `area_stat` string COMMENT '涉案地点分布', 
  `ay_stat` string COMMENT '涉案案由分布', 
  `c_ah` string COMMENT '案号', 
  `c_ah_hx` string COMMENT '后续案号', 
  `c_ah_ys` string COMMENT '原审案号', 
  `c_gkws_dsr` string COMMENT '当事人', 
  `c_gkws_glah` string COMMENT '相关案件号', 
  `c_gkws_id` string COMMENT '公开文书', 
  `c_gkws_pjjg` string COMMENT '判决结果', 
  `c_slfsxx` string COMMENT '审理方式信息', 
  `c_sqbqbdw` string COMMENT '申请保全标的物', 
  `c_ssdy` string COMMENT '所属地域', 
  `count_beigao` decimal(38,8) COMMENT '被告总数', 
  `count_jie_beigao` decimal(38,8) COMMENT '被告已结案总数', 
  `count_jie_other` decimal(38,8) COMMENT '第三人已结案总数', 
  `count_jie_total` decimal(38,8) COMMENT '已结案总数', 
  `count_jie_yuangao` decimal(38,8) COMMENT '原告已结案总数', 
  `count_other` decimal(38,8) COMMENT '第三人总数', 
  `count_total` decimal(38,8) COMMENT '案件总数', 
  `count_wei_beigao` decimal(38,8) COMMENT '被告未结案总数', 
  `count_wei_other` decimal(38,8) COMMENT '第三人未结案总数', 
  `count_wei_total` decimal(38,8) COMMENT '未结案总数', 
  `count_wei_yuangao` decimal(38,8) COMMENT '原告未结案总数', 
  `count_yuangao` decimal(38,8) COMMENT '原告总数', 
  `d_jarq` string COMMENT '结案时间', 
  `d_larq` timestamp COMMENT '立案时间', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `jafs_stat` string COMMENT '结案方式分布', 
  `larq_stat` string COMMENT '涉案时间分布', 
  `money_beigao` decimal(38,8) COMMENT '被告金额', 
  `money_jie_beigao` decimal(38,8) COMMENT '被告已结案金额', 
  `money_jie_other` decimal(38,8) COMMENT '第三人已结案金额', 
  `money_jie_total` decimal(38,8) COMMENT '已结案金额', 
  `money_jie_yuangao` decimal(38,8) COMMENT '原告已结金额', 
  `money_other` decimal(38,8) COMMENT '第三人金额', 
  `money_total` decimal(38,8) COMMENT '涉案总金额', 
  `money_wei_beigao` decimal(38,8) COMMENT '被告未结案金额', 
  `money_wei_other` decimal(38,8) COMMENT '第三人未结案金额', 
  `money_wei_percent` decimal(38,8) COMMENT '未结案金额百分比', 
  `money_wei_total` decimal(38,8) COMMENT '未结案金额', 
  `money_wei_yuangao` decimal(38,8) COMMENT '原告未结案金额', 
  `money_yuangao` decimal(38,8) COMMENT '原告金额', 
  `n_ajbs` string COMMENT '案件标识', 
  `n_ajjzjd` string COMMENT '案件进展阶段', 
  `n_ajlx` string COMMENT '案件类型', 
  `n_bqqpcje` decimal(38,8) COMMENT '被请求赔偿金额', 
  `n_bqqpcje_level` decimal(38,8) COMMENT '被请求赔偿金额等级', 
  `n_ccxzxje` decimal(38,8) COMMENT '财产刑执行金额', 
  `n_ccxzxje_gj` decimal(38,8) COMMENT '财产刑执行金额估计', 
  `n_ccxzxje_gj_level` decimal(38,8) COMMENT '财产刑执行金额估计等级', 
  `n_ccxzxje_level` decimal(38,8) COMMENT '财产刑执行金额等级', 
  `n_dzzm` string COMMENT '定罪罪名', 
  `n_dzzm_tree` string COMMENT '定罪罪名详细', 
  `n_fzje` decimal(38,8) COMMENT '犯罪金额', 
  `n_fzje_level` decimal(38,8) COMMENT '犯罪金额等级', 
  `n_jaay` string COMMENT '结案案由', 
  `n_jaay_tag` string COMMENT '结案案由标签', 
  `n_jaay_tree` string COMMENT '结案案由详细', 
  `n_jabdje` decimal(38,8) COMMENT '结案标的金额', 
  `n_jabdje_gj` decimal(38,8) COMMENT '结案标的金额估计', 
  `n_jabdje_gj_level` decimal(38,8) COMMENT '结案标的金额估计等级', 
  `n_jabdje_level` decimal(38,8) COMMENT '结案标的金额等级', 
  `n_jafs` string COMMENT '结案方式', 
  `n_jbfy` string COMMENT '经办法院', 
  `n_jbfy_cj` string COMMENT '法院所属层级', 
  `n_laay` string COMMENT '立案案由', 
  `n_laay_tag` string COMMENT '立案案由标签', 
  `n_laay_tree` string COMMENT '立案案由详细', 
  `n_pcjg` string COMMENT '判处结果', 
  `n_pcpcje` decimal(38,8) COMMENT '判处赔偿金额', 
  `n_pcpcje_gj` decimal(38,8) COMMENT '判处赔偿金额估计', 
  `n_pcpcje_gj_level` decimal(38,8) COMMENT '判处赔偿金额估计等级', 
  `n_pcpcje_level` decimal(38,8) COMMENT '判处赔偿金额等级', 
  `n_pj_victory` string COMMENT '胜诉估计', 
  `n_qsbdje` decimal(38,8) COMMENT '起诉标的金额', 
  `n_qsbdje_gj` decimal(38,8) COMMENT '起诉标的金额估计', 
  `n_qsbdje_gj_level` decimal(38,8) COMMENT '起诉标的金额估计等级', 
  `n_qsbdje_level` decimal(38,8) COMMENT '起诉标的金额等级', 
  `n_sjdwje` decimal(38,8) COMMENT '实际到位金额', 
  `n_slcx` string COMMENT '审理程序', 
  `n_sqbqse` string COMMENT '申请保全数额', 
  `n_sqbqse_level` decimal(38,8) COMMENT '申请保全数额等级', 
  `n_sqzxbdje` decimal(38,8) COMMENT '申请执行标的金额', 
  `n_ssdw` string COMMENT '诉讼地位', 
  `n_ssdw_ys` string COMMENT '一审诉讼地位', 
  `n_wzxje` decimal(38,8) COMMENT '未执行金额', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中国法研企业涉诉信息执行案件信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zgfy_litigation_info_org_implement_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717051747', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717051747')
;
DROP TABLE IF EXISTS adm_sys.zgfy_litigation_info_org_preservation_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zgfy_litigation_info_org_preservation_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `area_stat` string COMMENT '涉案地点分布', 
  `ay_stat` string COMMENT '涉案案由分布', 
  `c_ah` string COMMENT '案号', 
  `c_ah_hx` string COMMENT '后续案号', 
  `c_ah_ys` string COMMENT '原审案号', 
  `c_gkws_dsr` string COMMENT '当事人', 
  `c_gkws_glah` string COMMENT '相关案件号', 
  `c_gkws_id` string COMMENT '公开文书', 
  `c_gkws_pjjg` string COMMENT '判决结果', 
  `c_slfsxx` string COMMENT '审理方式信息', 
  `c_sqbqbdw` string COMMENT '申请保全标的物', 
  `c_ssdy` string COMMENT '所属地域', 
  `count_beigao` decimal(38,8) COMMENT '被告总数', 
  `count_jie_beigao` decimal(38,8) COMMENT '被告已结案总数', 
  `count_jie_other` decimal(38,8) COMMENT '第三人已结案总数', 
  `count_jie_total` decimal(38,8) COMMENT '已结案总数', 
  `count_jie_yuangao` decimal(38,8) COMMENT '原告已结案总数', 
  `count_other` decimal(38,8) COMMENT '第三人总数', 
  `count_total` decimal(38,8) COMMENT '案件总数', 
  `count_wei_beigao` decimal(38,8) COMMENT '被告未结案总数', 
  `count_wei_other` decimal(38,8) COMMENT '第三人未结案总数', 
  `count_wei_total` decimal(38,8) COMMENT '未结案总数', 
  `count_wei_yuangao` decimal(38,8) COMMENT '原告未结案总数', 
  `count_yuangao` decimal(38,8) COMMENT '原告总数', 
  `d_jarq` string COMMENT '结案时间', 
  `d_larq` timestamp COMMENT '立案时间', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `jafs_stat` string COMMENT '结案方式分布', 
  `larq_stat` string COMMENT '涉案时间分布', 
  `money_beigao` decimal(38,8) COMMENT '被告金额', 
  `money_jie_beigao` decimal(38,8) COMMENT '被告已结案金额', 
  `money_jie_other` decimal(38,8) COMMENT '第三人已结案金额', 
  `money_jie_total` decimal(38,8) COMMENT '已结案金额', 
  `money_jie_yuangao` decimal(38,8) COMMENT '原告已结金额', 
  `money_other` decimal(38,8) COMMENT '第三人金额', 
  `money_total` decimal(38,8) COMMENT '涉案总金额', 
  `money_wei_beigao` decimal(38,8) COMMENT '被告未结案金额', 
  `money_wei_other` decimal(38,8) COMMENT '第三人未结案金额', 
  `money_wei_percent` decimal(38,8) COMMENT '未结案金额百分比', 
  `money_wei_total` decimal(38,8) COMMENT '未结案金额', 
  `money_wei_yuangao` decimal(38,8) COMMENT '原告未结案金额', 
  `money_yuangao` decimal(38,8) COMMENT '原告金额', 
  `n_ajbs` string COMMENT '案件标识', 
  `n_ajjzjd` string COMMENT '案件进展阶段', 
  `n_ajlx` string COMMENT '案件类型', 
  `n_bqqpcje` decimal(38,8) COMMENT '被请求赔偿金额', 
  `n_bqqpcje_level` decimal(38,8) COMMENT '被请求赔偿金额等级', 
  `n_ccxzxje` decimal(38,8) COMMENT '财产刑执行金额', 
  `n_ccxzxje_gj` decimal(38,8) COMMENT '财产刑执行金额估计', 
  `n_ccxzxje_gj_level` decimal(38,8) COMMENT '财产刑执行金额估计等级', 
  `n_ccxzxje_level` decimal(38,8) COMMENT '财产刑执行金额等级', 
  `n_dzzm` string COMMENT '定罪罪名', 
  `n_dzzm_tree` string COMMENT '定罪罪名详细', 
  `n_fzje` decimal(38,8) COMMENT '犯罪金额', 
  `n_fzje_level` decimal(38,8) COMMENT '犯罪金额等级', 
  `n_jaay` string COMMENT '结案案由', 
  `n_jaay_tag` string COMMENT '结案案由标签', 
  `n_jaay_tree` string COMMENT '结案案由详细', 
  `n_jabdje` decimal(38,8) COMMENT '结案标的金额', 
  `n_jabdje_gj` decimal(38,8) COMMENT '结案标的金额估计', 
  `n_jabdje_gj_level` decimal(38,8) COMMENT '结案标的金额估计等级', 
  `n_jabdje_level` decimal(38,8) COMMENT '结案标的金额等级', 
  `n_jafs` string COMMENT '结案方式', 
  `n_jbfy` string COMMENT '经办法院', 
  `n_jbfy_cj` string COMMENT '法院所属层级', 
  `n_laay` string COMMENT '立案案由', 
  `n_laay_tag` string COMMENT '立案案由标签', 
  `n_laay_tree` string COMMENT '立案案由详细', 
  `n_pcjg` string COMMENT '判处结果', 
  `n_pcpcje` decimal(38,8) COMMENT '判处赔偿金额', 
  `n_pcpcje_gj` decimal(38,8) COMMENT '判处赔偿金额估计', 
  `n_pcpcje_gj_level` decimal(38,8) COMMENT '判处赔偿金额估计等级', 
  `n_pcpcje_level` decimal(38,8) COMMENT '判处赔偿金额等级', 
  `n_pj_victory` string COMMENT '胜诉估计', 
  `n_qsbdje` decimal(38,8) COMMENT '起诉标的金额', 
  `n_qsbdje_gj` decimal(38,8) COMMENT '起诉标的金额估计', 
  `n_qsbdje_gj_level` decimal(38,8) COMMENT '起诉标的金额估计等级', 
  `n_qsbdje_level` decimal(38,8) COMMENT '起诉标的金额等级', 
  `n_sjdwje` decimal(38,8) COMMENT '实际到位金额', 
  `n_slcx` string COMMENT '审理程序', 
  `n_sqbqse` string COMMENT '申请保全数额', 
  `n_sqbqse_level` decimal(38,8) COMMENT '申请保全数额等级', 
  `n_sqzxbdje` decimal(38,8) COMMENT '申请执行标的金额', 
  `n_ssdw` string COMMENT '诉讼地位', 
  `n_ssdw_ys` string COMMENT '一审诉讼地位', 
  `n_wzxje` decimal(38,8) COMMENT '未执行金额', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中国法研企业涉诉信息非诉保全审查信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zgfy_litigation_info_org_preservation_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717051747', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717051747')
;
DROP TABLE IF EXISTS adm_sys.zgfy_litigation_info_people_administrative_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zgfy_litigation_info_people_administrative_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `area_stat` string COMMENT '涉案地点分布', 
  `ay_stat` string COMMENT '涉案案由分布', 
  `c_ah` string COMMENT '案号', 
  `c_ah_hx` string COMMENT '后续案号', 
  `c_ah_ys` string COMMENT '原审案号', 
  `c_gkws_dsr` string COMMENT '当事人', 
  `c_gkws_glah` string COMMENT '相关案件号', 
  `c_gkws_id` string COMMENT '公开文书', 
  `c_gkws_pjjg` string COMMENT '判决结果', 
  `c_slfsxx` string COMMENT '审理方式信息', 
  `c_sqbqbdw` string COMMENT '申请保全标的物', 
  `c_ssdy` string COMMENT '所属地域', 
  `count_beigao` decimal(38,8) COMMENT '被告总数', 
  `count_jie_beigao` decimal(38,8) COMMENT '被告已结案总数', 
  `count_jie_other` decimal(38,8) COMMENT '第三人已结案总数', 
  `count_jie_total` decimal(38,8) COMMENT '已结案总数', 
  `count_jie_yuangao` decimal(38,8) COMMENT '原告已结案总数', 
  `count_other` decimal(38,8) COMMENT '第三人总数', 
  `count_total` decimal(38,8) COMMENT '案件总数', 
  `count_wei_beigao` decimal(38,8) COMMENT '被告未结案总数', 
  `count_wei_other` decimal(38,8) COMMENT '第三人未结案总数', 
  `count_wei_total` decimal(38,8) COMMENT '未结案总数', 
  `count_wei_yuangao` decimal(38,8) COMMENT '原告未结案总数', 
  `count_yuangao` decimal(38,8) COMMENT '原告总数', 
  `d_jarq` string COMMENT '结案时间', 
  `d_larq` timestamp COMMENT '立案时间', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `jafs_stat` string COMMENT '结案方式分布', 
  `larq_stat` string COMMENT '涉案时间分布', 
  `money_beigao` decimal(38,8) COMMENT '被告金额', 
  `money_jie_beigao` decimal(38,8) COMMENT '被告已结案金额', 
  `money_jie_other` decimal(38,8) COMMENT '第三人已结案金额', 
  `money_jie_total` decimal(38,8) COMMENT '已结案金额', 
  `money_jie_yuangao` decimal(38,8) COMMENT '原告已结金额', 
  `money_other` decimal(38,8) COMMENT '第三人金额', 
  `money_total` decimal(38,8) COMMENT '涉案总金额', 
  `money_wei_beigao` decimal(38,8) COMMENT '被告未结案金额', 
  `money_wei_other` decimal(38,8) COMMENT '第三人未结案金额', 
  `money_wei_percent` decimal(38,8) COMMENT '未结案金额百分比', 
  `money_wei_total` decimal(38,8) COMMENT '未结案金额', 
  `money_wei_yuangao` decimal(38,8) COMMENT '原告未结案金额', 
  `money_yuangao` decimal(38,8) COMMENT '原告金额', 
  `n_ajbs` string COMMENT '案件标识', 
  `n_ajjzjd` string COMMENT '案件进展阶段', 
  `n_ajlx` string COMMENT '案件类型', 
  `n_bqqpcje` decimal(38,8) COMMENT '被请求赔偿金额', 
  `n_bqqpcje_level` decimal(38,8) COMMENT '被请求赔偿金额等级', 
  `n_ccxzxje` decimal(38,8) COMMENT '财产刑执行金额', 
  `n_ccxzxje_gj` decimal(38,8) COMMENT '财产刑执行金额估计', 
  `n_ccxzxje_gj_level` decimal(38,8) COMMENT '财产刑执行金额估计等级', 
  `n_ccxzxje_level` decimal(38,8) COMMENT '财产刑执行金额等级', 
  `n_dzzm` string COMMENT '定罪罪名', 
  `n_dzzm_tree` string COMMENT '定罪罪名详细', 
  `n_fzje` decimal(38,8) COMMENT '犯罪金额', 
  `n_fzje_level` decimal(38,8) COMMENT '犯罪金额等级', 
  `n_jaay` string COMMENT '结案案由', 
  `n_jaay_tag` string COMMENT '结案案由标签', 
  `n_jaay_tree` string COMMENT '结案案由详细', 
  `n_jabdje` decimal(38,8) COMMENT '结案标的金额', 
  `n_jabdje_gj` decimal(38,8) COMMENT '结案标的金额估计', 
  `n_jabdje_gj_level` decimal(38,8) COMMENT '结案标的金额估计等级', 
  `n_jabdje_level` decimal(38,8) COMMENT '结案标的金额等级', 
  `n_jafs` string COMMENT '结案方式', 
  `n_jbfy` string COMMENT '经办法院', 
  `n_jbfy_cj` string COMMENT '法院所属层级', 
  `n_laay` string COMMENT '立案案由', 
  `n_laay_tag` string COMMENT '立案案由标签', 
  `n_laay_tree` string COMMENT '立案案由详细', 
  `n_pcjg` string COMMENT '判处结果', 
  `n_pcpcje` decimal(38,8) COMMENT '判处赔偿金额', 
  `n_pcpcje_gj` decimal(38,8) COMMENT '判处赔偿金额估计', 
  `n_pcpcje_gj_level` decimal(38,8) COMMENT '判处赔偿金额估计等级', 
  `n_pcpcje_level` decimal(38,8) COMMENT '判处赔偿金额等级', 
  `n_pj_victory` string COMMENT '胜诉估计', 
  `n_qsbdje` decimal(38,8) COMMENT '起诉标的金额', 
  `n_qsbdje_gj` decimal(38,8) COMMENT '起诉标的金额估计', 
  `n_qsbdje_gj_level` decimal(38,8) COMMENT '起诉标的金额估计等级', 
  `n_qsbdje_level` decimal(38,8) COMMENT '起诉标的金额等级', 
  `n_sjdwje` decimal(38,8) COMMENT '实际到位金额', 
  `n_slcx` string COMMENT '审理程序', 
  `n_sqbqse` string COMMENT '申请保全数额', 
  `n_sqbqse_level` decimal(38,8) COMMENT '申请保全数额等级', 
  `n_sqzxbdje` decimal(38,8) COMMENT '申请执行标的金额', 
  `n_ssdw` string COMMENT '诉讼地位', 
  `n_ssdw_ys` string COMMENT '一审诉讼地位', 
  `n_wzxje` decimal(38,8) COMMENT '未执行金额', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中国法研个人涉诉信息行政案件信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zgfy_litigation_info_people_administrative_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717051761', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717051761')
;
DROP TABLE IF EXISTS adm_sys.zgfy_litigation_info_people_bankrupt_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zgfy_litigation_info_people_bankrupt_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `area_stat` string COMMENT '涉案地点分布', 
  `ay_stat` string COMMENT '涉案案由分布', 
  `c_ah` string COMMENT '案号', 
  `c_ah_hx` string COMMENT '后续案号', 
  `c_ah_ys` string COMMENT '原审案号', 
  `c_gkws_dsr` string COMMENT '当事人', 
  `c_gkws_glah` string COMMENT '相关案件号', 
  `c_gkws_id` string COMMENT '公开文书', 
  `c_gkws_pjjg` string COMMENT '判决结果', 
  `c_slfsxx` string COMMENT '审理方式信息', 
  `c_sqbqbdw` string COMMENT '申请保全标的物', 
  `c_ssdy` string COMMENT '所属地域', 
  `count_beigao` decimal(38,8) COMMENT '被告总数', 
  `count_jie_beigao` decimal(38,8) COMMENT '被告已结案总数', 
  `count_jie_other` decimal(38,8) COMMENT '第三人已结案总数', 
  `count_jie_total` decimal(38,8) COMMENT '已结案总数', 
  `count_jie_yuangao` decimal(38,8) COMMENT '原告已结案总数', 
  `count_other` decimal(38,8) COMMENT '第三人总数', 
  `count_total` decimal(38,8) COMMENT '案件总数', 
  `count_wei_beigao` decimal(38,8) COMMENT '被告未结案总数', 
  `count_wei_other` decimal(38,8) COMMENT '第三人未结案总数', 
  `count_wei_total` decimal(38,8) COMMENT '未结案总数', 
  `count_wei_yuangao` decimal(38,8) COMMENT '原告未结案总数', 
  `count_yuangao` decimal(38,8) COMMENT '原告总数', 
  `d_jarq` string COMMENT '结案时间', 
  `d_larq` timestamp COMMENT '立案时间', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `jafs_stat` string COMMENT '结案方式分布', 
  `larq_stat` string COMMENT '涉案时间分布', 
  `money_beigao` decimal(38,8) COMMENT '被告金额', 
  `money_jie_beigao` decimal(38,8) COMMENT '被告已结案金额', 
  `money_jie_other` decimal(38,8) COMMENT '第三人已结案金额', 
  `money_jie_total` decimal(38,8) COMMENT '已结案金额', 
  `money_jie_yuangao` decimal(38,8) COMMENT '原告已结金额', 
  `money_other` decimal(38,8) COMMENT '第三人金额', 
  `money_total` decimal(38,8) COMMENT '涉案总金额', 
  `money_wei_beigao` decimal(38,8) COMMENT '被告未结案金额', 
  `money_wei_other` decimal(38,8) COMMENT '第三人未结案金额', 
  `money_wei_percent` decimal(38,8) COMMENT '未结案金额百分比', 
  `money_wei_total` decimal(38,8) COMMENT '未结案金额', 
  `money_wei_yuangao` decimal(38,8) COMMENT '原告未结案金额', 
  `money_yuangao` decimal(38,8) COMMENT '原告金额', 
  `n_ajbs` string COMMENT '案件标识', 
  `n_ajjzjd` string COMMENT '案件进展阶段', 
  `n_ajlx` string COMMENT '案件类型', 
  `n_bqqpcje` decimal(38,8) COMMENT '被请求赔偿金额', 
  `n_bqqpcje_level` decimal(38,8) COMMENT '被请求赔偿金额等级', 
  `n_ccxzxje` decimal(38,8) COMMENT '财产刑执行金额', 
  `n_ccxzxje_gj` decimal(38,8) COMMENT '财产刑执行金额估计', 
  `n_ccxzxje_gj_level` decimal(38,8) COMMENT '财产刑执行金额估计等级', 
  `n_ccxzxje_level` decimal(38,8) COMMENT '财产刑执行金额等级', 
  `n_dzzm` string COMMENT '定罪罪名', 
  `n_dzzm_tree` string COMMENT '定罪罪名详细', 
  `n_fzje` decimal(38,8) COMMENT '犯罪金额', 
  `n_fzje_level` decimal(38,8) COMMENT '犯罪金额等级', 
  `n_jaay` string COMMENT '结案案由', 
  `n_jaay_tag` string COMMENT '结案案由标签', 
  `n_jaay_tree` string COMMENT '结案案由详细', 
  `n_jabdje` decimal(38,8) COMMENT '结案标的金额', 
  `n_jabdje_gj` decimal(38,8) COMMENT '结案标的金额估计', 
  `n_jabdje_gj_level` decimal(38,8) COMMENT '结案标的金额估计等级', 
  `n_jabdje_level` decimal(38,8) COMMENT '结案标的金额等级', 
  `n_jafs` string COMMENT '结案方式', 
  `n_jbfy` string COMMENT '经办法院', 
  `n_jbfy_cj` string COMMENT '法院所属层级', 
  `n_laay` string COMMENT '立案案由', 
  `n_laay_tag` string COMMENT '立案案由标签', 
  `n_laay_tree` string COMMENT '立案案由详细', 
  `n_pcjg` string COMMENT '判处结果', 
  `n_pcpcje` decimal(38,8) COMMENT '判处赔偿金额', 
  `n_pcpcje_gj` decimal(38,8) COMMENT '判处赔偿金额估计', 
  `n_pcpcje_gj_level` decimal(38,8) COMMENT '判处赔偿金额估计等级', 
  `n_pcpcje_level` decimal(38,8) COMMENT '判处赔偿金额等级', 
  `n_pj_victory` string COMMENT '胜诉估计', 
  `n_qsbdje` decimal(38,8) COMMENT '起诉标的金额', 
  `n_qsbdje_gj` decimal(38,8) COMMENT '起诉标的金额估计', 
  `n_qsbdje_gj_level` decimal(38,8) COMMENT '起诉标的金额估计等级', 
  `n_qsbdje_level` decimal(38,8) COMMENT '起诉标的金额等级', 
  `n_sjdwje` decimal(38,8) COMMENT '实际到位金额', 
  `n_slcx` string COMMENT '审理程序', 
  `n_sqbqse` string COMMENT '申请保全数额', 
  `n_sqbqse_level` decimal(38,8) COMMENT '申请保全数额等级', 
  `n_sqzxbdje` decimal(38,8) COMMENT '申请执行标的金额', 
  `n_ssdw` string COMMENT '诉讼地位', 
  `n_ssdw_ys` string COMMENT '一审诉讼地位', 
  `n_wzxje` decimal(38,8) COMMENT '未执行金额', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中国法研个人涉诉信息强制清算与破产案件信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zgfy_litigation_info_people_bankrupt_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717051761', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717051761')
;
DROP TABLE IF EXISTS adm_sys.zgfy_litigation_info_people_cases_tree_administrative_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zgfy_litigation_info_people_cases_tree_administrative_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `c_ah` string COMMENT '案号', 
  `case_type` string COMMENT '案件类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `n_ajbs` string COMMENT '案件标识', 
  `next1_c_ah` string COMMENT '第一阶段案号', 
  `next1_case_type` string COMMENT '第一阶段案件类型', 
  `next1_n_ajbs` string COMMENT '第一阶段案件标识', 
  `next1_stage_type` string COMMENT '第一阶段类型', 
  `stage_type` string COMMENT '审理阶段类型', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中国法研个人涉诉信息行政案件串联树信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zgfy_litigation_info_people_cases_tree_administrative_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826160')
;
DROP TABLE IF EXISTS adm_sys.zgfy_litigation_info_people_cases_tree_bankrupt_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zgfy_litigation_info_people_cases_tree_bankrupt_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `c_ah` string COMMENT '案号', 
  `case_type` string COMMENT '案件类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `n_ajbs` string COMMENT '案件标识', 
  `next1_c_ah` string COMMENT '第一阶段案号', 
  `next1_case_type` string COMMENT '第一阶段案件类型', 
  `next1_n_ajbs` string COMMENT '第一阶段案件标识', 
  `next1_stage_type` string COMMENT '第一阶段类型', 
  `stage_type` string COMMENT '审理阶段类型', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中国法研个人涉诉信息强制清算与破产案件串联树信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zgfy_litigation_info_people_cases_tree_bankrupt_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712914754')
;
DROP TABLE IF EXISTS adm_sys.zgfy_litigation_info_people_cases_tree_civil_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zgfy_litigation_info_people_cases_tree_civil_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `c_ah` string COMMENT '案号', 
  `case_type` string COMMENT '案件类型', 
  `code` int COMMENT '码值', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `n_ajbs` string COMMENT '案件标识', 
  `stage_type` string COMMENT '审理阶段类型', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中国法研个人涉诉信息民事案件串联树信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zgfy_litigation_info_people_cases_tree_civil_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717051762', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717051762')
;
DROP TABLE IF EXISTS adm_sys.zgfy_litigation_info_people_cases_tree_criminal_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zgfy_litigation_info_people_cases_tree_criminal_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `c_ah` string COMMENT '案号', 
  `case_type` string COMMENT '案件类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `n_ajbs` string COMMENT '案件标识', 
  `next1_c_ah` string COMMENT '第一阶段案号', 
  `next1_case_type` string COMMENT '第一阶段案件类型', 
  `next1_n_ajbs` string COMMENT '第一阶段案件标识', 
  `next1_stage_type` string COMMENT '第一阶段类型', 
  `stage_type` string COMMENT '审理阶段类型', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中国法研个人涉诉信息刑事案件串联树信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zgfy_litigation_info_people_cases_tree_criminal_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826168')
;
DROP TABLE IF EXISTS adm_sys.zgfy_litigation_info_people_cases_tree_implement_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zgfy_litigation_info_people_cases_tree_implement_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `c_ah` string COMMENT '案号', 
  `case_type` string COMMENT '案件类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `n_ajbs` string COMMENT '案件标识', 
  `next1_c_ah` string COMMENT '第一阶段案号', 
  `next1_case_type` string COMMENT '第一阶段案件类型', 
  `next1_n_ajbs` string COMMENT '第一阶段案件标识', 
  `next1_stage_type` string COMMENT '第一阶段类型', 
  `stage_type` string COMMENT '审理阶段类型', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中国法研个人涉诉信息执行案件串联树信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zgfy_litigation_info_people_cases_tree_implement_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826172')
;
DROP TABLE IF EXISTS adm_sys.zgfy_litigation_info_people_cases_tree_preservation_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zgfy_litigation_info_people_cases_tree_preservation_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `c_ah` string COMMENT '案号', 
  `case_type` string COMMENT '案件类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `n_ajbs` string COMMENT '案件标识', 
  `next1_c_ah` string COMMENT '第一阶段案号', 
  `next1_case_type` string COMMENT '第一阶段案件类型', 
  `next1_n_ajbs` string COMMENT '第一阶段案件标识', 
  `next1_stage_type` string COMMENT '第一阶段类型', 
  `stage_type` string COMMENT '审理阶段类型', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中国法研个人涉诉信息非诉保全审查串联树信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zgfy_litigation_info_people_cases_tree_preservation_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826176')
;
DROP TABLE IF EXISTS adm_sys.zgfy_litigation_info_people_civil_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zgfy_litigation_info_people_civil_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `area_stat` string COMMENT '涉案地点分布', 
  `ay_stat` string COMMENT '涉案案由分布', 
  `c_ah` string COMMENT '案号', 
  `c_ah_hx` string COMMENT '后续案号', 
  `c_ah_ys` string COMMENT '原审案号', 
  `c_gkws_dsr` string COMMENT '当事人', 
  `c_gkws_glah` string COMMENT '相关案件号', 
  `c_gkws_id` string COMMENT '公开文书', 
  `c_gkws_pjjg` string COMMENT '判决结果', 
  `c_slfsxx` string COMMENT '审理方式信息', 
  `c_sqbqbdw` string COMMENT '申请保全标的物', 
  `c_ssdy` string COMMENT '所属地域', 
  `count_beigao` decimal(38,8) COMMENT '被告总数', 
  `count_jie_beigao` decimal(38,8) COMMENT '被告已结案总数', 
  `count_jie_other` decimal(38,8) COMMENT '第三人已结案总数', 
  `count_jie_total` decimal(38,8) COMMENT '已结案总数', 
  `count_jie_yuangao` decimal(38,8) COMMENT '原告已结案总数', 
  `count_other` decimal(38,8) COMMENT '第三人总数', 
  `count_total` decimal(38,8) COMMENT '案件总数', 
  `count_wei_beigao` decimal(38,8) COMMENT '被告未结案总数', 
  `count_wei_other` decimal(38,8) COMMENT '第三人未结案总数', 
  `count_wei_total` decimal(38,8) COMMENT '未结案总数', 
  `count_wei_yuangao` decimal(38,8) COMMENT '原告未结案总数', 
  `count_yuangao` decimal(38,8) COMMENT '原告总数', 
  `d_jarq` string COMMENT '结案时间', 
  `d_larq` timestamp COMMENT '立案时间', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `jafs_stat` string COMMENT '结案方式分布', 
  `larq_stat` string COMMENT '涉案时间分布', 
  `money_beigao` decimal(38,8) COMMENT '被告金额', 
  `money_jie_beigao` decimal(38,8) COMMENT '被告已结案金额', 
  `money_jie_other` decimal(38,8) COMMENT '第三人已结案金额', 
  `money_jie_total` decimal(38,8) COMMENT '已结案金额', 
  `money_jie_yuangao` decimal(38,8) COMMENT '原告已结金额', 
  `money_other` decimal(38,8) COMMENT '第三人金额', 
  `money_total` decimal(38,8) COMMENT '涉案总金额', 
  `money_wei_beigao` decimal(38,8) COMMENT '被告未结案金额', 
  `money_wei_other` decimal(38,8) COMMENT '第三人未结案金额', 
  `money_wei_percent` decimal(38,8) COMMENT '未结案金额百分比', 
  `money_wei_total` decimal(38,8) COMMENT '未结案金额', 
  `money_wei_yuangao` decimal(38,8) COMMENT '原告未结案金额', 
  `money_yuangao` decimal(38,8) COMMENT '原告金额', 
  `n_ajbs` string COMMENT '案件标识', 
  `n_ajjzjd` string COMMENT '案件进展阶段', 
  `n_ajlx` string COMMENT '案件类型', 
  `n_bqqpcje` decimal(38,8) COMMENT '被请求赔偿金额', 
  `n_bqqpcje_level` decimal(38,8) COMMENT '被请求赔偿金额等级', 
  `n_ccxzxje` decimal(38,8) COMMENT '财产刑执行金额', 
  `n_ccxzxje_gj` decimal(38,8) COMMENT '财产刑执行金额估计', 
  `n_ccxzxje_gj_level` decimal(38,8) COMMENT '财产刑执行金额估计等级', 
  `n_ccxzxje_level` decimal(38,8) COMMENT '财产刑执行金额等级', 
  `n_dzzm` string COMMENT '定罪罪名', 
  `n_dzzm_tree` string COMMENT '定罪罪名详细', 
  `n_fzje` decimal(38,8) COMMENT '犯罪金额', 
  `n_fzje_level` decimal(38,8) COMMENT '犯罪金额等级', 
  `n_jaay` string COMMENT '结案案由', 
  `n_jaay_tag` string COMMENT '结案案由标签', 
  `n_jaay_tree` string COMMENT '结案案由详细', 
  `n_jabdje` decimal(38,8) COMMENT '结案标的金额', 
  `n_jabdje_gj` decimal(38,8) COMMENT '结案标的金额估计', 
  `n_jabdje_gj_level` decimal(38,8) COMMENT '结案标的金额估计等级', 
  `n_jabdje_level` decimal(38,8) COMMENT '结案标的金额等级', 
  `n_jafs` string COMMENT '结案方式', 
  `n_jbfy` string COMMENT '经办法院', 
  `n_jbfy_cj` string COMMENT '法院所属层级', 
  `n_laay` string COMMENT '立案案由', 
  `n_laay_tag` string COMMENT '立案案由标签', 
  `n_laay_tree` string COMMENT '立案案由详细', 
  `n_pcjg` string COMMENT '判处结果', 
  `n_pcpcje` decimal(38,8) COMMENT '判处赔偿金额', 
  `n_pcpcje_gj` decimal(38,8) COMMENT '判处赔偿金额估计', 
  `n_pcpcje_gj_level` decimal(38,8) COMMENT '判处赔偿金额估计等级', 
  `n_pcpcje_level` decimal(38,8) COMMENT '判处赔偿金额等级', 
  `n_pj_victory` string COMMENT '胜诉估计', 
  `n_qsbdje` decimal(38,8) COMMENT '起诉标的金额', 
  `n_qsbdje_gj` decimal(38,8) COMMENT '起诉标的金额估计', 
  `n_qsbdje_gj_level` decimal(38,8) COMMENT '起诉标的金额估计等级', 
  `n_qsbdje_level` decimal(38,8) COMMENT '起诉标的金额等级', 
  `n_sjdwje` decimal(38,8) COMMENT '实际到位金额', 
  `n_slcx` string COMMENT '审理程序', 
  `n_sqbqse` string COMMENT '申请保全数额', 
  `n_sqbqse_level` decimal(38,8) COMMENT '申请保全数额等级', 
  `n_sqzxbdje` decimal(38,8) COMMENT '申请执行标的金额', 
  `n_ssdw` string COMMENT '诉讼地位', 
  `n_ssdw_ys` string COMMENT '一审诉讼地位', 
  `n_wzxje` decimal(38,8) COMMENT '未执行金额', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中国法研个人涉诉信息民事案件信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zgfy_litigation_info_people_civil_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717051773', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717051773')
;
DROP TABLE IF EXISTS adm_sys.zgfy_litigation_info_people_count_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zgfy_litigation_info_people_count_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `area_stat` string COMMENT '涉案地点分布', 
  `ay_stat` string COMMENT '涉案案由分布', 
  `c_ah` string COMMENT '案号', 
  `c_ah_hx` string COMMENT '后续案号', 
  `c_ah_ys` string COMMENT '原审案号', 
  `c_gkws_dsr` string COMMENT '当事人', 
  `c_gkws_glah` string COMMENT '相关案件号', 
  `c_gkws_id` string COMMENT '公开文书', 
  `c_gkws_pjjg` string COMMENT '判决结果', 
  `c_slfsxx` string COMMENT '审理方式信息', 
  `c_sqbqbdw` string COMMENT '申请保全标的物', 
  `c_ssdy` string COMMENT '所属地域', 
  `count_beigao` decimal(38,8) COMMENT '被告总数', 
  `count_jie_beigao` decimal(38,8) COMMENT '被告已结案总数', 
  `count_jie_other` decimal(38,8) COMMENT '第三人已结案总数', 
  `count_jie_total` decimal(38,8) COMMENT '已结案总数', 
  `count_jie_yuangao` decimal(38,8) COMMENT '原告已结案总数', 
  `count_other` decimal(38,8) COMMENT '第三人总数', 
  `count_total` decimal(38,8) COMMENT '案件总数', 
  `count_wei_beigao` decimal(38,8) COMMENT '被告未结案总数', 
  `count_wei_other` decimal(38,8) COMMENT '第三人未结案总数', 
  `count_wei_total` decimal(38,8) COMMENT '未结案总数', 
  `count_wei_yuangao` decimal(38,8) COMMENT '原告未结案总数', 
  `count_yuangao` decimal(38,8) COMMENT '原告总数', 
  `d_jarq` string COMMENT '结案时间', 
  `d_larq` timestamp COMMENT '立案时间', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `jafs_stat` string COMMENT '结案方式分布', 
  `larq_stat` string COMMENT '涉案时间分布', 
  `money_beigao` decimal(38,8) COMMENT '被告金额', 
  `money_jie_beigao` decimal(38,8) COMMENT '被告已结案金额', 
  `money_jie_other` decimal(38,8) COMMENT '第三人已结案金额', 
  `money_jie_total` decimal(38,8) COMMENT '已结案金额', 
  `money_jie_yuangao` decimal(38,8) COMMENT '原告已结金额', 
  `money_other` decimal(38,8) COMMENT '第三人金额', 
  `money_total` decimal(38,8) COMMENT '涉案总金额', 
  `money_wei_beigao` decimal(38,8) COMMENT '被告未结案金额', 
  `money_wei_other` decimal(38,8) COMMENT '第三人未结案金额', 
  `money_wei_percent` decimal(38,8) COMMENT '未结案金额百分比', 
  `money_wei_total` decimal(38,8) COMMENT '未结案金额', 
  `money_wei_yuangao` decimal(38,8) COMMENT '原告未结案金额', 
  `money_yuangao` decimal(38,8) COMMENT '原告金额', 
  `n_ajbs` string COMMENT '案件标识', 
  `n_ajjzjd` string COMMENT '案件进展阶段', 
  `n_ajlx` string COMMENT '案件类型', 
  `n_bqqpcje` decimal(38,8) COMMENT '被请求赔偿金额', 
  `n_bqqpcje_level` decimal(38,8) COMMENT '被请求赔偿金额等级', 
  `n_ccxzxje` decimal(38,8) COMMENT '财产刑执行金额', 
  `n_ccxzxje_gj` decimal(38,8) COMMENT '财产刑执行金额估计', 
  `n_ccxzxje_gj_level` decimal(38,8) COMMENT '财产刑执行金额估计等级', 
  `n_ccxzxje_level` decimal(38,8) COMMENT '财产刑执行金额等级', 
  `n_dzzm` string COMMENT '定罪罪名', 
  `n_dzzm_tree` string COMMENT '定罪罪名详细', 
  `n_fzje` decimal(38,8) COMMENT '犯罪金额', 
  `n_fzje_level` decimal(38,8) COMMENT '犯罪金额等级', 
  `n_jaay` string COMMENT '结案案由', 
  `n_jaay_tag` string COMMENT '结案案由标签', 
  `n_jaay_tree` string COMMENT '结案案由详细', 
  `n_jabdje` decimal(38,8) COMMENT '结案标的金额', 
  `n_jabdje_gj` decimal(38,8) COMMENT '结案标的金额估计', 
  `n_jabdje_gj_level` decimal(38,8) COMMENT '结案标的金额估计等级', 
  `n_jabdje_level` decimal(38,8) COMMENT '结案标的金额等级', 
  `n_jafs` string COMMENT '结案方式', 
  `n_jbfy` string COMMENT '经办法院', 
  `n_jbfy_cj` string COMMENT '法院所属层级', 
  `n_laay` string COMMENT '立案案由', 
  `n_laay_tag` string COMMENT '立案案由标签', 
  `n_laay_tree` string COMMENT '立案案由详细', 
  `n_pcjg` string COMMENT '判处结果', 
  `n_pcpcje` decimal(38,8) COMMENT '判处赔偿金额', 
  `n_pcpcje_gj` decimal(38,8) COMMENT '判处赔偿金额估计', 
  `n_pcpcje_gj_level` decimal(38,8) COMMENT '判处赔偿金额估计等级', 
  `n_pcpcje_level` decimal(38,8) COMMENT '判处赔偿金额等级', 
  `n_pj_victory` string COMMENT '胜诉估计', 
  `n_qsbdje` decimal(38,8) COMMENT '起诉标的金额', 
  `n_qsbdje_gj` decimal(38,8) COMMENT '起诉标的金额估计', 
  `n_qsbdje_gj_level` decimal(38,8) COMMENT '起诉标的金额估计等级', 
  `n_qsbdje_level` decimal(38,8) COMMENT '起诉标的金额等级', 
  `n_sjdwje` decimal(38,8) COMMENT '实际到位金额', 
  `n_slcx` string COMMENT '审理程序', 
  `n_sqbqse` string COMMENT '申请保全数额', 
  `n_sqbqse_level` decimal(38,8) COMMENT '申请保全数额等级', 
  `n_sqzxbdje` decimal(38,8) COMMENT '申请执行标的金额', 
  `n_ssdw` string COMMENT '诉讼地位', 
  `n_ssdw_ys` string COMMENT '一审诉讼地位', 
  `n_wzxje` decimal(38,8) COMMENT '未执行金额', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中国法研个人涉诉信息汇总信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zgfy_litigation_info_people_count_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717051773', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717051773')
;
DROP TABLE IF EXISTS adm_sys.zgfy_litigation_info_people_criminal_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zgfy_litigation_info_people_criminal_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `area_stat` string COMMENT '涉案地点分布', 
  `ay_stat` string COMMENT '涉案案由分布', 
  `c_ah` string COMMENT '案号', 
  `c_ah_hx` string COMMENT '后续案号', 
  `c_ah_ys` string COMMENT '原审案号', 
  `c_gkws_dsr` string COMMENT '当事人', 
  `c_gkws_glah` string COMMENT '相关案件号', 
  `c_gkws_id` string COMMENT '公开文书', 
  `c_gkws_pjjg` string COMMENT '判决结果', 
  `c_slfsxx` string COMMENT '审理方式信息', 
  `c_sqbqbdw` string COMMENT '申请保全标的物', 
  `c_ssdy` string COMMENT '所属地域', 
  `count_beigao` decimal(38,8) COMMENT '被告总数', 
  `count_jie_beigao` decimal(38,8) COMMENT '被告已结案总数', 
  `count_jie_other` decimal(38,8) COMMENT '第三人已结案总数', 
  `count_jie_total` decimal(38,8) COMMENT '已结案总数', 
  `count_jie_yuangao` decimal(38,8) COMMENT '原告已结案总数', 
  `count_other` decimal(38,8) COMMENT '第三人总数', 
  `count_total` decimal(38,8) COMMENT '案件总数', 
  `count_wei_beigao` decimal(38,8) COMMENT '被告未结案总数', 
  `count_wei_other` decimal(38,8) COMMENT '第三人未结案总数', 
  `count_wei_total` decimal(38,8) COMMENT '未结案总数', 
  `count_wei_yuangao` decimal(38,8) COMMENT '原告未结案总数', 
  `count_yuangao` decimal(38,8) COMMENT '原告总数', 
  `d_jarq` string COMMENT '结案时间', 
  `d_larq` timestamp COMMENT '立案时间', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `jafs_stat` string COMMENT '结案方式分布', 
  `larq_stat` string COMMENT '涉案时间分布', 
  `money_beigao` decimal(38,8) COMMENT '被告金额', 
  `money_jie_beigao` decimal(38,8) COMMENT '被告已结案金额', 
  `money_jie_other` decimal(38,8) COMMENT '第三人已结案金额', 
  `money_jie_total` decimal(38,8) COMMENT '已结案金额', 
  `money_jie_yuangao` decimal(38,8) COMMENT '原告已结金额', 
  `money_other` decimal(38,8) COMMENT '第三人金额', 
  `money_total` decimal(38,8) COMMENT '涉案总金额', 
  `money_wei_beigao` decimal(38,8) COMMENT '被告未结案金额', 
  `money_wei_other` decimal(38,8) COMMENT '第三人未结案金额', 
  `money_wei_percent` decimal(38,8) COMMENT '未结案金额百分比', 
  `money_wei_total` decimal(38,8) COMMENT '未结案金额', 
  `money_wei_yuangao` decimal(38,8) COMMENT '原告未结案金额', 
  `money_yuangao` decimal(38,8) COMMENT '原告金额', 
  `n_ajbs` string COMMENT '案件标识', 
  `n_ajjzjd` string COMMENT '案件进展阶段', 
  `n_ajlx` string COMMENT '案件类型', 
  `n_bqqpcje` decimal(38,8) COMMENT '被请求赔偿金额', 
  `n_bqqpcje_level` decimal(38,8) COMMENT '被请求赔偿金额等级', 
  `n_ccxzxje` decimal(38,8) COMMENT '财产刑执行金额', 
  `n_ccxzxje_gj` decimal(38,8) COMMENT '财产刑执行金额估计', 
  `n_ccxzxje_gj_level` decimal(38,8) COMMENT '财产刑执行金额估计等级', 
  `n_ccxzxje_level` decimal(38,8) COMMENT '财产刑执行金额等级', 
  `n_dzzm` string COMMENT '定罪罪名', 
  `n_dzzm_tree` string COMMENT '定罪罪名详细', 
  `n_fzje` decimal(38,8) COMMENT '犯罪金额', 
  `n_fzje_level` decimal(38,8) COMMENT '犯罪金额等级', 
  `n_jaay` string COMMENT '结案案由', 
  `n_jaay_tag` string COMMENT '结案案由标签', 
  `n_jaay_tree` string COMMENT '结案案由详细', 
  `n_jabdje` decimal(38,8) COMMENT '结案标的金额', 
  `n_jabdje_gj` decimal(38,8) COMMENT '结案标的金额估计', 
  `n_jabdje_gj_level` decimal(38,8) COMMENT '结案标的金额估计等级', 
  `n_jabdje_level` decimal(38,8) COMMENT '结案标的金额等级', 
  `n_jafs` string COMMENT '结案方式', 
  `n_jbfy` string COMMENT '经办法院', 
  `n_jbfy_cj` string COMMENT '法院所属层级', 
  `n_laay` string COMMENT '立案案由', 
  `n_laay_tag` string COMMENT '立案案由标签', 
  `n_laay_tree` string COMMENT '立案案由详细', 
  `n_pcjg` string COMMENT '判处结果', 
  `n_pcpcje` decimal(38,8) COMMENT '判处赔偿金额', 
  `n_pcpcje_gj` decimal(38,8) COMMENT '判处赔偿金额估计', 
  `n_pcpcje_gj_level` decimal(38,8) COMMENT '判处赔偿金额估计等级', 
  `n_pcpcje_level` decimal(38,8) COMMENT '判处赔偿金额等级', 
  `n_pj_victory` string COMMENT '胜诉估计', 
  `n_qsbdje` decimal(38,8) COMMENT '起诉标的金额', 
  `n_qsbdje_gj` decimal(38,8) COMMENT '起诉标的金额估计', 
  `n_qsbdje_gj_level` decimal(38,8) COMMENT '起诉标的金额估计等级', 
  `n_qsbdje_level` decimal(38,8) COMMENT '起诉标的金额等级', 
  `n_sjdwje` decimal(38,8) COMMENT '实际到位金额', 
  `n_slcx` string COMMENT '审理程序', 
  `n_sqbqse` string COMMENT '申请保全数额', 
  `n_sqbqse_level` decimal(38,8) COMMENT '申请保全数额等级', 
  `n_sqzxbdje` decimal(38,8) COMMENT '申请执行标的金额', 
  `n_ssdw` string COMMENT '诉讼地位', 
  `n_ssdw_ys` string COMMENT '一审诉讼地位', 
  `n_wzxje` decimal(38,8) COMMENT '未执行金额', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中国法研个人涉诉信息刑事案件信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zgfy_litigation_info_people_criminal_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717051773', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717051773')
;
DROP TABLE IF EXISTS adm_sys.zgfy_litigation_info_people_implement_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zgfy_litigation_info_people_implement_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `area_stat` string COMMENT '涉案地点分布', 
  `ay_stat` string COMMENT '涉案案由分布', 
  `c_ah` string COMMENT '案号', 
  `c_ah_hx` string COMMENT '后续案号', 
  `c_ah_ys` string COMMENT '原审案号', 
  `c_gkws_dsr` string COMMENT '当事人', 
  `c_gkws_glah` string COMMENT '相关案件号', 
  `c_gkws_id` string COMMENT '公开文书', 
  `c_gkws_pjjg` string COMMENT '判决结果', 
  `c_slfsxx` string COMMENT '审理方式信息', 
  `c_sqbqbdw` string COMMENT '申请保全标的物', 
  `c_ssdy` string COMMENT '所属地域', 
  `count_beigao` decimal(38,8) COMMENT '被告总数', 
  `count_jie_beigao` decimal(38,8) COMMENT '被告已结案总数', 
  `count_jie_other` decimal(38,8) COMMENT '第三人已结案总数', 
  `count_jie_total` decimal(38,8) COMMENT '已结案总数', 
  `count_jie_yuangao` decimal(38,8) COMMENT '原告已结案总数', 
  `count_other` decimal(38,8) COMMENT '第三人总数', 
  `count_total` decimal(38,8) COMMENT '案件总数', 
  `count_wei_beigao` decimal(38,8) COMMENT '被告未结案总数', 
  `count_wei_other` decimal(38,8) COMMENT '第三人未结案总数', 
  `count_wei_total` decimal(38,8) COMMENT '未结案总数', 
  `count_wei_yuangao` decimal(38,8) COMMENT '原告未结案总数', 
  `count_yuangao` decimal(38,8) COMMENT '原告总数', 
  `d_jarq` string COMMENT '结案时间', 
  `d_larq` timestamp COMMENT '立案时间', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `jafs_stat` string COMMENT '结案方式分布', 
  `larq_stat` string COMMENT '涉案时间分布', 
  `money_beigao` decimal(38,8) COMMENT '被告金额', 
  `money_jie_beigao` decimal(38,8) COMMENT '被告已结案金额', 
  `money_jie_other` decimal(38,8) COMMENT '第三人已结案金额', 
  `money_jie_total` decimal(38,8) COMMENT '已结案金额', 
  `money_jie_yuangao` decimal(38,8) COMMENT '原告已结金额', 
  `money_other` decimal(38,8) COMMENT '第三人金额', 
  `money_total` decimal(38,8) COMMENT '涉案总金额', 
  `money_wei_beigao` decimal(38,8) COMMENT '被告未结案金额', 
  `money_wei_other` decimal(38,8) COMMENT '第三人未结案金额', 
  `money_wei_percent` decimal(38,8) COMMENT '未结案金额百分比', 
  `money_wei_total` decimal(38,8) COMMENT '未结案金额', 
  `money_wei_yuangao` decimal(38,8) COMMENT '原告未结案金额', 
  `money_yuangao` decimal(38,8) COMMENT '原告金额', 
  `n_ajbs` string COMMENT '案件标识', 
  `n_ajjzjd` string COMMENT '案件进展阶段', 
  `n_ajlx` string COMMENT '案件类型', 
  `n_bqqpcje` decimal(38,8) COMMENT '被请求赔偿金额', 
  `n_bqqpcje_level` decimal(38,8) COMMENT '被请求赔偿金额等级', 
  `n_ccxzxje` decimal(38,8) COMMENT '财产刑执行金额', 
  `n_ccxzxje_gj` decimal(38,8) COMMENT '财产刑执行金额估计', 
  `n_ccxzxje_gj_level` decimal(38,8) COMMENT '财产刑执行金额估计等级', 
  `n_ccxzxje_level` decimal(38,8) COMMENT '财产刑执行金额等级', 
  `n_dzzm` string COMMENT '定罪罪名', 
  `n_dzzm_tree` string COMMENT '定罪罪名详细', 
  `n_fzje` decimal(38,8) COMMENT '犯罪金额', 
  `n_fzje_level` decimal(38,8) COMMENT '犯罪金额等级', 
  `n_jaay` string COMMENT '结案案由', 
  `n_jaay_tag` string COMMENT '结案案由标签', 
  `n_jaay_tree` string COMMENT '结案案由详细', 
  `n_jabdje` decimal(38,8) COMMENT '结案标的金额', 
  `n_jabdje_gj` decimal(38,8) COMMENT '结案标的金额估计', 
  `n_jabdje_gj_level` decimal(38,8) COMMENT '结案标的金额估计等级', 
  `n_jabdje_level` decimal(38,8) COMMENT '结案标的金额等级', 
  `n_jafs` string COMMENT '结案方式', 
  `n_jbfy` string COMMENT '经办法院', 
  `n_jbfy_cj` string COMMENT '法院所属层级', 
  `n_laay` string COMMENT '立案案由', 
  `n_laay_tag` string COMMENT '立案案由标签', 
  `n_laay_tree` string COMMENT '立案案由详细', 
  `n_pcjg` string COMMENT '判处结果', 
  `n_pcpcje` decimal(38,8) COMMENT '判处赔偿金额', 
  `n_pcpcje_gj` decimal(38,8) COMMENT '判处赔偿金额估计', 
  `n_pcpcje_gj_level` decimal(38,8) COMMENT '判处赔偿金额估计等级', 
  `n_pcpcje_level` decimal(38,8) COMMENT '判处赔偿金额等级', 
  `n_pj_victory` string COMMENT '胜诉估计', 
  `n_qsbdje` decimal(38,8) COMMENT '起诉标的金额', 
  `n_qsbdje_gj` decimal(38,8) COMMENT '起诉标的金额估计', 
  `n_qsbdje_gj_level` decimal(38,8) COMMENT '起诉标的金额估计等级', 
  `n_qsbdje_level` decimal(38,8) COMMENT '起诉标的金额等级', 
  `n_sjdwje` decimal(38,8) COMMENT '实际到位金额', 
  `n_slcx` string COMMENT '审理程序', 
  `n_sqbqse` string COMMENT '申请保全数额', 
  `n_sqbqse_level` decimal(38,8) COMMENT '申请保全数额等级', 
  `n_sqzxbdje` decimal(38,8) COMMENT '申请执行标的金额', 
  `n_ssdw` string COMMENT '诉讼地位', 
  `n_ssdw_ys` string COMMENT '一审诉讼地位', 
  `n_wzxje` decimal(38,8) COMMENT '未执行金额', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中国法研个人涉诉信息执行案件信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zgfy_litigation_info_people_implement_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717051774', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717051774')
;
DROP TABLE IF EXISTS adm_sys.zgfy_litigation_info_people_preservation_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zgfy_litigation_info_people_preservation_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `area_stat` string COMMENT '涉案地点分布', 
  `ay_stat` string COMMENT '涉案案由分布', 
  `c_ah` string COMMENT '案号', 
  `c_ah_hx` string COMMENT '后续案号', 
  `c_ah_ys` string COMMENT '原审案号', 
  `c_gkws_dsr` string COMMENT '当事人', 
  `c_gkws_glah` string COMMENT '相关案件号', 
  `c_gkws_id` string COMMENT '公开文书', 
  `c_gkws_pjjg` string COMMENT '判决结果', 
  `c_slfsxx` string COMMENT '审理方式信息', 
  `c_sqbqbdw` string COMMENT '申请保全标的物', 
  `c_ssdy` string COMMENT '所属地域', 
  `count_beigao` decimal(38,8) COMMENT '被告总数', 
  `count_jie_beigao` decimal(38,8) COMMENT '被告已结案总数', 
  `count_jie_other` decimal(38,8) COMMENT '第三人已结案总数', 
  `count_jie_total` decimal(38,8) COMMENT '已结案总数', 
  `count_jie_yuangao` decimal(38,8) COMMENT '原告已结案总数', 
  `count_other` decimal(38,8) COMMENT '第三人总数', 
  `count_total` decimal(38,8) COMMENT '案件总数', 
  `count_wei_beigao` decimal(38,8) COMMENT '被告未结案总数', 
  `count_wei_other` decimal(38,8) COMMENT '第三人未结案总数', 
  `count_wei_total` decimal(38,8) COMMENT '未结案总数', 
  `count_wei_yuangao` decimal(38,8) COMMENT '原告未结案总数', 
  `count_yuangao` decimal(38,8) COMMENT '原告总数', 
  `d_jarq` string COMMENT '结案时间', 
  `d_larq` timestamp COMMENT '立案时间', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `jafs_stat` string COMMENT '结案方式分布', 
  `larq_stat` string COMMENT '涉案时间分布', 
  `money_beigao` decimal(38,8) COMMENT '被告金额', 
  `money_jie_beigao` decimal(38,8) COMMENT '被告已结案金额', 
  `money_jie_other` decimal(38,8) COMMENT '第三人已结案金额', 
  `money_jie_total` decimal(38,8) COMMENT '已结案金额', 
  `money_jie_yuangao` decimal(38,8) COMMENT '原告已结金额', 
  `money_other` decimal(38,8) COMMENT '第三人金额', 
  `money_total` decimal(38,8) COMMENT '涉案总金额', 
  `money_wei_beigao` decimal(38,8) COMMENT '被告未结案金额', 
  `money_wei_other` decimal(38,8) COMMENT '第三人未结案金额', 
  `money_wei_percent` decimal(38,8) COMMENT '未结案金额百分比', 
  `money_wei_total` decimal(38,8) COMMENT '未结案金额', 
  `money_wei_yuangao` decimal(38,8) COMMENT '原告未结案金额', 
  `money_yuangao` decimal(38,8) COMMENT '原告金额', 
  `n_ajbs` string COMMENT '案件标识', 
  `n_ajjzjd` string COMMENT '案件进展阶段', 
  `n_ajlx` string COMMENT '案件类型', 
  `n_bqqpcje` decimal(38,8) COMMENT '被请求赔偿金额', 
  `n_bqqpcje_level` decimal(38,8) COMMENT '被请求赔偿金额等级', 
  `n_ccxzxje` decimal(38,8) COMMENT '财产刑执行金额', 
  `n_ccxzxje_gj` decimal(38,8) COMMENT '财产刑执行金额估计', 
  `n_ccxzxje_gj_level` decimal(38,8) COMMENT '财产刑执行金额估计等级', 
  `n_ccxzxje_level` decimal(38,8) COMMENT '财产刑执行金额等级', 
  `n_dzzm` string COMMENT '定罪罪名', 
  `n_dzzm_tree` string COMMENT '定罪罪名详细', 
  `n_fzje` decimal(38,8) COMMENT '犯罪金额', 
  `n_fzje_level` decimal(38,8) COMMENT '犯罪金额等级', 
  `n_jaay` string COMMENT '结案案由', 
  `n_jaay_tag` string COMMENT '结案案由标签', 
  `n_jaay_tree` string COMMENT '结案案由详细', 
  `n_jabdje` decimal(38,8) COMMENT '结案标的金额', 
  `n_jabdje_gj` decimal(38,8) COMMENT '结案标的金额估计', 
  `n_jabdje_gj_level` decimal(38,8) COMMENT '结案标的金额估计等级', 
  `n_jabdje_level` decimal(38,8) COMMENT '结案标的金额等级', 
  `n_jafs` string COMMENT '结案方式', 
  `n_jbfy` string COMMENT '经办法院', 
  `n_jbfy_cj` string COMMENT '法院所属层级', 
  `n_laay` string COMMENT '立案案由', 
  `n_laay_tag` string COMMENT '立案案由标签', 
  `n_laay_tree` string COMMENT '立案案由详细', 
  `n_pcjg` string COMMENT '判处结果', 
  `n_pcpcje` decimal(38,8) COMMENT '判处赔偿金额', 
  `n_pcpcje_gj` decimal(38,8) COMMENT '判处赔偿金额估计', 
  `n_pcpcje_gj_level` decimal(38,8) COMMENT '判处赔偿金额估计等级', 
  `n_pcpcje_level` decimal(38,8) COMMENT '判处赔偿金额等级', 
  `n_pj_victory` string COMMENT '胜诉估计', 
  `n_qsbdje` decimal(38,8) COMMENT '起诉标的金额', 
  `n_qsbdje_gj` decimal(38,8) COMMENT '起诉标的金额估计', 
  `n_qsbdje_gj_level` decimal(38,8) COMMENT '起诉标的金额估计等级', 
  `n_qsbdje_level` decimal(38,8) COMMENT '起诉标的金额等级', 
  `n_sjdwje` decimal(38,8) COMMENT '实际到位金额', 
  `n_slcx` string COMMENT '审理程序', 
  `n_sqbqse` string COMMENT '申请保全数额', 
  `n_sqbqse_level` decimal(38,8) COMMENT '申请保全数额等级', 
  `n_sqzxbdje` decimal(38,8) COMMENT '申请执行标的金额', 
  `n_ssdw` string COMMENT '诉讼地位', 
  `n_ssdw_ys` string COMMENT '一审诉讼地位', 
  `n_wzxje` decimal(38,8) COMMENT '未执行金额', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中国法研个人涉诉信息非诉保全审查信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zgfy_litigation_info_people_preservation_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717051774', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717051774')
;
DROP TABLE IF EXISTS adm_sys.zq_mobile_empty_auth_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zq_mobile_empty_auth_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `code` string COMMENT '返回状态码', 
  `create_date` timestamp COMMENT '创建时间', 
  `data` string COMMENT '数据内容', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `err_code` string COMMENT '返回状态码', 
  `err_msg` string COMMENT '返回状态码信息', 
  `fm_report_id` string COMMENT '行内报告id', 
  `msg` string COMMENT '返回状态详情', 
  `query_id` string COMMENT '订单号', 
  `status_flag` int COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中青信用空号检测'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zq_mobile_empty_auth_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717051774', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717051774')
;
DROP TABLE IF EXISTS adm_sys.zqpx_credit_info_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zqpx_credit_info_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `code` int COMMENT '外层应答码', 
  `data_code` int COMMENT '内层应答码', 
  `data_message` string COMMENT '内层应答信息', 
  `dwh_seq_no` string COMMENT '数据网关请求流水号', 
  `fld_cd` string COMMENT '项目英文名', 
  `fld_dsc` string COMMENT '项目中文描述', 
  `fld_val` string COMMENT '项目值', 
  `fm_report_id` string COMMENT '行内报告id', 
  `message` string COMMENT '外层应答信息', 
  `query_time` string COMMENT '查询时间 yyyy/MM/dd HH:mm:ss', 
  `report_no` string COMMENT '查询报告号', 
  `status_flag` int COMMENT '数据源查询标识位', 
  `status_msg` string COMMENT '数据源查询消息', 
  `trade_no` string COMMENT '交易号', 
  `view_url` string COMMENT '查询URL')
COMMENT '中企评协经营数据接口'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zqpx_credit_info_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717051775', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717051775')
;
DROP TABLE IF EXISTS adm_sys.zs_beneficial_owner_benficiary_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_beneficial_owner_benficiary_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `beneficiary_type` string COMMENT '受益所有人类型（1: 直接或间接控 股人 、2: 人事财务控制人、3: 法定 代表人/负责人 、4: 高级管理人 员、5: 其他类型）', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `invtype` string COMMENT '投资类型代码', 
  `invtype_desc` string COMMENT '投资类型名称', 
  `name` string COMMENT '受益所有人名称', 
  `party_type` string COMMENT '信托产品关系类型（1：受益关 系、2：委托关系、3：受托关系）', 
  `position` string COMMENT '受益所有人职务列表代码', 
  `position_desc` string COMMENT '受益所有人职务列表名称', 
  `product_no` string COMMENT '产品号', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `total_inv_scale` string COMMENT '总投资比例')
COMMENT '中数受益人查询受益人相关信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_beneficial_owner_benficiary_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1713866341')
;
DROP TABLE IF EXISTS adm_sys.zs_beneficial_owner_entinfo_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_beneficial_owner_entinfo_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `briefname` string COMMENT '基金/信托产品简称', 
  `code` string COMMENT '基金 / 信托产品代码', 
  `creditcode` string COMMENT '统一社会信用代码', 
  `dom` string COMMENT '企业注册地址', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `entitytype` int COMMENT '查询主体类型（1：企业、2：个体 工商户、3：组织机构、4：基金产 品、5：信托产品、6：合伙企业、 8：个人独资企业、9：分支机构）企 业', 
  `entname` string COMMENT '查询主体名称', 
  `entstatuscode` string COMMENT '企业状态（1: 在营、2: 吊销、4: 迁 出、5: 撤销、7:歇业、8: 停业、21: 吊销未注销、9: 其他）', 
  `esdate` string COMMENT '成立日期', 
  `fm_report_id` string COMMENT '行内报告id', 
  `frname` string COMMENT '法定代表人/负责人', 
  `islist` string COMMENT '是否上市（1: 上市、0: 非上市）', 
  `opscope` string COMMENT '经营业务范围', 
  `opto` string COMMENT '经营期限至', 
  `product_no` string COMMENT '产品号', 
  `regcap` string COMMENT '注册资本（万元）', 
  `regcapcur` string COMMENT '注册资本币种', 
  `regno` string COMMENT '注册号', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数受益人查询受益人扩展信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_beneficial_owner_entinfo_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717051775', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717051775')
;
DROP TABLE IF EXISTS adm_sys.zs_beneficial_owner_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_beneficial_owner_record`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `code` int COMMENT '状态码', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `msg` string COMMENT '状态码描述', 
  `product_no` string COMMENT '产品号', 
  `result` string COMMENT '核验结果数据结构', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数受益人查询信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_beneficial_owner_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717051775', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717051775')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_alter;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_alter`(
  `load_time` string COMMENT '导入时间', 
  `altaf` string COMMENT '变更后内容', 
  `altbe` string COMMENT '变更前内容', 
  `altdate` string COMMENT '变更日期', 
  `altitem` string COMMENT '变更事项', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `product_no` string COMMENT '产品号', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数企业详情查询'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_alter'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826196')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_basic;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_basic`(
  `load_time` string COMMENT '导入时间', 
  `abuitem` string COMMENT '许可经营项目', 
  `ancheyear` string COMMENT '最后年检年度', 
  `apply_id` string COMMENT '申请单ID', 
  `apprdate` string COMMENT '核准日期', 
  `baidu_coordinate` string COMMENT '百度坐标(经纬度)', 
  `candate` string COMMENT '注销日期', 
  `canreason` string COMMENT '注销原因', 
  `coordinate` string COMMENT '高德坐标(经纬度)', 
  `creditcode` string COMMENT '统一信用代码', 
  `districtcode` string COMMENT '所在区/县编码', 
  `dom` string COMMENT '住址', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `entid` string COMMENT '企业ENTID', 
  `entitytype` string COMMENT '实体类型', 
  `entname` string COMMENT '企业名称', 
  `entname_old` string COMMENT '曾用名', 
  `entstatus` string COMMENT '经营状态', 
  `entstatuscode` string COMMENT '经营状态编码', 
  `enttype` string COMMENT '企业类型', 
  `enttypecode` string COMMENT '企业(机构)类型编码', 
  `esdate` string COMMENT '成立日期', 
  `fm_report_id` string COMMENT '行内报告id', 
  `form` string COMMENT '组成形式', 
  `frname` string COMMENT '法定代表人/负责人/执行事务合伙人', 
  `industrycocode` string COMMENT '国民经济行业代码', 
  `industryconame` string COMMENT '国民经济代码名称', 
  `opfrom` string COMMENT '经营期限自', 
  `opto` string COMMENT '经营期限至', 
  `orgcodes` string COMMENT '组织机构代码', 
  `postalcode` string COMMENT '邮编', 
  `product_no` string COMMENT '产品号', 
  `regcap` string COMMENT '注册资本（企业:万元）', 
  `regcapcur` string COMMENT '注册资本币种', 
  `regcapcurcode` string COMMENT '注册资本币种代码', 
  `regcity` string COMMENT '所在城市编码', 
  `regno` string COMMENT '注册号', 
  `regorg` string COMMENT '登记机关', 
  `regorgcity` string COMMENT '所在城市', 
  `regorgcode` string COMMENT '注册地址行政编号', 
  `regorgdistrict` string COMMENT '所在区/县', 
  `regorgprovince` string COMMENT '所在省份', 
  `revdate` string COMMENT '吊销日期', 
  `revreason` string COMMENT '吊销原因', 
  `s_ext_nodenum` string COMMENT '所在省份编码', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `zsopscope` string COMMENT '经营业务范围')
COMMENT '中数企业基本信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_basic'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826200')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_basic_list;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_basic_list`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `apprdate` string COMMENT '核准日期', 
  `candate` string COMMENT '注销日期', 
  `creditcode` string COMMENT '统一信用代码', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `entid` string COMMENT '企业ENTID', 
  `entitytype` string COMMENT '实体类型', 
  `entname` string COMMENT '企业名称', 
  `entstatus` string COMMENT '经营状态', 
  `entstatuscode` string COMMENT '经营状态编码', 
  `enttype` string COMMENT '企业类型', 
  `esdate` string COMMENT '成立日期', 
  `fm_report_id` string COMMENT '行内报告id', 
  `frname` string COMMENT '法定代表人/负责人/执行事务合伙人', 
  `orgcodes` string COMMENT '组织机构代码', 
  `product_no` string COMMENT '产品号', 
  `regcap` string COMMENT '注册资本（企业:万元）', 
  `regno` string COMMENT '注册号', 
  `regorgprovince` string COMMENT '所在省份', 
  `revdate` string COMMENT '吊销日期', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数企业基本信息列表'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_basic_list'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826203')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_breaklaw;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_breaklaw`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `indate` string COMMENT '列入日期', 
  `inreason` string COMMENT '列入原因', 
  `inregorg` string COMMENT '列入作出决定机关', 
  `outdate` string COMMENT '移出日期', 
  `outreason` string COMMENT '移出原因', 
  `outregorg` string COMMENT '移出作出决定机关', 
  `product_no` string COMMENT '产品号', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数企业严重违法'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_breaklaw'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826207')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_case_baseinfo;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_case_baseinfo`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `illegacttype` string COMMENT '违法行为类型', 
  `penauth_cn` string COMMENT '决定机关名称', 
  `pencontent` string COMMENT '行政处罚内容', 
  `pendecissdate` string COMMENT '处罚决定日期', 
  `pendecno` string COMMENT '决定书文号', 
  `product_no` string COMMENT '产品号', 
  `publicdate` string COMMENT '公示日期', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数企业行政处罚基本信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_case_baseinfo'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826210')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_entinv;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_entinv`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `binvvamount` string COMMENT '企业总数量', 
  `candate` string COMMENT '注销日期', 
  `conform` string COMMENT '投资方式', 
  `congrocur` string COMMENT '投资单位', 
  `creditcode` string COMMENT '统一社会信用代码', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `entjgname` string COMMENT '企业机构名称', 
  `entstatus` string COMMENT '企业状态', 
  `enttype` string COMMENT '企业（机构）类型', 
  `esdate` string COMMENT '开业日期', 
  `fm_report_id` string COMMENT '行内报告id', 
  `fundedratio` string COMMENT '投资比例', 
  `islisted` string COMMENT '是否上市', 
  `name` string COMMENT '法定代表人姓名', 
  `product_no` string COMMENT '产品号', 
  `regcap` string COMMENT '注册资本（企业:万元）', 
  `regcapcur` string COMMENT '注册资本币种', 
  `regno` string COMMENT '注册号', 
  `regorg` string COMMENT '登记机关', 
  `regorgcode` string COMMENT '注册地址行政区编号', 
  `revdate` string COMMENT '吊销日期', 
  `sourcetype` string COMMENT '数据来源', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `subconam` string COMMENT '投资数额（万）')
COMMENT '中数企业对外投资信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_entinv'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826213')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_exception_list;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_exception_list`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `entname` string COMMENT '企业名称', 
  `fm_report_id` string COMMENT '行内报告id', 
  `indate` string COMMENT '列入日期', 
  `inreason` string COMMENT '列入原因', 
  `outdate` string COMMENT '移出日期', 
  `outreason` string COMMENT '退出异常名录原因', 
  `product_no` string COMMENT '产品号', 
  `regno` string COMMENT '注册号', 
  `shxydm` string COMMENT '统一社会信用代码', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `yc_regorg` string COMMENT '移出机关名称', 
  `yr_regorg` string COMMENT '列入机关名称')
COMMENT '中数企业异常名录'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_exception_list'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826217')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_filiation;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_filiation`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `brn_credit_code` string COMMENT '分支机构统一社会信用代码', 
  `brn_reg_org` string COMMENT '分支机构登记机关', 
  `brname` string COMMENT '分支机构名称', 
  `brregno` string COMMENT '分支机构企业注册号', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `product_no` string COMMENT '产品号', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数企业分支机构'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_filiation'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826222')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_frinv;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_frinv`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `candate` string COMMENT '注销日期', 
  `conform` string COMMENT '投资方式', 
  `creditcode` string COMMENT '统一社会信用代码', 
  `currency` string COMMENT '投资单位', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `entname` string COMMENT '企业(机构)名称', 
  `entstatus` string COMMENT '企业状态', 
  `enttype` string COMMENT '企业（机构）类型', 
  `esdate` string COMMENT '开业日期', 
  `fm_report_id` string COMMENT '行内报告id', 
  `fundedratio` string COMMENT '投资比例', 
  `islisted` string COMMENT '是否上市', 
  `name` string COMMENT '法定代表人姓名', 
  `pinvamount` string COMMENT '企业总数量', 
  `product_no` string COMMENT '产品号', 
  `regcap` string COMMENT '注册资本（企业:万元）', 
  `regcapcur` string COMMENT '注册资本币种', 
  `regno` string COMMENT '注册号', 
  `regorg` string COMMENT '登记机关', 
  `regorgcode` string COMMENT '注册地址行政区编号', 
  `revdate` string COMMENT '吊销日期', 
  `sourcetype` string COMMENT '数据来源', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `subconam` string COMMENT '投资数额（万）')
COMMENT '中数企业法定代表人对外投资信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_frinv'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826226')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_frposition;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_frposition`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `candate` string COMMENT '注销日期', 
  `creditcode` string COMMENT '统一社会信用代码', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `entname` string COMMENT '企业机构名称', 
  `entstatus` string COMMENT '企业状态', 
  `enttype` string COMMENT '企业（机构）类型', 
  `esdate` string COMMENT '成立日期', 
  `fm_report_id` string COMMENT '行内报告id', 
  `lerepsign` string COMMENT '是否法定代表人', 
  `name` string COMMENT '法定代表人姓名', 
  `position` string COMMENT '职务', 
  `ppvamount` string COMMENT '企业总数量', 
  `product_no` string COMMENT '产品号', 
  `regcap` string COMMENT '注册资本（企业:万元）', 
  `regcapcur` string COMMENT '注册资本币种', 
  `regno` string COMMENT '注册号', 
  `regorg` string COMMENT '登记机关', 
  `regorgcode` string COMMENT '注册地址行政区编号', 
  `revdate` string COMMENT '吊销日期', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数法定代表人其他公司任职'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_frposition'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826230')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_inspect;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_inspect`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `isp_date` string COMMENT '抽查日期', 
  `isp_regorg` string COMMENT '检查核实机关名称', 
  `isp_result` string COMMENT '抽查结果', 
  `isp_type` string COMMENT '数据类型', 
  `product_no` string COMMENT '产品号', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数抽查检查'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_inspect'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826234')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_judicial_aid;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_judicial_aid`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `courtname` string COMMENT '执行法院', 
  `courtno` string COMMENT '协助公示通知书文号', 
  `cur` string COMMENT '币种', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `iname` string COMMENT '被执行人', 
  `modifyid` string COMMENT '股权变更ID', 
  `parent_id` string COMMENT '股权冻结ID', 
  `product_no` string COMMENT '产品号', 
  `shaream` string COMMENT '股权数额', 
  `status` string COMMENT '股权冻结状态', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数司法协助基本信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_judicial_aid'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826238')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_judicial_aid_alter;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_judicial_aid_alter`(
  `load_time` string COMMENT '导入时间', 
  `aedate` string COMMENT '协助执行日期', 
  `apply_id` string COMMENT '申请单ID', 
  `assignee` string COMMENT '受让人', 
  `assignee_itype` string COMMENT '受让人证件类型', 
  `assignee_licence` string COMMENT '受让人证照号码', 
  `assignee_ltype` string COMMENT '受让人证照类型', 
  `assignee_type` string COMMENT '受让人类型', 
  `courtname` string COMMENT '执行法院', 
  `cur` string COMMENT '币种', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `ex_notice_no` string COMMENT '协助执行通知书文号', 
  `execution` string COMMENT '执行事项', 
  `fm_report_id` string COMMENT '行内报告id', 
  `iname` string COMMENT '被执行人', 
  `iname_itype` string COMMENT '被执行人证件类型', 
  `iname_licence` string COMMENT '被执行人证照号码', 
  `iname_ltype` string COMMENT '被执行人证照类型', 
  `iname_type` string COMMENT '被执行人类型', 
  `judgment_no` string COMMENT '执行裁定书文号', 
  `modifyid` string COMMENT '股权变更ID', 
  `product_no` string COMMENT '产品号', 
  `shaream` string COMMENT '股权数额', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数司法协助变更信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_judicial_aid_alter'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826242')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_judicial_aid_detail;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_judicial_aid_detail`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `cfperiod` string COMMENT '续行冻结期限', 
  `cfrofrom` string COMMENT '续行冻结期限自', 
  `cfroto` string COMMENT '续行冻结期限至', 
  `courtname` string COMMENT '执行法院', 
  `cur` string COMMENT '币种', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `ex_notice_no` string COMMENT '协助执行通知书文号', 
  `execution` string COMMENT '执行事项', 
  `expiration_date` string COMMENT '失效日期', 
  `expiration_reason` string COMMENT '失效原因', 
  `fm_report_id` string COMMENT '行内报告id', 
  `fperiod` string COMMENT '冻结期限', 
  `freeze_date` string COMMENT '解冻日期', 
  `freeze_flag` string COMMENT '股权冻结状态', 
  `frofrom` string COMMENT '冻结期限自', 
  `froto` string COMMENT '冻结期限至', 
  `id_type` string COMMENT '证件类型', 
  `iname` string COMMENT '被执行人', 
  `iname_type` string COMMENT '被执行人类型', 
  `judgment_no` string COMMENT '执行裁定书文号', 
  `licence_no` string COMMENT '证照编号', 
  `licence_type` string COMMENT '证照类型', 
  `market_credit_code` string COMMENT '被冻结股权所在市场统一社会信用代码', 
  `market_name` string COMMENT '被冻结股权所在市场主体名称', 
  `parent_id` string COMMENT '股权冻结ID', 
  `product_no` string COMMENT '产品号', 
  `publicdate` string COMMENT '公示日期', 
  `regist_no` string COMMENT '被冻结股权所在市场主体注册号', 
  `shaream` string COMMENT '股权数额', 
  `shaream_unit` string COMMENT '股权数额单位', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数司法协助详情'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_judicial_aid_detail'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826247')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_liquidation;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_liquidation`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `ligprincipal` string COMMENT '清算负责人', 
  `liqmen` string COMMENT '清算组成员', 
  `product_no` string COMMENT '产品号', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数清算信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_liquidation'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826250')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_listed_comp_info;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_listed_comp_info`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `bizscope` string COMMENT '经营范围', 
  `compsname` string COMMENT '公司简称', 
  `compstatus` string COMMENT '机构存续状态', 
  `country` string COMMENT '所在国家', 
  `creditcode` string COMMENT '统一社会信用代码', 
  `cur` string COMMENT '币种代码', 
  `curname` string COMMENT '币种', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `engname` string COMMENT '英文名称', 
  `engsname` string COMMENT '英文简称', 
  `entname` string COMMENT '公司全称', 
  `existbegdate` string COMMENT '存续起始日', 
  `existenddate` string COMMENT '存续截止日', 
  `fm_report_id` string COMMENT '行内报告id', 
  `founddate` string COMMENT '成立日期', 
  `frname` string COMMENT '法定代表人', 
  `majorbiz` string COMMENT '主营业务', 
  `officeaddr` string COMMENT '办公地址', 
  `officezipcode` string COMMENT '办公地址邮编', 
  `orgcode` string COMMENT '机构组织代码', 
  `product_no` string COMMENT '产品号', 
  `regaddr` string COMMENT '注册地址', 
  `regcapital` string COMMENT '注册资本', 
  `region` string COMMENT '所在地区', 
  `regptcode` string COMMENT '注册地址邮编', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `workforce` string COMMENT '员工人数')
COMMENT '中数上市公司基本信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_listed_comp_info'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826254')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_listed_info;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_listed_info`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `compsname` string COMMENT '上市公司企业简称', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `exchange_market` string COMMENT '上市交易市场(原报文exchange关键字修正)', 
  `exchangecode` string COMMENT '上市交易市场代码', 
  `fm_report_id` string COMMENT '行内报告id', 
  `listdate` string COMMENT '股票上市日期', 
  `liststatus` string COMMENT '股票上市状态代码', 
  `product_no` string COMMENT '产品号', 
  `setype` string COMMENT '证券类别代码', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `symbol` string COMMENT '股票代码')
COMMENT '中数上市股票基本信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_listed_info'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1714961880')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_listed_manager;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_listed_manager`(
  `load_time` string COMMENT '导入时间', 
  `actdutyname` string COMMENT '职位', 
  `age` string COMMENT '年龄', 
  `apply_id` string COMMENT '申请单ID', 
  `begindate` string COMMENT '在职起始日期', 
  `cname` string COMMENT '姓名', 
  `dimreason` string COMMENT '离职原因', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `educationlevel` string COMMENT '最高学历', 
  `enddate` string COMMENT '离职日期/当前届次截止日', 
  `fm_report_id` string COMMENT '行内报告id', 
  `gender` string COMMENT '性别', 
  `holdafamt` string COMMENT '最新持股数量', 
  `holdbegindate` string COMMENT '变动起始日期', 
  `holdenddate` string COMMENT '变动截止日期', 
  `holdname` string COMMENT '持股人', 
  `nowstatus` string COMMENT '当前状态', 
  `product_no` string COMMENT '产品号', 
  `realtetype` string COMMENT '与高管关系', 
  `remark` string COMMENT '简历', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数上市公司高管信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_listed_manager'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826258')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_listed_shareholder;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_listed_shareholder`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `creditcode` string COMMENT '统一社会信用代码', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `entrydate` string COMMENT '更新日期', 
  `fm_report_id` string COMMENT '行内报告id', 
  `holderamt` string COMMENT '持股数量', 
  `holderrto` string COMMENT '持股比例', 
  `limitholderamt` string COMMENT '有限售股份数量', 
  `product_no` string COMMENT '产品号', 
  `regno` string COMMENT '注册号', 
  `sharestype` string COMMENT '股份类型', 
  `shholdercreditcode` string COMMENT '股东统一社会信用代码', 
  `shholdername` string COMMENT '股东名称', 
  `shholdernature` string COMMENT '股东股权性质', 
  `shholdernaturecode` string COMMENT '股东股权性质编码', 
  `shholderregno` string COMMENT '股东注册号', 
  `shholdertype` string COMMENT '股东机构类型', 
  `shholdertypecode` string COMMENT '股东机构类型编码', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `unlimholderamt` string COMMENT '无限售股份数量')
COMMENT '中数上市公司十大股东'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_listed_shareholder'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826262')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_mortgage_alt;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_mortgage_alt`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `mab_alt_date` string COMMENT '变更日期', 
  `mab_alt_details` string COMMENT '变更内容', 
  `mab_alt_url` string COMMENT '采集地址', 
  `mab_regno` string COMMENT '登记编号', 
  `product_no` string COMMENT '产品号', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数动产抵押变更信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_mortgage_alt'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826265')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_mortgage_basic;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_mortgage_basic`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `mab_details` string COMMENT '详情', 
  `mab_gs_date` string COMMENT '公示日期', 
  `mab_guar_amt` string COMMENT '被担保债权数额', 
  `mab_reg_date` string COMMENT '登记日期', 
  `mab_reg_org` string COMMENT '登记机关', 
  `mab_regno` string COMMENT '登记编号', 
  `mab_status` string COMMENT '状态', 
  `product_no` string COMMENT '产品号', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数动产抵押基本信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_mortgage_basic'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826269')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_mortgage_can;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_mortgage_can`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `mab_can_date` string COMMENT '注销日期', 
  `mab_can_res` string COMMENT '注销原因', 
  `mab_can_url` string COMMENT '采集地址', 
  `mab_regno` string COMMENT '登记编号', 
  `product_no` string COMMENT '产品号', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数动产抵押注销信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_mortgage_can'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826273')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_mortgage_ebt;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_mortgage_ebt`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `debt_edate` string COMMENT '履行债务结束日期', 
  `debt_sdate` string COMMENT '履行债务开始日期', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `mab_debt_amt` string COMMENT '数额', 
  `mab_debt_range` string COMMENT '担保范围', 
  `mab_debt_rmk` string COMMENT '备注', 
  `mab_debt_type` string COMMENT '种类', 
  `mab_regno` string COMMENT '登记编号', 
  `product_no` string COMMENT '产品号', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `url` string COMMENT '采集地址')
COMMENT '中数动产抵押被担保主债权信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_mortgage_ebt'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826277')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_mortgage_pawn;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_mortgage_pawn`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `mab_pawn_details` string COMMENT '数量、质量、状况、所在地等情况', 
  `mab_pawn_name` string COMMENT '名称', 
  `mab_pawn_owner` string COMMENT '所有权或使用权归属', 
  `mab_pawn_rmk` string COMMENT '备注', 
  `mab_pawn_url` string COMMENT '采集地址', 
  `mab_regno` string COMMENT '登记编号', 
  `product_no` string COMMENT '产品号', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数动产抵押抵押物信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_mortgage_pawn'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826281')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_mortgage_per;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_mortgage_per`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `mab_per_cerno` string COMMENT '抵押权人证照/证件号码', 
  `mab_per_certype` string COMMENT '抵押权人证照/证件类型', 
  `mab_per_dom` string COMMENT '所在地', 
  `mab_per_name` string COMMENT '抵押权人名称', 
  `mab_per_url` string COMMENT '采集地址', 
  `mab_regno` string COMMENT '登记编号', 
  `product_no` string COMMENT '产品号', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数动产抵押抵押权人信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_mortgage_per'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826285')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_mortgage_reg;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_mortgage_reg`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `mab_reg_date` string COMMENT '登记日期', 
  `mab_reg_org` string COMMENT '登记机关', 
  `mab_reg_url` string COMMENT '采集地址', 
  `mab_regno` string COMMENT '登记编号', 
  `product_no` string COMMENT '产品号', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数动产抵押登记信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_mortgage_reg'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826289')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_person;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_person`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `entname` string COMMENT '企业名称', 
  `fm_report_id` string COMMENT '行内报告id', 
  `pername` string COMMENT '高管姓名', 
  `personamount` string COMMENT '高管总数量', 
  `position` string COMMENT '职位', 
  `positioncode` string COMMENT '职位代码', 
  `product_no` string COMMENT '产品号', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数主要管理人员'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_person'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826294')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_pub_case_info;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_pub_case_info`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `caseid` string COMMENT '行政处罚ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `forfam` string COMMENT '没收金额', 
  `illegacttype` string COMMENT '违法行为类型', 
  `penam` string COMMENT '罚款金额', 
  `penauth` string COMMENT '作出行政处罚决定机关名称', 
  `pencontent` string COMMENT '处罚内容', 
  `pendecissdate` string COMMENT '作出处罚决定书日期', 
  `pendecno` string COMMENT '处罚决定书文号', 
  `pentype_cn` string COMMENT '处罚种类（中文名称）', 
  `product_no` string COMMENT '产品号', 
  `publicdate` string COMMENT '公示日期', 
  `remark` string COMMENT '备注', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数企业自主公示-行政处罚信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_pub_case_info'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826299')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_pub_case_upd_info;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_pub_case_upd_info`(
  `load_time` string COMMENT '导入时间', 
  `altdate` string COMMENT '变更日期', 
  `altitem` string COMMENT '变更事项', 
  `apply_id` string COMMENT '申请单ID', 
  `caseid` string COMMENT '行政处罚ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `penauth` string COMMENT '作出变更决定机关名称', 
  `product_no` string COMMENT '产品号', 
  `remark` string COMMENT '备注', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数企业自主公示-行政处罚信息-变更记 录'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_pub_case_upd_info'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826303')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_pub_inv_alter_info;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_pub_inv_alter_info`(
  `load_time` string COMMENT '导入时间', 
  `altdate` string COMMENT '股权变更日期', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `inv` string COMMENT '股东名称', 
  `product_no` string COMMENT '产品号', 
  `publicdate` string COMMENT '公示日期', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `transampraf` string COMMENT '转让后股权比例', 
  `transamprbf` string COMMENT '转让前股权比例')
COMMENT '中数企业自主公示-股权变更信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_pub_inv_alter_info'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826307')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_pub_inv_info;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_pub_inv_info`(
  `load_time` string COMMENT '导入时间', 
  `acconam` string COMMENT '实缴出资额', 
  `accondate` string COMMENT '实缴出资日期', 
  `acconform_cn` string COMMENT '实缴出资方式（中文名称）', 
  `acpublicdate` string COMMENT '实缴公示日期', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `inv` string COMMENT '股东/发起人名称', 
  `invid` string COMMENT '股东及出资信息ID', 
  `product_no` string COMMENT '产品号', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `subconam` string COMMENT '认缴出资额', 
  `subcondate` string COMMENT '认缴出资日期', 
  `subconform_cn` string COMMENT '认缴出资方式（中文名称）', 
  `subpublicdate` string COMMENT '认缴公示日期')
COMMENT '中数企业自主公示-股东及出资信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_pub_inv_info'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826311')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_pub_inv_upd_info;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_pub_inv_upd_info`(
  `load_time` string COMMENT '导入时间', 
  `altaf` string COMMENT '变更后内容', 
  `altbe` string COMMENT '变更前内容', 
  `altdate` string COMMENT '变更日期', 
  `altitem` string COMMENT '变更事项', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `product_no` string COMMENT '产品号', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数企业自主公示-股东及出资信息-修改 记录'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_pub_inv_upd_info'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826315')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_pub_ip_info;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_pub_ip_info`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `candate` string COMMENT '注销日期', 
  `canreason` string COMMENT '注销原因', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `imporgname` string COMMENT '知识产权质权人名称', 
  `invaliddate` string COMMENT '其它无效日期', 
  `invalidreason` string COMMENT '其它无效原因', 
  `kindscode` string COMMENT '种类代码', 
  `kindsname` string COMMENT '种类名称', 
  `pledgorname` string COMMENT '知识产权出质人名称', 
  `pleid` string COMMENT '知识产权出质登记信息ID', 
  `pleregperfrom` string COMMENT '知识产权质权登记期限自', 
  `pleregperto` string COMMENT '知识产权质权登记期限至', 
  `product_no` string COMMENT '产品号', 
  `publicdate` string COMMENT '公示日期', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `statuscode` string COMMENT '状态代码', 
  `statusname` string COMMENT '状态名称', 
  `tmname` string COMMENT '商品名称', 
  `tmregno` string COMMENT '商品注册号')
COMMENT '中数企业自主公示-知识产权出质登记信 息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_pub_ip_info'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826319')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_pub_ip_upd_info;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_pub_ip_upd_info`(
  `load_time` string COMMENT '导入时间', 
  `altaf` string COMMENT '变更后内容', 
  `altbe` string COMMENT '变更前内容', 
  `altdate` string COMMENT '变更日期', 
  `altitem` string COMMENT '变更事项', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `pleid` string COMMENT '知识产权出质登记信息ID', 
  `product_no` string COMMENT '产品号', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数企业自主公示-知识产权出质登记信 息-变更记录'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_pub_ip_upd_info'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826322')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_pub_permit_info;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_pub_permit_info`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `candate` string COMMENT '注销日期', 
  `canreason` string COMMENT '注销原因', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `invaliddate` string COMMENT '其它无效日期', 
  `invalidrea` string COMMENT '其它无效原因', 
  `licanth` string COMMENT '许可机关', 
  `licid` string COMMENT '行政许可ID', 
  `licitem` string COMMENT '许可内容', 
  `licname_cn` string COMMENT '许可文件名称', 
  `product_no` string COMMENT '产品号', 
  `publicdate` string COMMENT '公示日期', 
  `revdate` string COMMENT '被吊销日期', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `sugrevreason` string COMMENT '被吊销原因', 
  `valfrom` string COMMENT '有效期自', 
  `valto` string COMMENT '有效期至')
COMMENT '中数企业自主公示-行政许可信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_pub_permit_info'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826325')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_pub_permit_upd_info;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_pub_permit_upd_info`(
  `load_time` string COMMENT '导入时间', 
  `altaf` string COMMENT '变更后内容', 
  `altbe` string COMMENT '变更前内容', 
  `altdate` string COMMENT '变更日期', 
  `altitem` string COMMENT '变更事项', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `licid` string COMMENT '行政许可ID', 
  `product_no` string COMMENT '产品号', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数企业自主公示-行政许可信息-变更记 录'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_pub_permit_upd_info'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826329')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_quick_cancel_basic;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_quick_cancel_basic`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `cancelresult` string COMMENT '简易注销结果', 
  `cancelresultdate` string COMMENT '核准日期', 
  `creditcode` string COMMENT '统一社会信用代码', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `entname` string COMMENT '企业名称', 
  `fm_report_id` string COMMENT '行内报告id', 
  `notice_fromdate` string COMMENT '公告开始日期', 
  `notice_todate` string COMMENT '公告截止日期', 
  `product_no` string COMMENT '产品号', 
  `regno` string COMMENT '注册号', 
  `regorg` string COMMENT '登记机关', 
  `regorgcode` string COMMENT '登记机关代码', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数简易注销-基本信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_quick_cancel_basic'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826333')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_quick_cancel_dissent;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_quick_cancel_dissent`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dissent_date` string COMMENT '异议时间', 
  `dissent_des` string COMMENT '异议内容', 
  `dissent_org` string COMMENT '异议申请人', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `product_no` string COMMENT '产品号', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数简易注销-异议信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_quick_cancel_dissent'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826337')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_shareholder;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_shareholder`(
  `load_time` string COMMENT '导入时间', 
  `acconam` string COMMENT '实缴出资额(万元)', 
  `apply_id` string COMMENT '申请单ID', 
  `blicno` string COMMENT '证照号码', 
  `blictype` string COMMENT '证照类型', 
  `condate` string COMMENT '出资日期', 
  `conform` string COMMENT '出资方式', 
  `conformcode` string COMMENT '出资方式代码', 
  `creditcode` string COMMENT '股东统一社会信用代码', 
  `currencycode` string COMMENT '认缴出资币种代码', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `fundedratio` string COMMENT '出资比例', 
  `invtype` string COMMENT '股东类型', 
  `invtypecode` string COMMENT '股东类型代码', 
  `product_no` string COMMENT '产品号', 
  `regcapcur` string COMMENT '认缴出资币种', 
  `regno` string COMMENT '股东注册号', 
  `shaname` string COMMENT '股东名称', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `subconam` string COMMENT '认缴出资额（万元）', 
  `zsblictype_code` string COMMENT '标准证照类型编码', 
  `zsblictype_name` string COMMENT '标准证照类型名称')
COMMENT '中数股东及出资信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_shareholder'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826341')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_stock_pawn;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_stock_pawn`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `product_no` string COMMENT '产品号', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `stk_pawn_czamt` string COMMENT '出质股权数额', 
  `stk_pawn_czcerno` string COMMENT '出质人证件/证件号', 
  `stk_pawn_czper` string COMMENT '出质人', 
  `stk_pawn_date` string COMMENT '公示日期', 
  `stk_pawn_regdate` string COMMENT '质权出质设立登记日期', 
  `stk_pawn_regno` string COMMENT '登记编号', 
  `stk_pawn_status` string COMMENT '状态', 
  `stk_pawn_zqcerno` string COMMENT '质权人证件/证件号', 
  `stk_pawn_zqper` string COMMENT '质权人姓名', 
  `url` string COMMENT '关联内容')
COMMENT '中数股权出质信息（新）'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_stock_pawn'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826346')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_stock_pawn_alt;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_stock_pawn_alt`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `product_no` string COMMENT '产品号', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `stk_pawn_bgnr` string COMMENT '变更内容', 
  `stk_pawn_bgrq` string COMMENT '变更日期', 
  `url` string COMMENT '关联内容')
COMMENT '中数股权出质信息（新）-变更信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_stock_pawn_alt'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826351')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_stock_pawn_rev;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_stock_pawn_rev`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `product_no` string COMMENT '产品号', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `stk_pawn_date` string COMMENT '注销日期', 
  `stk_pawn_res` string COMMENT '注销原因', 
  `url` string COMMENT '关联内容')
COMMENT '中数股权出质信息（新）-注销信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_stock_pawn_rev'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826356')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_year_report;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_year_report`(
  `load_time` string COMMENT '导入时间', 
  `addr` string COMMENT '地址', 
  `anchedate` string COMMENT '年报日期', 
  `ancheid` string COMMENT '年报ID', 
  `ancheyear` string COMMENT '年报年份', 
  `apply_id` string COMMENT '申请单ID', 
  `busst` string COMMENT '经营状态', 
  `creditno` string COMMENT '统一信用代码', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `email` string COMMENT '电子邮箱', 
  `empnum` string COMMENT '从业人数', 
  `entname` string COMMENT '企业名称', 
  `fm_report_id` string COMMENT '行内报告id', 
  `holdingsmsg_cn` string COMMENT '企业控股情况', 
  `mainbusiact` string COMMENT '企业主营业务活动', 
  `postalcode` string COMMENT '邮政编码', 
  `product_no` string COMMENT '产品号', 
  `regno` string COMMENT '注册号', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `tel` string COMMENT '电话', 
  `womempnum` string COMMENT '女性从业人数')
COMMENT '中数企业年报'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_year_report'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826360')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_year_report_alter;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_year_report_alter`(
  `load_time` string COMMENT '导入时间', 
  `alitem` string COMMENT '修改事项', 
  `altaf` string COMMENT '修改后', 
  `altbe` string COMMENT '修改前', 
  `altdate` string COMMENT '修改日期', 
  `ancheid` string COMMENT '年报ID', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `product_no` string COMMENT '产品号', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数年报-修改信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_year_report_alter'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826365')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_year_report_alter_stock;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_year_report_alter_stock`(
  `load_time` string COMMENT '导入时间', 
  `altdate` string COMMENT '股权变更日期', 
  `ancheid` string COMMENT '年报ID', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `inv` string COMMENT '股东名称', 
  `product_no` string COMMENT '产品号', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `transamaft` string COMMENT '转让后股权比例', 
  `transampr` string COMMENT '转让前股权比例')
COMMENT '中数年报-股权变更信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_year_report_alter_stock'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826369')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_year_report_an_assets_info;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_year_report_an_assets_info`(
  `load_time` string COMMENT '导入时间', 
  `ancheid` string COMMENT '年报ID', 
  `apply_id` string COMMENT '申请单ID', 
  `assgro` string COMMENT '资产总额', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `liagro` string COMMENT '负债总额', 
  `maibusinc` string COMMENT '营业总收入中主营业业务收入', 
  `netinc` string COMMENT '净利润', 
  `product_no` string COMMENT '产品号', 
  `progro` string COMMENT '利润总额', 
  `ratgro` string COMMENT '纳税总额', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `totequ` string COMMENT '所有者权益合计', 
  `vendinc` string COMMENT '营业总收入')
COMMENT '中数年报-资产状况信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_year_report_an_assets_info'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826373')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_year_report_forguarantee;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_year_report_forguarantee`(
  `load_time` string COMMENT '数据加载时间', 
  `ancheid` string COMMENT '年报ID', 
  `apply_id` string COMMENT '申请单ID', 
  `creditor` string COMMENT '债权人(原报文中的more字段,关键字问题调整为该字段)', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `gatype` string COMMENT '保证的方式', 
  `guarapperiod` string COMMENT '保证的期间', 
  `mortgagor` string COMMENT '债务人', 
  `pefperform` string COMMENT '履行债务的期限自', 
  `pefperto` string COMMENT '履行债务的期限至', 
  `priclasecam` string COMMENT '主债权数额', 
  `priclaseckind` string COMMENT '主债权种类', 
  `product_no` string COMMENT '产品号', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数年报-企业对外提供保证担保信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '加载数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_year_report_forguarantee'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1714962377')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_year_report_forinv;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_year_report_forinv`(
  `load_time` string COMMENT '导入时间', 
  `ancheid` string COMMENT '年报ID', 
  `apply_id` string COMMENT '申请单ID', 
  `creditno` string COMMENT '统一信用代码', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `entname` string COMMENT '企业名称', 
  `fm_report_id` string COMMENT '行内报告id', 
  `product_no` string COMMENT '产品号', 
  `regno` string COMMENT '注册号', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数年报-企业对外投资信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_year_report_forinv'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826377')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_year_report_paid_sub_capital;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_year_report_paid_sub_capital`(
  `load_time` string COMMENT '导入时间', 
  `ancheid` string COMMENT '年报ID', 
  `apply_id` string COMMENT '申请单ID', 
  `condate` string COMMENT '认缴出资日期', 
  `conform` string COMMENT '出资方式', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `inv` string COMMENT '投资人/发起人', 
  `lisubconam` string COMMENT '累计认缴额', 
  `product_no` string COMMENT '产品号', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数年报-认缴出资信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_year_report_paid_sub_capital'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826381')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_year_report_paid_up_capital;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_year_report_paid_up_capital`(
  `load_time` string COMMENT '导入时间', 
  `ancheid` string COMMENT '年报ID', 
  `apply_id` string COMMENT '申请单ID', 
  `condate` string COMMENT '实缴出资日期', 
  `conform` string COMMENT '出资方式', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `inv` string COMMENT '股东/发起人', 
  `liacconam` string COMMENT '累计实缴额（万元）', 
  `product_no` string COMMENT '产品号', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数年报-企业实缴出资信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_year_report_paid_up_capital'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826385')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_year_report_socsec;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_year_report_socsec`(
  `load_time` string COMMENT '导入时间', 
  `ancheid` string COMMENT '年报ID', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `product_no` string COMMENT '产品号', 
  `so110` string COMMENT '城镇职工基本养老保险参保人数', 
  `so210` string COMMENT '失业保险参保人数', 
  `so310` string COMMENT '职工基本医疗保险参保人数', 
  `so410` string COMMENT '工伤保险参保人数', 
  `so510` string COMMENT '生育保险参保人数', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `totalpayment_so110` string COMMENT '参加城镇职工基本养老保险本期实际缴费金额', 
  `totalpayment_so210` string COMMENT '参加失业保险本期实际缴费金额', 
  `totalpayment_so310` string COMMENT '参加职工基本医疗保险本期实际缴费金额', 
  `totalpayment_so410` string COMMENT '参加工伤保险本期实际缴费金额', 
  `totalpayment_so510` string COMMENT '参加生育保险本期实际缴费金额', 
  `totalwages_so110` string COMMENT '单位参加城镇职工基本养老保险缴费基数', 
  `totalwages_so210` string COMMENT '单位参加失业保险缴费基数', 
  `totalwages_so310` string COMMENT '单位参加职工基本医疗保险缴费基数', 
  `totalwages_so410` string COMMENT '单位参加工伤保险缴费基数', 
  `totalwages_so510` string COMMENT '单位参加生育保险缴费基数', 
  `unpaidsocialins_so110` string COMMENT '单位参加城镇职工基本养老保险累计欠缴金额', 
  `unpaidsocialins_so210` string COMMENT '单位参加失业保险累计欠缴金额', 
  `unpaidsocialins_so310` string COMMENT '单位参加职工基本医疗保险累计欠缴金额', 
  `unpaidsocialins_so410` string COMMENT '参加工伤保险累计欠缴金额', 
  `unpaidsocialins_so510` string COMMENT '单位参加生育保险累计欠缴金额')
COMMENT '中数年报-社会保险信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_year_report_socsec'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826389')
;
DROP TABLE IF EXISTS adm_sys.zs_ent_year_report_website_info;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_ent_year_report_website_info`(
  `load_time` string COMMENT '导入时间', 
  `ancheid` string COMMENT '年报ID', 
  `apply_id` string COMMENT '申请单ID', 
  `domain` string COMMENT '网站（网店）地址', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `product_no` string COMMENT '产品号', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `websitname` string COMMENT '网站（网店）名称', 
  `webtype` string COMMENT '网站（网店）类型')
COMMENT '中数年报-网站信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_ent_year_report_website_info'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826393')
;
DROP TABLE IF EXISTS adm_sys.zs_shell_company_abnopt_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_shell_company_abnopt_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `indate` string COMMENT '列入时间', 
  `inreason` string COMMENT '列入原因', 
  `outdate` string COMMENT '移出时间', 
  `outreason` string COMMENT '移出原因', 
  `product_no` string COMMENT '产品号', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `yc_regorg` string COMMENT '移出机关名称', 
  `yr_regorg` string COMMENT '列入机关名称')
COMMENT '中数空壳公司识别异常信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_shell_company_abnopt_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826397')
;
DROP TABLE IF EXISTS adm_sys.zs_shell_company_anreport_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_shell_company_anreport_record`(
  `load_time` string COMMENT '导入时间', 
  `ancheyear` string COMMENT '年度', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `product_no` string COMMENT '产品号', 
  `status` string COMMENT '年报状态', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数空壳公司识别年报信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_shell_company_anreport_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826401')
;
DROP TABLE IF EXISTS adm_sys.zs_shell_company_backdoor_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_shell_company_backdoor_record`(
  `load_time` string COMMENT '导入时间', 
  `altaf` string COMMENT '变更后内容', 
  `altbe` string COMMENT '变更前内容', 
  `altbeassgro` string COMMENT '变更前资产总额（万元）', 
  `altbevendinc` string COMMENT '变更前营业收入（万元）', 
  `altbfreccap` string COMMENT '变更前实收资本（万元）', 
  `altdate` string COMMENT '变更日期', 
  `altitem` string COMMENT '变更事项', 
  `altmonth` string COMMENT '重大变更月份', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `original_type` string COMMENT '原类型', 
  `product_no` string COMMENT '产品号', 
  `risk_tips` string COMMENT '风险提示', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数空壳公司识别借壳经营信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_shell_company_backdoor_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826405')
;
DROP TABLE IF EXISTS adm_sys.zs_shell_company_base_info_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_shell_company_base_info_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `code` string COMMENT '状态码', 
  `creditcode` string COMMENT '统一社会信用代码', 
  `batch_date` string COMMENT '批次日期', 
  `dom` string COMMENT '住所', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `entname` string COMMENT '企业名称', 
  `entstatus` string COMMENT '企业状态', 
  `enttype` string COMMENT '机构类型', 
  `existyear` string COMMENT '存续时间（年）', 
  `finalshareholder` string COMMENT '最终控股股东', 
  `fm_report_id` string COMMENT '行内报告id', 
  `isshell` boolean COMMENT '是否为疑似空壳公司', 
  `labellist` string COMMENT '空壳标签详情', 
  `liacconam` string COMMENT '累积实缴（万元）', 
  `msg` string COMMENT '结果信息', 
  `name` string COMMENT '法定代表人', 
  `opfrom` string COMMENT '经营期限自', 
  `opscope` string COMMENT '经营业务范围', 
  `opto` string COMMENT '经营期限至', 
  `product_no` string COMMENT '产品号', 
  `regcap` string COMMENT '注册资本（万元）', 
  `regno` string COMMENT '注册号', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数空壳公司识别基础信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_shell_company_base_info_record'
TBLPROPERTIES (
  'last_modified_by'='etl', 
  'last_modified_time'='1717051775', 
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1717051775')
;
DROP TABLE IF EXISTS adm_sys.zs_shell_company_corpse1_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_shell_company_corpse1_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `indate` string COMMENT '列入日期', 
  `inreason` string COMMENT '列入原因', 
  `product_no` string COMMENT '产品号', 
  `risk_tips` string COMMENT '风险提示', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数空壳公司识别僵尸企业信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_shell_company_corpse1_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826415')
;
DROP TABLE IF EXISTS adm_sys.zs_shell_company_diffmanage_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_shell_company_diffmanage_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `domtype` string COMMENT '地址类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `exceptiontype` string COMMENT '异常类型', 
  `fm_report_id` string COMMENT '行内报告id', 
  `indate` string COMMENT '列入日期', 
  `inreason` string COMMENT '列入原因', 
  `liacconam` string COMMENT '累计实缴（万元）', 
  `product_no` string COMMENT '产品号', 
  `reccap` string COMMENT '实收资本（万元）', 
  `risk_tips` string COMMENT '风险提示', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数空壳公司识别异地经营信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_shell_company_diffmanage_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826419')
;
DROP TABLE IF EXISTS adm_sys.zs_shell_company_fivedimensionscan_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_shell_company_fivedimensionscan_record`(
  `load_time` string COMMENT '导入时间', 
  `addresstype` string COMMENT '通讯地址类型', 
  `anreportstatus` string COMMENT '年报企业经营状态', 
  `apply_id` string COMMENT '申请单ID', 
  `domcheck` string COMMENT '地址抽检情况', 
  `domexception` string COMMENT '有无地址异常记录', 
  `domtype` string COMMENT '住所地址类型', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `empcheck` string COMMENT '抽检情况', 
  `enttype` string COMMENT '机构类型', 
  `exislasttalter` string COMMENT '近 6 个月有无变更事件', 
  `exislasttinvite` string COMMENT '近一年有无招投标记录', 
  `existacconam` string COMMENT '有无实缴资本', 
  `existaddress` string COMMENT '有无通讯地址', 
  `existadminpunish` string COMMENT '有无行政处罚', 
  `existalter` string COMMENT '有无变更事件', 
  `existapptrademark` string COMMENT '有无申请商标', 
  `existassgro` string COMMENT '有无资产总额', 
  `existbanklist` string COMMENT '有无金融认证', 
  `existbelastyearempdata` string COMMENT '前年度有无员工数据', 
  `existbreaklaw` string COMMENT '有无未移出严重违法', 
  `existcncaauth` string COMMENT '有无 cnca 认证', 
  `existcurmortgag` string COMMENT '有无有效动产抵押记录（当前）', 
  `existcursharesfrost` string COMMENT '当前有无股权冻结记录', 
  `existcurstockpawn` string COMMENT '有无有效股权出质记录（当前）', 
  `existdomalter` string COMMENT '有无住所变更记录', 
  `existepauth` string COMMENT '有无环保认证', 
  `existevendinc` string COMMENT '有无营业收入', 
  `existexception` string COMMENT '有无未移出经营异常', 
  `existfinance` string COMMENT '有无融资事件', 
  `existfoodauth` string COMMENT '有无食品认证', 
  `existgaccauth` string COMMENT '有无海关认证', 
  `existgacccredit` string COMMENT '有无海关信用等级', 
  `existhighentauth` string COMMENT '有无高新企业认证', 
  `existicp` string COMMENT '有无网站备案', 
  `existinfosafeauth` string COMMENT '有无信息安全认证', 
  `existinvest` string COMMENT '有无投资事件', 
  `existinvite` string COMMENT '有无招投标记录', 
  `existlastadminpunish` string COMMENT '近一年有无行政处罚', 
  `existlastapptrademark` string COMMENT '近一年有无申请商标', 
  `existlastdomalter` string COMMENT '近 6 个月内有无住所变更记录', 
  `existlastfinance` string COMMENT '近一年有无融资事件', 
  `existlastgacccredit` string COMMENT '近一年有无海关信用等级记录', 
  `existlastinvest` string COMMENT '近一年有无投资事件', 
  `existlastpubpatent` string COMMENT '近一年有无发布专利', 
  `existlastsoftcopyright` string COMMENT '近一年有无获得软件著作权', 
  `existlasttaxcredit` string COMMENT '近一年有无纳税人信用评级 A 级记录', 
  `existlastyearempdata` string COMMENT '上年度有无员工数据', 
  `existmanagecheck` string COMMENT '有无经营活动抽检结果', 
  `existmortgag` string COMMENT '有无动产抵押记录（一年内）', 
  `existpubpatent` string COMMENT '有无发布专利', 
  `existratgro` string COMMENT '有无纳税总额', 
  `existreccap` string COMMENT '有无实收资本', 
  `existsecretauth` string COMMENT '有无涉密认证', 
  `existsoftauth` string COMMENT '有无双软认证', 
  `existsoftcopyright` string COMMENT '有无获得软件著作权', 
  `existstockpawn` string COMMENT '有无股权出质记录（一年内）', 
  `existtaxcredit` string COMMENT '有无纳税人信用评级 A 级', 
  `existwirenetauth` string COMMENT '有无无线网电信认证', 
  `fm_report_id` string COMMENT '行内报告id', 
  `frnamealtercount` string COMMENT '企业法人代表变更次数', 
  `product_no` string COMMENT '产品号', 
  `regcap` string COMMENT '注册资本（万元）', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数空壳公司识别五维扫描信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_shell_company_fivedimensionscan_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826422')
;
DROP TABLE IF EXISTS adm_sys.zs_shell_company_inv_info_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_shell_company_inv_info_record`(
  `load_time` string COMMENT '导入时间', 
  `acconam` string COMMENT '实缴（万元）', 
  `apply_id` string COMMENT '申请单ID', 
  `currency` string COMMENT '币种', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `fundedratio` string COMMENT '出资比例（%）', 
  `paidratio` string COMMENT '实缴比例（%）', 
  `product_no` string COMMENT '产品号', 
  `shaname` string COMMENT '股东名称', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `subconam` string COMMENT '认缴（万元）')
COMMENT '中数空壳公司识别股东及出资信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_shell_company_inv_info_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826425')
;
DROP TABLE IF EXISTS adm_sys.zs_shell_company_noactualopt_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_shell_company_noactualopt_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `assgro` string COMMENT '资产总额（万元）', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `empnum` string COMMENT '员工人数（个）', 
  `fm_report_id` string COMMENT '行内报告id', 
  `liacconam` string COMMENT '累计实缴（万元）', 
  `noactualopt_type` string COMMENT '无实际经营类型', 
  `product_no` string COMMENT '产品号', 
  `risk_tips` string COMMENT '风险提示', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `vendinc` string COMMENT '营业总收入（万元）')
COMMENT '中数空壳公司识别无实际经营信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_shell_company_noactualopt_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826428')
;
DROP TABLE IF EXISTS adm_sys.zs_shell_company_person_info_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_shell_company_person_info_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `name` string COMMENT '姓名', 
  `position` string COMMENT '职位', 
  `product_no` string COMMENT '产品号', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数空壳公司识别高管信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_shell_company_person_info_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826431')
;
DROP TABLE IF EXISTS adm_sys.zs_shell_company_puppet_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_shell_company_puppet_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `distance` string COMMENT '法人集中度', 
  `dom` string COMMENT '住所', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `entname` string COMMENT '公司名称', 
  `entstatus` string COMMENT '经营状态', 
  `esdate` string COMMENT '成立日期', 
  `finalshareholder` string COMMENT '最终控股股东', 
  `fm_report_id` string COMMENT '行内报告id', 
  `fractlegalpernum` string COMMENT '企业法人代表对外担任法人公司数量', 
  `frname` string COMMENT '法定代表人', 
  `liacconam` string COMMENT '累计实缴（万元）', 
  `product_no` string COMMENT '产品号', 
  `puppet_type` string COMMENT '傀儡类型', 
  `reccap` string COMMENT '实收资本（万元）', 
  `regcap` string COMMENT '注册资本（万元）', 
  `regorgcode` string COMMENT '注册地区', 
  `risk_tips` string COMMENT '风险提示', 
  `shareholderratio` string COMMENT '法人持股比例（%）', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数空壳公司识别傀儡公司信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_shell_company_puppet_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826434')
;
DROP TABLE IF EXISTS adm_sys.zs_shell_company_relate_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_shell_company_relate_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dom` string COMMENT '住所', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `entname` string COMMENT '空壳公司名称', 
  `esdate` string COMMENT '成立日期', 
  `finalshareholder` string COMMENT '最终控股股东', 
  `fm_report_id` string COMMENT '行内报告id', 
  `frname` string COMMENT '法定代表人', 
  `liacconam` string COMMENT '累计实缴（万元）', 
  `product_no` string COMMENT '产品号', 
  `reccap` string COMMENT '实收资本（万元）', 
  `regcap` string COMMENT '注册资本（万元）', 
  `risk_tips` string COMMENT '风险提示', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息', 
  `type` string COMMENT '空壳标签详情')
COMMENT '中数空壳公司识别空壳公司关联方信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_shell_company_relate_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826437')
;
DROP TABLE IF EXISTS adm_sys.zs_shell_company_shellgang_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_shell_company_shellgang_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `entname` string COMMENT '团伙公司名称', 
  `esdate` string COMMENT '成立日期', 
  `fm_report_id` string COMMENT '行内报告id', 
  `frname` string COMMENT '法人代表', 
  `liacconam` string COMMENT '累计实缴（万元）', 
  `name` string COMMENT '姓名', 
  `position` string COMMENT '职位', 
  `product_no` string COMMENT '产品号', 
  `regcap` string COMMENT '注册资本（万元）', 
  `risk_tips` string COMMENT '风险提示', 
  `shareholder` string COMMENT '股东', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数空壳公司识别空壳团伙公司信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_shell_company_shellgang_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826440')
;
DROP TABLE IF EXISTS adm_sys.zs_shell_company_suite_record;
CREATE TABLE IF NOT EXISTS `adm_sys.zs_shell_company_suite_record`(
  `load_time` string COMMENT '导入时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `entname` string COMMENT '公司名称', 
  `esdate` string COMMENT '成立日期', 
  `fm_report_id` string COMMENT '行内报告id', 
  `frname` string COMMENT '法人代表', 
  `liacconam` string COMMENT '累计实缴', 
  `name` string COMMENT '姓名', 
  `position` string COMMENT '职位', 
  `product_no` string COMMENT '产品号', 
  `reccap` string COMMENT '实收资本（万元）', 
  `regcap` string COMMENT '注册资本（万元）', 
  `risk_tips` string COMMENT '风险提示', 
  `shareholder` string COMMENT '股东', 
  `status_flag` string COMMENT '数据源请求标识位', 
  `status_msg` string COMMENT '数据源请求消息')
COMMENT '中数空壳公司识别套牌公司信息'
PARTITIONED BY ( 
  `data_date` string COMMENT '数据日期（全量）')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/adm_sys/zs_shell_company_suite_record'
TBLPROPERTIES (
  'parquet.compression'='snappy', 
  'transient_lastDdlTime'='1712826443')
;
