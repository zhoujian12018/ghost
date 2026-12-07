DROP TABLE IF EXISTS adm_sys.bh_bankcard_4ele_record_test;
CREATE TABLE IF NOT EXISTS `adm_sys.bh_bankcard_4ele_record_test`(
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
DROP TABLE IF EXISTS adm_sys.bh_idcard_2check_record_test;
CREATE TABLE IF NOT EXISTS `adm_sys.bh_idcard_2check_record_test`(
  `load_time` string COMMENT '数据加载时间', 
  `apply_id` string COMMENT '申请单ID', 
  `dwh_seq_no` string COMMENT '网关请求流水号', 
  `fm_report_id` string COMMENT '行内报告id', 
  `request_ref_id` string COMMENT '客户端请求唯一标识id（原样返回） ', 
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
DROP TABLE IF EXISTS adm_sys.bh_mobile_duration_record_test;
CREATE TABLE IF NOT EXISTS `adm_sys.bh_mobile_duration_record_test`(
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
