-- 目 标 表: [edw.dwd_cust_corp_basic_info][对公客户基础信息表(汇总)]
-- 源 表 名: 
--           [edw.dwd_cust_corp_basic_info_sys][对公客户基础信息表(分系统)] 
-- 源表码值：
-- 加载策略: [01] (注,00:其他 01:覆盖,02:更新,03:追加,04:拉链)
-- 运行周期: [1] (注, 1:天,2:星期,3:旬,4:月,5:季,6:半年,7:年，00:其他)
-- 保留策略：3月 (1天, 5天, 10天 , 1月, 3月, 6月, 12月, 18月, 24月)  
-- 脚本功能: 对公客户基础信息表(汇总)
-- 创建时间: 2021-11-16
-- 文 件 名: dwd_cust_corp_basic_info.hql
-- 作    者: weiyuanling
-- 修改记录: 
 
--日志记录
INSERT INTO pdm.job_log_detail (data_date,tab_title,tab_name,job_step,job_time,job_info)
SELECT '${hivevar:load_dat}','edw','dwd_cust_corp_basic_info','00',current_timestamp(),'start';

-- 删除当日数据
ALTER TABLE edw.dwd_cust_corp_basic_info DROP IF EXISTS PARTITION (data_date = '${hivevar:load_dat}');


-- 插入数据
 


INSERT INTO  edw.dwd_cust_corp_basic_info PARTITION (data_date = '${hivevar:load_dat}')
(
     load_time                     -- '数据加载时间'
    ,cust_no                  -- '核心客户号'
	,cust_name                     -- '客户名称'
	,branch                        -- '开户行'
	,industry                      -- '客户所属行业'
	,corp_investor                 -- '企业所有制形式'
	,credit_no                     -- '统一社会信用代码'
	,core_cust_type                -- '核心客户类型'
	,cust_type                     -- '企业性质 
	,inout_flag                    -- '境内境外标志:I-境内O-境外'
	,corp_size                     -- '企业规模 CS01：大型 CS02：中型 CS03：小型 CS04：微型 CS05：其他（非企业类单位）'
	,nationality                   -- '国籍'
	,fix_tel_no                    -- '固定电话'
	,phone_no                      -- '移动电话'
	,is_group_org                  -- '是否集团客户'
	,cust_group_no                 -- '所属母公司'
	,stock_percent                 -- '持股比率'
	,mostbusiness                  -- '经营范围'
	,emp_num                       -- '从业人员数'
	,listed_ind                    -- '是否上市公司'
	,listed_addr                   -- '上市地'
	,listed_stock_cd               -- '上市公司股票代码'
	,listed_country_cd             -- '上市国别'
	,business_status               -- '经营状态'
	,is_relation_flag              -- '是否关联方'
	,cust_lev_tot                  -- '客户信用级别总等级数'
	,creditlevel                   -- '客户信用评级'
	,national_eco_sector           -- '国民经济部门' 
	,fig_oragn_type                -- 金融结构类型代码
	,base_account_no               -- '基本户账号'
	,base_account_bank_name        -- '基本户开户名称'
	,rural_city_flag               -- '农村城市标志'
	,frst_loan_date                -- '首次建立信贷关系日期'
	,is_core_cust                  -- '是否核心客户 是-Y，否-N' 
  
)
---核心
SELECT  
     from_unixtime(unix_timestamp())                  load_time                    -- '数据加载时间'
    ,a.cust_no                  -- '核心客户号'
	,MAX(CASE WHEN  a.rn1 = 1  THEN a.cust_name END )   cust_name                     -- '客户名称'
	,a.branch                        -- '开户行'
	,MAX(CASE WHEN  a.rn2 = 1 THEN a.industry END ) industry                       -- '客户所属行业'
	,MAX(CASE WHEN  a.sys_src = 'credit' THEN a.corp_investor END )    corp_investor                 -- '企业所有制形式'
	,MAX(CASE WHEN  a.rn1 = 1  THEN a.credit_no END )  credit_no                     -- '统一社会信用代码'
	,MAX(CASE WHEN  a.sys_src = 'sym'  THEN a.core_cust_type END )  core_cust_type                -- '核心客户类型'
	,MAX(CASE WHEN  a.sys_src = 'credit' THEN a.cust_type END ) cust_type                     -- '企业性质 
	,MAX(CASE WHEN  a.rn1 = 1  THEN a.inout_flag END )  inout_flag                    -- '境内境外标志:I-境内O-境外'
	,MAX(CASE WHEN  a.rn2 = 1  THEN a.corp_size END )  corp_size                     -- '企业规模 CS01：大型 CS02：中型 CS03：小型 CS04：微型 CS05：其他（非企业类单位）'
	,MAX(CASE WHEN  a.rn1 = 1  THEN a.nationality END )  nationality                   -- '国籍'
	,MAX(CASE WHEN  a.sys_src = 'credit'  THEN a.fix_tel_no END )  fix_tel_no                    -- '固定电话'
	,MAX(CASE WHEN  a.rn2 = 1  THEN a.phone_no END )  phone_no                      -- '移动电话'
	,MAX(CASE WHEN  a.sys_src = 'credit'  THEN a.is_group_org END )  is_group_org                  -- '是否集团客户'
	,MAX(CASE WHEN  a.sys_src = 'credit'  THEN a.cust_group_no END )  cust_group_no                 -- '所属母公司'
	,MAX(CASE WHEN  a.sys_src = 'credit'  THEN a.stock_percent END )  stock_percent                 -- '持股比率'
	,MAX(CASE WHEN  a.rn2 = 1  THEN a.mostbusiness END )  mostbusiness                  -- '经营范围'
	,MAX(CASE WHEN  a.rn2 = 1  THEN a.emp_num END )  emp_num                       -- '从业人员数'
	,MAX(CASE WHEN  a.sys_src = 'credit'  THEN a.listed_ind END ) listed_ind                    -- '是否上市公司'
	,null listed_addr                   -- '上市地'
	,null listed_stock_cd               -- '上市公司股票代码'
	,null listed_country_cd             -- '上市国别'
	,null business_status               -- '经营状态'
	,MAX(CASE WHEN  a.sys_src = 'credit'  THEN a.is_relation_flag END )   is_relation_flag              -- '是否关联方'
	,MAX(CASE WHEN  a.sys_src = 'credit'  THEN a.cust_lev_tot END )   cust_lev_tot                  -- '客户信用级别总等级数'
	,MAX(CASE WHEN  a.sys_src = 'credit'  THEN a.creditlevel END )   creditlevel                   -- '客户信用评级'
	,null national_eco_sector           -- '国民经济部门' 
	,null fig_oragn_type                -- 金融结构类型代码
	,MAX(CASE WHEN  a.sys_src = 'credit'  THEN a.base_account_no END )   base_account_no               -- '基本户账号'
	,MAX(CASE WHEN  a.sys_src = 'credit'  THEN a.base_account_bank_name END )  base_account_bank_name        -- '基本户开户名称'
	,null  rural_city_flag               -- '农村城市标志'
	,MAX(CASE WHEN  a.sys_src = 'credit'  THEN a.frst_loan_date END )  frst_loan_date                -- '首次建立信贷关系日期'
	,   is_core_cust                  -- '是否核心客户 是-Y，否-N'  
FROM(
    SELECT   t.*
          ,	ROW_NUMBER() OVER(PARTITION BY t.cust_no ORDER BY t.sys_src DESC)  rn1  ---先核心 后 信贷
    	  , ROW_NUMBER() OVER(PARTITION BY t.cust_no ORDER BY t.sys_src ASC)   rn2   ---先信贷 后 核心
     FROM  edw.dwd_cust_corp_basic_info_sys t
     WHERE    data_date = '${hivevar:load_dat}'
  ) a 
	GROUP BY  a.cust_no , a.branch  ,a.is_core_cust  
; 


--输出加工完成事件
INSERT OVERWRITE  DIRECTORY '/user/etl/ctl/edw/cust/OK/${hivevar:load_dat}/dwd_cust_corp_basic_info' SELECT '';

--日志记录
INSERT INTO pdm.job_log_detail (data_date,tab_title,tab_name,job_step,job_time,job_info)
SELECT '${hivevar:load_dat}','edw','dwd_cust_corp_basic_info','99',current_timestamp(),'END';
