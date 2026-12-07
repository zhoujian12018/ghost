DROP TABLE IF EXISTS  edw.dwd_cust_corp_basic_info_sys ;
CREATE TABLE IF NOT EXISTS edw.dwd_cust_corp_basic_info_sys 
(
     load_time                     string    COMMENT '数据加载时间'
    ,cust_no                       string    COMMENT '客户号'
	,cust_name                     string    COMMENT '客户名称'
	,branch                        string    COMMENT '开户行'
	,industry                      string    COMMENT '客户所属行业'
	,corp_investor                 string    COMMENT '企业所有制形式'
	,credit_no                     string    COMMENT '统一社会信用代码'
	,core_cust_type                string    COMMENT '核心客户类型'
	,cust_type                     string    COMMENT '企业性质'
	,inout_flag                    string    COMMENT '境内境外标志:I-境内O-境外'
	,corp_size                     string    COMMENT '企业规模 CS01：大型 CS02：中型 CS03：小型 CS04：微型 CS05：其他（非企业类单位）'
	,nationality                   string    COMMENT '国籍'
	,fix_tel_no                    string    COMMENT '固定电话'
	,phone_no                      string    COMMENT '移动电话'
	,is_group_org                  string    COMMENT '是否集团客户'
	,cust_group_no                 string    COMMENT '所属母公司'
	,stock_percent                 decimal(38,8)    COMMENT '持股比率'
	,mostbusiness                  string    COMMENT '经营范围'
	,emp_num                       string    COMMENT '从业人员数'
	,listed_ind                    string    COMMENT '是否上市公司'
	,listed_addr                   string    COMMENT '上市地'
	,listed_stock_cd               string    COMMENT '上市公司股票代码'
	,listed_country_cd             string    COMMENT '上市国别'
	,business_status               string    COMMENT '经营状态'
	,is_relation_flag              string    COMMENT '是否关联方'
	,cust_lev_tot                  string    COMMENT '客户信用级别总等级数'
	,creditlevel                   string    COMMENT '客户信用评级'
	,national_eco_sector           string    COMMENT '国民经济部门'
	,fig_oragn_type                string    COMMENT '金融结构类型代码'
	,base_account_no               string    COMMENT '基本户账号'
	,base_account_bank_name        string    COMMENT '基本户开户名称'
	,rural_city_flag               string    COMMENT '农村城市标志'
	,frst_loan_date                string    COMMENT '首次建立信贷关系日期'
	,is_core_cust                  string    COMMENT '是否核心客户 是-Y，否-N'
	,orig_cust_no                  string    COMMENT '原系统客户号'
	,create_date                   string    COMMENT '创建日期'
	,update_date                   string    COMMENT '更改日期'
	,sys_src                       string    COMMENT '系统标识'
) COMMENT '对公客户基础信息表(分系统)' 
PARTITIONED BY(data_date string COMMENT '数据日期')
STORED AS PARQUET
TBLPROPERTIES('parquet.compression'='snappy')
;






 





































 
	
