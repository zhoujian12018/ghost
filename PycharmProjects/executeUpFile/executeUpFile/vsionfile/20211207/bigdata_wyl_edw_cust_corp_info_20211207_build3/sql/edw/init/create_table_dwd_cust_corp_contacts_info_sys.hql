DROP TABLE IF EXISTS  edw.dwd_cust_corp_contacts_info_sys ;
CREATE TABLE IF NOT EXISTS edw.dwd_cust_corp_contacts_info_sys 
( 
 load_time            string    COMMENT '数据加载时间'
,cust_no              string    COMMENT '客户号'
,contacts_type        string    COMMENT '联系人类型'
,contacts_name        string    COMMENT '联系人姓名'
,contacts_addr        string    COMMENT '联系人联系地址'
,contacts_tel_no      string    COMMENT '联系人联系电话'
,contacts_cert_type   string    COMMENT '联系人证件类型'
,contacts_cert_no     string    COMMENT '联系人证件号码'
,issue_date           string    COMMENT '联系人证件生效日期'
,issue_due_date       string    COMMENT '联系人证件失效日期'
,weight               string    COMMENT '权重标识'
,is_core_cust         string    COMMENT '是否核心客户'
,orig_cust_no         string    COMMENT '原系统客户号'
,sys_src              string    COMMENT '系统标识'
) COMMENT '对公客户联系人信息(分系统)' 
PARTITIONED BY(data_date string COMMENT '数据日期')
STORED AS PARQUET
TBLPROPERTIES('parquet.compression'='snappy')
;