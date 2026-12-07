DROP TABLE IF EXISTS  edw.dwd_cust_corp_cert_info  ;
CREATE TABLE IF NOT EXISTS edw.dwd_cust_corp_cert_info 
( 
load_time         string   COMMENT '数据加载时间'
,cust_no          string   COMMENT '客户号'
,cert_type        string   COMMENT '证件类型'
,cert_no          string   COMMENT '证件号码'
,issue_date       string   COMMENT '证件生效日'
,issue_due_date   string   COMMENT '证件到期日'
,pref_flag        string   COMMENT '首选证件标识'
,is_core_cust     string   COMMENT '是否核心客户' 
) COMMENT '对公客户证件信息表(汇总)' 
PARTITIONED BY(data_date string COMMENT '数据日期')
STORED AS PARQUET
TBLPROPERTIES('parquet.compression'='snappy')
;

