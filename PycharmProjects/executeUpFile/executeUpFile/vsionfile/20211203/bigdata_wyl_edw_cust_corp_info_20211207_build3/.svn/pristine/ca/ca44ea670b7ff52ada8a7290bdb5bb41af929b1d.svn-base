-- 目 标 表: [edw.dwd_cust_corp_contacts_info_sys][对公客户联系人信息(分系统)]
-- 源 表 名: 
--           [std.sp_sym_fm_client_f][核心客户信息] 
--           [edw.dim_code_mpg_lib][数仓码值映射表]
--           [std.sp_sym_fm_client_contacts_f][核心对公客户信息表] 
--           [std.sp_cms_customer_info_f][信贷客户信息表]
--           [std.sp_cms_ent_info_f ][信贷企业客户信息]
--           [cdm.t_cst_ind_info_f][信贷个人客户信息] 
--           [std.sp_fmals_customer_cert_a][客户证件信息表]
--           [std.sp_fmals_customer_relative_a][]
--           [std.sp_fmals_beneficiary_info_a][]
-- 源表码值：
-- 加载策略: [01] (注,00:其他 01:覆盖,02:更新,03:追加,04:拉链)
-- 运行周期: [1] (注, 1:天,2:星期,3:旬,4:月,5:季,6:半年,7:年，00:其他)
-- 保留策略：3月 (1天, 5天, 10天 , 1月, 3月, 6月, 12月, 18月, 24月)  
-- 脚本功能: 对公客户联系人信息(分系统)
-- 创建时间: 2021-11-16
-- 文 件 名: dwd_cust_corp_contacts_info_sys.hql
-- 作    者: weiyuanling
-- 修改记录: 
 
--日志记录
INSERT INTO pdm.job_log_detail (data_date,tab_title,tab_name,job_step,job_time,job_info)
SELECT '${hivevar:load_dat}','edw','dwd_cust_corp_contacts_info_sys','00',current_timestamp(),'start';

-- 删除当日数据
ALTER TABLE edw.dwd_cust_corp_contacts_info_sys DROP IF EXISTS PARTITION (data_date = '${hivevar:load_dat}');


-- 插入数据
WITH   tmp_sym_client_contacts_info AS (

  SELECT t1.client_no, t2.contacts_type ,t2.contacts_name , 
      t2.contacts_iden_type 	 -- 联系人证件类型  t2.contacts_iden_type   t5.certtype
    , t2.contacts_iden_num	     -- 联系人证件号码
    , t2.phone_number	         -- 联系人座机
    , t2.mobile_number	         -- 联系人手机
    , t2.post_addr	             -- 联系人地址
    , t2.postcode	             -- 联系人邮编
    , t2.position	             -- 联系人职务
    , t2.fax_num	             -- 联系人传真号码
    , t2.best_con_time	         -- 最佳联系时间
    , t2.iss_date	             -- 签发日期
    , t2.expiry_date	         -- 到期日期
	, CASE WHEN t2.contacts_type ='01' THEN 'fr'   --法人
	       WHEN t2.contacts_type IN ('041','042','043','044','045' ) THEN 'gd'    --股东
		   WHEN t2.contacts_type IN ('051','052','053','054','055' ) THEN 'syr'   --受益人 
		   WHEN t2.contacts_type IN ('04' ) THEN 'cwzg'  --财务主管
		   END one_contacts_type
   FROM std.sp_sym_fm_client_f t1
   JOIN std.sp_sym_fm_client_contacts_f   t2   --  客户联系人信息表
	ON t1.client_no = t2.client_no 
 
 WHERE  t1.client_type NOT IN ('100') ---剔掉个人
   AND  t2.contacts_type IN ('01','041','042','043','044','045','051','052','053','054','055','04')
 

) 
---信贷
, tmp_credit_client_contacts_info AS (
     SELECT  
	     CASE WHEN TRIM(NVL(t1.mfcustomerid,'')) = ''  THEN t1.customerid 
         ELSE t1.mfcustomerid
          END		       cust_no                  -- '客户号'
	   , CASE WHEN t3.relationship = '0100'  THEN  'fr'    -- 法人
              WHEN t3.relationship = '5201'  THEN  'gd'    ---股东
              WHEN t3.relationship = '0109'  THEN  'kzr'   ---实际控制人
              WHEN t3.relationship = '0103'  THEN  'cwzg'  ---财务主管
               END			  contacts_type
	   ,  t3.customername      contacts_name
	   ,  t4.commadd            contacts_addr
	   ,  t4.mobiletelephone   contacts_tel_no
	   ,  t3.certtype    contacts_cert_type
	   ,  t3.certid     contacts_cert_no
	   ,  regexp_replace(t5.idexpiry ,'/','-')    issue_date
	   ,  regexp_replace(t5.regdate  ,'/','-')    issue_due_date
	   ,CASE WHEN   TRIM(NVL(t1.mfcustomerid,'')) <> ''  THEN 'Y' ELSE 'N'  END   is_core_cust 
       , ROW_NUMBER() OVER(PARTITION BY  CASE WHEN TRIM(NVL(t1.mfcustomerid,'')) = ''  THEN t1.customerid  ELSE t1.mfcustomerid  END 
                                      , t3.relationship ORDER BY t3.inputdate 	   ) 	    weight
	   ,t1.customerid
     FROM  std.sp_cms_customer_info_f  t1 
     JOIN  std.sp_cms_ent_info_f  t2 
      ON    t1.customerid =t2.customerid 
     JOIN  std.sp_fmals_customer_relative_a t3 
	  ON   t3.customerid = t1.customerid
	 LEFT JOIN cdm.t_cst_ind_info_f  t4 
	  ON   t4.customerid = t3.relativeid 
     LEFT JOIN (
	        SELECT 
			   customerid , idexpiry ,regdate
			FROM std.sp_fmals_customer_cert_a 
			WHERE certtype = 'Ind01' --身份证
	      ) t5	
      ON  t5.customerid	= t3.relativeid 	  
	WHERE  t3.relationship IN  ( '0100' ,'5201','0109' , '0103' )
	
	UNION ALL
	 SELECT
	    CASE WHEN TRIM(NVL(t1.mfcustomerid,'')) = ''  THEN t1.customerid 
         ELSE t1.mfcustomerid
          END		       cust_no                  -- '客户号'
	   , 'syr'		  contacts_type   --受益人
	   ,  t3.beneficiaryname      contacts_name
	   ,  t3.postaddress            contacts_addr
	   ,  t3.mobilenumber   contacts_tel_no
	   ,  t3.certtype    contacts_cert_type
	   ,  t3.certid     contacts_cert_no
	   ,  regexp_replace(t3.issdate ,'/','-')  issue_date
	   ,  regexp_replace(t3.expirydate ,'/','-')   issue_due_date
	   ,CASE WHEN   TRIM(NVL(t1.mfcustomerid,'')) <> ''  THEN 'Y' ELSE 'N'  END   is_core_cust  
	   , ROW_NUMBER() OVER(PARTITION BY  CASE WHEN TRIM(NVL(t1.mfcustomerid,'')) = ''  THEN t1.customerid  ELSE t1.mfcustomerid  END   ORDER BY t3.inputdate,t3.serialno ) weight
       ,  t1.customerid 	   
	 FROM  std.sp_cms_customer_info_f  t1 
     JOIN  std.sp_cms_ent_info_f  t2 
      ON    t1.customerid =t2.customerid 
     JOIN  std.sp_fmals_beneficiary_info_a t3 
	  ON   t3.relativecustomerid = t2.customerid
	 
	
  
)

INSERT INTO edw.dwd_cust_corp_contacts_info_sys PARTITION (data_date = '${hivevar:load_dat}')
(
     load_time                     -- '数据加载时间'
    ,cust_no                       -- '客户号'
    ,contacts_type                 -- '联系人类型'
    ,contacts_name                 -- '联系人姓名'
    ,contacts_addr                 -- '联系人联系地址'
    ,contacts_tel_no               -- '联系人联系电话'
    ,contacts_cert_type            -- '联系人证件类型'
    ,contacts_cert_no              -- '联系人证件号码'
    ,issue_date                    -- '联系人证件生效日期'
    ,issue_due_date                -- '联系人证件失效日期'
    ,weight                        -- '权重标识'
    ,is_core_cust                  -- '是否核心客户'
	,orig_cust_no                  -- '原系统客户号'
    ,sys_src                       -- '系统标识'
  
)
---核心
SELECT  from_unixtime(unix_timestamp())                  load_time            --数据加载时间
       ,t1.client_no         cust_no                  -- '客户号' 
      ,t1.one_contacts_type                 contacts_type                 -- '联系人类型'
      ,t1.contacts_name                 -- '联系人姓名'
      ,t1.post_addr         contacts_addr                 -- '联系人联系地址'
      ,t1.mobile_number     contacts_tel_no               -- '联系人联系电话'
      ,t1.contacts_iden_type          contacts_cert_type            -- '联系人证件类型'
      ,t1.contacts_iden_num   contacts_cert_no              -- '联系人证件号码'
      ,t1.iss_date            issue_date                    -- '联系人证件生效日期'
      ,t1.expiry_date         issue_due_date                -- '联系人证件失效日期'
      ,ROW_NUMBER() OVER(PARTITION BY  t1.client_no ,t1.one_contacts_type ORDER BY t1.contacts_type asc )                      weight                        -- '权重标识'
      ,'Y'                    is_core_cust                  -- '是否核心客户' 
	  ,t1.client_no         orig_cust_no                  -- '原系统客户号'
       ,'sym'  sys_src                       -- '系统标识'
 FROM tmp_sym_client_contacts_info t1  --fr-法人  'gd'-股东     'syr'-受益人     'cwzg'-财务主管

 
 UNION  ALL  
 --信贷
 SELECT
    from_unixtime(unix_timestamp())  load_time
    ,t1.cust_no                       -- '客户号'
    ,t1.contacts_type                 -- '联系人类型'
    ,t1.contacts_name                 -- '联系人姓名'
    ,t1.contacts_addr                 -- '联系人联系地址'
    ,t1.contacts_tel_no               -- '联系人联系电话'
    ,t1.contacts_cert_type   contacts_cert_type            -- '联系人证件类型'  t1.contacts_cert_type  t5.certtype
    ,t1.contacts_cert_no              -- '联系人证件号码'
    ,t1.issue_date                    -- '联系人证件生效日期'
    ,t1.issue_due_date                -- '联系人证件失效日期'
    ,t1.weight                        -- '权重标识'
    ,t1.is_core_cust                  -- '是否核心客户' 
	,t1.customerid        orig_cust_no                  -- '原系统客户号'              
	,'credit'             sys_src                       -- '系统标识'
 FROM  tmp_credit_client_contacts_info  t1 
 
; 


--输出加工完成事件
INSERT OVERWRITE  DIRECTORY '/user/etl/ctl/edw/cust/OK/${hivevar:load_dat}/dwd_cust_corp_contacts_info_sys' SELECT '';

--日志记录
INSERT INTO pdm.job_log_detail (data_date,tab_title,tab_name,job_step,job_time,job_info)
SELECT '${hivevar:load_dat}','edw','dwd_cust_corp_contacts_info_sys','99',current_timestamp(),'END';
