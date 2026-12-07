DROP TABLE IF EXISTS  edw.dwd_cust_corp_register_info  ;
CREATE TABLE IF NOT EXISTS edw.dwd_cust_corp_register_info 
( 
 load_time               string          COMMENT '数据加载时间'
,cust_no                string           COMMENT '客户号'
,register_date          string           COMMENT '注册日期'
,register_ccy           string           COMMENT '注册币种'
,register_capital_amt   decimal(38,8)    COMMENT '注册金额'
,register_area_code     string           COMMENT '注册行政区划'
,register_detail_addr   string           COMMENT '详细注册地址'
,paiclup_capital_amt    decimal(38,8)    COMMENT '实收资本'
,paiclup_capital_ccy    string           COMMENT '实收资本币种'
,is_core_cust           string           COMMENT '是否核心客户' 
) COMMENT '对公客户注册信息(汇总)' 
PARTITIONED BY(DATA_DATE STRING COMMENT '数据日期')
STORED AS PARQUET
TBLPROPERTIES('parquet.compression'='snappy')
;