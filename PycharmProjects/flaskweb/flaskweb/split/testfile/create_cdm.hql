CREATE TABLE `cdm.bank_ownership_dim`(
  `bin_code` string COMMENT '银行识别码（BIN号）', 
  `bin_num` int COMMENT '识别码位数', 
  `bank_nm` string COMMENT '银行名称', 
  `card_desc` string COMMENT '银行卡类型描述')
COMMENT '???????'
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdm/bank_ownership_dim'
TBLPROPERTIES (
  'COLUMN_STATS_ACCURATE'='true', 
  'numFiles'='1', 
  'numRows'='2087', 
  'rawDataSize'='8348', 
  'totalSize'='100961', 
  'transient_lastDdlTime'='1554191252')
;
CREATE TABLE `cdm.blip_pltf_mtrl_class_dim`(
  `category` string, 
  `class_code` string, 
  `class_name` string, 
  `remark` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.serde2.lazy.LazySimpleSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.mapred.TextInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.HiveIgnoreKeyTextOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdm/blip_pltf_mtrl_class_dim'
TBLPROPERTIES (
  'COLUMN_STATS_ACCURATE'='true', 
  'numFiles'='2', 
  'numRows'='99', 
  'rawDataSize'='4727', 
  'totalSize'='4826', 
  'transient_lastDdlTime'='1617864184')
;
CREATE TABLE `cdm.cst_alterbalance_cydq_dim`(
  `sdate` string, 
  `edate` string, 
  `baretrade_id` decimal(38,8), 
  `baretradename` string, 
  `alterbalance_id` decimal(38,8), 
  `aspclient_id` decimal(38,8), 
  `keepfolder_id` decimal(38,8), 
  `stdtrade_id` decimal(38,8), 
  `acccode` decimal(38,8), 
  `assettype` string, 
  `buztype` string, 
  `majorassetcode` string, 
  `minorassetcode` string, 
  `settledate` decimal(38,8), 
  `holdposition` decimal(38,8), 
  `holdfaceamount` decimal(38,8), 
  `cleanpricecost` decimal(38,8), 
  `interestadjust` decimal(38,8), 
  `fairvaluealter` decimal(38,8), 
  `interestcost` decimal(38,8), 
  `dirtypricecost` decimal(38,8), 
  `impairment` decimal(38,8), 
  `priceearning` decimal(38,8), 
  `amortizeearning` decimal(38,8), 
  `interestearning` decimal(38,8), 
  `fairvalueincome` decimal(38,8), 
  `impairmentlost` decimal(38,8), 
  `tradeexpense` decimal(38,8), 
  `realrate` decimal(38,8), 
  `valuedate` decimal(38,8), 
  `maturitydate` decimal(38,8), 
  `lastmodified` string, 
  `occuramount` decimal(38,8), 
  `alterbalance_id_rev` decimal(38,8), 
  `rev_flag` string, 
  `reservevalue1` decimal(38,8), 
  `reservevalue2` decimal(38,8), 
  `bidx` decimal(38,8), 
  `aondealtype` string, 
  `load_date` string, 
  `source_data_type` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdm/cst_alterbalance_cydq_dim'
TBLPROPERTIES (
  'COLUMN_STATS_ACCURATE'='true', 
  'numFiles'='1', 
  'numRows'='105', 
  'parquet.compression'='snappy', 
  'rawDataSize'='4305', 
  'totalSize'='13485', 
  'transient_lastDdlTime'='1573555421')
;
CREATE TABLE `cdm.cst_alterbalance_ty_dim`(
  `sdate` string, 
  `edate` string, 
  `baretrade_id` decimal(38,8), 
  `baretradename` string, 
  `alterbalance_id` decimal(38,8), 
  `aspclient_id` decimal(38,8), 
  `keepfolder_id` decimal(38,8), 
  `stdtrade_id` decimal(38,8), 
  `acccode` decimal(38,8), 
  `assettype` string, 
  `buztype` string, 
  `majorassetcode` string, 
  `minorassetcode` string, 
  `settledate` decimal(38,8), 
  `holdposition` decimal(38,8), 
  `holdfaceamount` decimal(38,8), 
  `cleanpricecost` decimal(38,8), 
  `interestadjust` decimal(38,8), 
  `fairvaluealter` decimal(38,8), 
  `interestcost` decimal(38,8), 
  `dirtypricecost` decimal(38,8), 
  `impairment` decimal(38,8), 
  `priceearning` decimal(38,8), 
  `amortizeearning` decimal(38,8), 
  `interestearning` decimal(38,8), 
  `fairvalueincome` decimal(38,8), 
  `impairmentlost` decimal(38,8), 
  `tradeexpense` decimal(38,8), 
  `realrate` decimal(38,8), 
  `valuedate` decimal(38,8), 
  `maturitydate` decimal(38,8), 
  `lastmodified` string, 
  `occuramount` decimal(38,8), 
  `alterbalance_id_rev` decimal(38,8), 
  `rev_flag` string, 
  `reservevalue1` decimal(38,8), 
  `reservevalue2` decimal(38,8), 
  `bidx` decimal(38,8), 
  `aondealtype` string, 
  `load_date` string, 
  `source_data_type` string)
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.ql.io.parquet.serde.ParquetHiveSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/cdm/cst_alterbalance_ty_dim'
TBLPROPERTIES (
  'COLUMN_STATS_ACCURATE'='true', 
  'numFiles'='1', 
  'numRows'='12', 
  'parquet.compression'='snappy', 
  'rawDataSize'='492', 
  'totalSize'='7827', 
  'transient_lastDdlTime'='1573555452')
;