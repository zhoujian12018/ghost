CREATE TABLE `cdp.cdp_crowd_cr_302547895613431808`(
  `cust_id_no` string COMMENT '身份证号明文')
COMMENT '未签约人群'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_crowd_cr_302547895613431808'
TBLPROPERTIES (
  'transient_lastDdlTime'='1659513955')
;
CREATE TABLE `cdp.cdp_crowd_cr_302548280990277632`(
  `cust_id_no` string COMMENT '身份证号明文')
COMMENT '签约未持仓人群'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_crowd_cr_302548280990277632'
TBLPROPERTIES (
  'transient_lastDdlTime'='1659513955')
;
CREATE TABLE `cdp.cdp_crowd_cr_302548736491692032`(
  `cust_id_no` string COMMENT '身份证号明文')
COMMENT '签约未缴费人群'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_crowd_cr_302548736491692032'
TBLPROPERTIES (
  'transient_lastDdlTime'='1659513961')
;
CREATE TABLE `cdp.cdp_crowd_cr_302549061873213440`(
  `cust_id_no` string COMMENT '身份证号明文')
COMMENT '签约未还款人群'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_crowd_cr_302549061873213440'
TBLPROPERTIES (
  'transient_lastDdlTime'='1659513955')
;
CREATE TABLE `cdp.cdp_crowd_cr_302549398566772736`(
  `cust_id_no` string COMMENT '身份证号明文')
COMMENT '签约未还贷人群'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_crowd_cr_302549398566772736'
TBLPROPERTIES (
  'transient_lastDdlTime'='1659513912')
;
CREATE TABLE `cdp.cdp_crowd_cr_302549812519411712`(
  `cust_id_no` string COMMENT '身份证号明文')
COMMENT '签约未使用微信支付人群'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_crowd_cr_302549812519411712'
TBLPROPERTIES (
  'transient_lastDdlTime'='1659513964')
;
CREATE TABLE `cdp.cdp_crowd_cr_302550043214520320`(
  `cust_id_no` string COMMENT '身份证号明文')
COMMENT '话费活动名单'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_crowd_cr_302550043214520320'
TBLPROPERTIES (
  'transient_lastDdlTime'='1659513957')
;
CREATE TABLE `cdp.cdp_crowd_cr_302551714262982656`(
  `cust_id_no` string COMMENT '身份证号明文')
COMMENT '重庆本地会员人群'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_crowd_cr_302551714262982656'
TBLPROPERTIES (
  'transient_lastDdlTime'='1659503607')
;
CREATE TABLE `cdp.cdp_crowd_cr_302552036255506432`(
  `cust_id_no` string COMMENT '身份证号明文')
COMMENT '微信立减金人群'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_crowd_cr_302552036255506432'
TBLPROPERTIES (
  'transient_lastDdlTime'='1659502161')
;
CREATE TABLE `cdp.cdp_crowd_cr_302552277138579456`(
  `cust_id_no` string COMMENT '身份证号明文')
COMMENT '零钱新客人群'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_crowd_cr_302552277138579456'
TBLPROPERTIES (
  'transient_lastDdlTime'='1659513953')
;
CREATE TABLE `cdp.cdp_crowd_cr_302552651941584896`(
  `cust_id_no` string COMMENT '身份证号明文')
COMMENT '未充过话费人群'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_crowd_cr_302552651941584896'
TBLPROPERTIES (
  'transient_lastDdlTime'='1659513958')
;
CREATE TABLE `cdp.cdp_crowd_cr_302552852009885696`(
  `cust_id_no` string COMMENT '身份证号明文')
COMMENT '未使用过生活缴费人群'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_crowd_cr_302552852009885696'
TBLPROPERTIES (
  'transient_lastDdlTime'='1659513965')
;
CREATE TABLE `cdp.cdp_crowd_cr_302552995492831232`(
  `cust_id_no` string COMMENT '身份证号明文')
COMMENT '未使用过信用卡还款'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_crowd_cr_302552995492831232'
TBLPROPERTIES (
  'transient_lastDdlTime'='1659513956')
;
CREATE TABLE `cdp.cdp_crowd_cr_302553141618188288`(
  `cust_id_no` string COMMENT '身份证号明文')
COMMENT '未充过话费人群2'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_crowd_cr_302553141618188288'
TBLPROPERTIES (
  'transient_lastDdlTime'='1659513963')
;
CREATE TABLE `cdp.cdp_crowd_cr_302553830440345600`(
  `cust_id_no` string COMMENT '身份证号明文')
COMMENT '未使用过信用卡还款2'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_crowd_cr_302553830440345600'
TBLPROPERTIES (
  'transient_lastDdlTime'='1659513962')
;
CREATE TABLE `cdp.cdp_crowd_cr_302554012645105664`(
  `cust_id_no` string COMMENT '身份证号明文')
COMMENT '新客人群2'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_crowd_cr_302554012645105664'
TBLPROPERTIES (
  'transient_lastDdlTime'='1659513961')
;
CREATE TABLE `cdp.cdp_crowd_cr_327934619965235200`(
  `cust_id_no` string COMMENT '身份证号明文')
COMMENT '未充过话费_未还过信用卡人群2'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_crowd_cr_327934619965235200'
TBLPROPERTIES (
  'transient_lastDdlTime'='1663916418')
;
CREATE TABLE `cdp.cdp_crowd_cr_327936085153062912`(
  `cust_id_no` string COMMENT '身份证号明文')
COMMENT '未充过话费_还过信用卡人群2'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_crowd_cr_327936085153062912'
TBLPROPERTIES (
  'transient_lastDdlTime'='1663916418')
;
CREATE TABLE `cdp.cdp_crowd_cr_327936923447631872`(
  `cust_id_no` string COMMENT '身份证号明文')
COMMENT '充过话费_未还过信用卡人群2'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_crowd_cr_327936923447631872'
TBLPROPERTIES (
  'transient_lastDdlTime'='1663916469')
;
CREATE TABLE `cdp.cdp_crowd_cr_351080638705868800`(
  `cust_id_no` string COMMENT '身份证号明文')
COMMENT '已关注财富企微人群'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_crowd_cr_351080638705868800'
TBLPROPERTIES (
  'transient_lastDdlTime'='1669359611')
;
CREATE TABLE `cdp.cdp_crowd_cr_378236585249120256`(
  `cust_id_no` string COMMENT '身份证号明文')
COMMENT '月度权益签约人群'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_crowd_cr_378236585249120256'
TBLPROPERTIES (
  'transient_lastDdlTime'='1675839702')
;
CREATE TABLE `cdp.cdp_decision_ccdc_chf_whxyk_10000`(
  `data_info` string COMMENT '数据信息')
COMMENT '充过话费_未还过信用卡人群2'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_decision_ccdc_chf_whxyk_10000'
TBLPROPERTIES (
  'transient_lastDdlTime'='1663916543')
;
CREATE TABLE `cdp.cdp_decision_ccdc_wchf_hxyk_10000`(
  `data_info` string COMMENT '数据信息')
COMMENT '未充过话费_还过信用卡人群2'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_decision_ccdc_wchf_hxyk_10000'
TBLPROPERTIES (
  'transient_lastDdlTime'='1663916542')
;
CREATE TABLE `cdp.cdp_decision_ccdc_wchf_whxyk_10000`(
  `data_info` string COMMENT '数据信息')
COMMENT '未充过话费_未还过信用卡人群2'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_decision_ccdc_wchf_whxyk_10000'
TBLPROPERTIES (
  'transient_lastDdlTime'='1663916545')
;
CREATE TABLE `cdp.cdp_decision_ccdc_yd_qyqy`(
  `data_info` string COMMENT '数据信息')
COMMENT '月度权益签约人群'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_decision_ccdc_yd_qyqy'
TBLPROPERTIES (
  'transient_lastDdlTime'='1675839852')
;
CREATE TABLE `cdp.cdp_decision_ccdc_ygz_cfqw`(
  `data_info` string COMMENT '数据信息')
COMMENT '已关注财富企微客群'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_decision_ccdc_ygz_cfqw'
TBLPROPERTIES (
  'transient_lastDdlTime'='1669878180')
;
CREATE TABLE `cdp.cdp_decision_hfhd`(
  `data_info` string COMMENT '数据信息')
COMMENT '话费活动名单'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_decision_hfhd'
TBLPROPERTIES (
  'transient_lastDdlTime'='1659514150')
;
CREATE TABLE `cdp.cdp_decision_local_member`(
  `data_info` string COMMENT '数据信息')
COMMENT '重庆本地会员人群'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_decision_local_member'
TBLPROPERTIES (
  'transient_lastDdlTime'='1659503910')
;
CREATE TABLE `cdp.cdp_decision_lqxk`(
  `data_info` string COMMENT '数据信息')
COMMENT '零钱新客人群'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_decision_lqxk'
TBLPROPERTIES (
  'transient_lastDdlTime'='1659514274')
;
CREATE TABLE `cdp.cdp_decision_new_customer_2`(
  `data_info` string COMMENT '数据信息')
COMMENT '新客人群2'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_decision_new_customer_2'
TBLPROPERTIES (
  'transient_lastDdlTime'='1659514265')
;
CREATE TABLE `cdp.cdp_decision_qy_wcc`(
  `data_info` string COMMENT '数据信息')
COMMENT '签约未持仓人群'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_decision_qy_wcc'
TBLPROPERTIES (
  'transient_lastDdlTime'='1659514263')
;
CREATE TABLE `cdp.cdp_decision_qy_whd`(
  `data_info` string COMMENT '数据信息')
COMMENT '签约未还贷人群'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_decision_qy_whd'
TBLPROPERTIES (
  'transient_lastDdlTime'='1659514274')
;
CREATE TABLE `cdp.cdp_decision_qy_whk`(
  `data_info` string COMMENT '数据信息')
COMMENT '签约未还款人群'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_decision_qy_whk'
TBLPROPERTIES (
  'transient_lastDdlTime'='1659514273')
;
CREATE TABLE `cdp.cdp_decision_qy_wjf`(
  `data_info` string COMMENT '数据信息')
COMMENT '签约未缴费人群'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_decision_qy_wjf'
TBLPROPERTIES (
  'transient_lastDdlTime'='1659514264')
;
CREATE TABLE `cdp.cdp_decision_qy_wwx`(
  `data_info` string COMMENT '数据信息')
COMMENT '签约未使用微信支付人群'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_decision_qy_wwx'
TBLPROPERTIES (
  'transient_lastDdlTime'='1659514265')
;
CREATE TABLE `cdp.cdp_decision_wchf`(
  `data_info` string COMMENT '数据信息')
COMMENT '未充过话费人群'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_decision_wchf'
TBLPROPERTIES (
  'transient_lastDdlTime'='1659514277')
;
CREATE TABLE `cdp.cdp_decision_wchf_10000`(
  `data_info` string COMMENT '数据信息')
COMMENT '未充过话费人群2'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_decision_wchf_10000'
TBLPROPERTIES (
  'transient_lastDdlTime'='1659514273')
;
CREATE TABLE `cdp.cdp_decision_whxyk`(
  `data_info` string COMMENT '数据信息')
COMMENT '未使用过信用卡还款'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_decision_whxyk'
TBLPROPERTIES (
  'transient_lastDdlTime'='1659514274')
;
CREATE TABLE `cdp.cdp_decision_whxyk_10000`(
  `data_info` string COMMENT '数据信息')
COMMENT '未使用过信用卡还款2'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_decision_whxyk_10000'
TBLPROPERTIES (
  'transient_lastDdlTime'='1659514270')
;
CREATE TABLE `cdp.cdp_decision_wqy`(
  `data_info` string COMMENT '数据信息')
COMMENT '未签约人群'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_decision_wqy'
TBLPROPERTIES (
  'transient_lastDdlTime'='1659514275')
;
CREATE TABLE `cdp.cdp_decision_wshjf`(
  `data_info` string COMMENT '数据信息')
COMMENT '未使用过生活缴费人群'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_decision_wshjf'
TBLPROPERTIES (
  'transient_lastDdlTime'='1659514264')
;
CREATE TABLE `cdp.cdp_decision_wx_ljj`(
  `data_info` string COMMENT '数据信息')
COMMENT '微信立减金人群'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_decision_wx_ljj'
TBLPROPERTIES (
  'transient_lastDdlTime'='1659502604')
;
CREATE TABLE `cdp.cdp_push_cg_353245629898858496`(
  `cust_id_no` string COMMENT '身份证号明文', 
  `open_id` string COMMENT '微信id', 
  `cust_no` string COMMENT '会员号', 
  `regist_mobile` string COMMENT '注册手机号')
COMMENT '已关注财富企微-数据共享'
PARTITIONED BY ( 
  `data_date` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdp/cdp_push_cg_353245629898858496'
TBLPROPERTIES (
  'transient_lastDdlTime'='1669878135')
;
