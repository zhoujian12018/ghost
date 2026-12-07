-- 目 标 表: [edw.dwd_cust_corp_basic_info_sys][对公客户基础信息表(分系统)]
-- 源 表 名: 
--           [std.sp_sym_fm_client_f][核心客户信息]
--           [std.sp_fm_client_document_f][核心客户证件信息表]
--           [std.sp_sym_fm_client_contact_tbl_f][核心客户联系信息]
--           [std.sp_sym_fm_client_contacts_f][核心对公客户信息表] 
--           [std.sp_cms_customer_info_f][信贷客户信息表]
--           [std.sp_cms_ent_info_f ][信贷企业客户信息]
--           [std.sp_fmals_customer_address_a][客户地址信息] 
--           [cdm.t_ag_credit_business_duebill][信贷借据信息表]
--           [edw.dim_code_mpg_lib ][数仓码值映射表]
-- 源表码值：
-- 加载策略: [01] (注,00:其他 01:覆盖,02:更新,03:追加,04:拉链)
-- 运行周期: [1] (注, 1:天,2:星期,3:旬,4:月,5:季,6:半年,7:年，00:其他)
-- 保留策略：3月 (1天, 5天, 10天 , 1月, 3月, 6月, 12月, 18月, 24月)  
-- 脚本功能: 对公客户基础信息表(分系统)
-- 创建时间: 2021-11-16
-- 文 件 名: dwd_cust_corp_basic_info_sys.hql
-- 作    者: weiyuanling
-- 修改记录: 
 
--日志记录
INSERT INTO pdm.job_log_detail (data_date,tab_title,tab_name,job_step,job_time,job_info)
SELECT '${hivevar:load_dat}','edw','dwd_cust_corp_basic_info_sys','00',current_timestamp(),'start';

-- 删除当日数据
ALTER TABLE edw.dwd_cust_corp_basic_info_sys DROP IF EXISTS PARTITION (data_date = '${hivevar:load_dat}');


-- 插入数据
 


INSERT INTO edw.dwd_cust_corp_basic_info_sys PARTITION (data_date = '${hivevar:load_dat}')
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
	,fig_oragn_type                -- '金融结构类型代码'
	,base_account_no               -- '基本户账号'
	,base_account_bank_name        -- '基本户开户名称'
	,rural_city_flag               -- '农村城市标志'
	,frst_loan_date                -- '首次建立信贷关系日期'
	,is_core_cust                  -- '是否核心客户 是-Y，否-N'
	,orig_cust_no                  -- '原系统客户号'
	,create_date                   -- '创建日期'
	,update_date                   -- '更改日期'
	,sys_src                       -- '系统标识'
  
)
---核心
SELECT  from_unixtime(unix_timestamp())                  load_time            --数据加载时间
       ,t1.client_no         cust_no                  -- '核心客户号'
	   ,t1.ch_client_name    cust_name                     -- '客户名称'
	   ,t1.ctrl_branch       branch                        -- '开户行'
	   ,t1.industry                 industry                      -- '客户所属行业'
	   ,null               corp_investor                 -- '企业所有制形式'
	   ,t2.document_id     credit_no                     -- '统一社会信用代码'
	   ,t1.client_type     core_cust_type                -- '核心客户类型'
	   ,t1.major_category  cust_type                     -- '企业性质01--法人企业 、02--非法人企业、03、个体工商户、04--事业单位、05--社会团体、06--党政机关、07--金融机构
	   ,t1.inland_offshore                inout_flag                    -- '境内境外标志:I-境内O-境外'
	   ,NVL(t5.scope,t1.client_scope)               corp_size         -- '企业规模 CS01：大型 CS02：中型 CS03：小型 CS04：微型 CS05：其他（非企业类单位）'    t1.client_scope 
	   ,t1.origin_place                nationality                   -- '国籍'
	   ,CASE WHEN t3.contact_id LIKE '0%' OR LENGTH(t3.contact_id) < 11  THEN t3.contact_id END      fix_tel_no                    -- '固定电话'
	   ,CASE WHEN TRIM(NVL(t4.mobile_no,'')) ='' 
	         THEN CASE WHEN t3.contact_id NOT LIKE '0%' AND LENGTH(t3.contact_id) = 11  THEN t3.contact_id END 
             ELSE t4.mobile_no
	         END  phone_no                      -- '移动电话'
	   ,null    is_group_org                  -- '是否集团客户'
	   ,null    cust_group_no                 -- '所属母公司'
	   ,null    stock_percent                 -- '持股比率'
	   ,NVL(t1.bus_scope,t1.business_scope) mostbusiness                  -- '经营范围'
	   ,t1.emp_num        emp_num                       -- '从业人员数'
	   ,null    listed_ind                    -- '是否上市公司'
	   ,null    listed_addr                   -- '上市地'
	   ,null    listed_stock_cd               -- '上市公司股票代码'
	   ,null    listed_country_cd             -- '上市国别'
	   ,null    business_status               -- '经营状态'
	   ,null    is_relation_flag              -- '是否关联方'
	   ,null    cust_lev_tot                  -- '客户信用级别总等级数'
	   ,null    creditlevel                   -- '客户信用评级'
	   ,null    national_eco_sector           -- '国民经济部门'
	   ,null    fig_oragn_type                -- '金融结构类型代码'
	   ,null    base_account_no               -- '基本户账号'
	   ,null    base_account_bank_name        -- '基本户开户名称'
	   ,null    rural_city_flag               -- '农村城市标志'
	   ,null    frst_loan_date                -- '首次建立信贷关系日期'
	   ,'Y' is_core_cust                  -- '是否核心客户 是-Y，否-N'
	   ,t1.client_no   orig_cust_no                  -- '原系统客户号'
	   ,from_unixtime(unix_timestamp(t1.creation_date,'yyyymmdd'),'yyyy-mm-dd')   create_date                   -- '创建日期'
	   ,from_unixtime(unix_timestamp(t1.creation_date,'yyyymmdd'),'yyyy-mm-dd')   update_date                   -- '更改日期'
	   ,'sym'  sys_src                       -- '系统标识'
 FROM std.sp_sym_fm_client_f t1
 LEFT JOIN (SELECT *
             FROM  std.sp_fm_client_document_f 
			 WHERE  document_type = '252'  --统一社会信用代码
			 ) t2  --客户证件信息表
	ON t1.client_no = t2.client_no
 LEFT JOIN std.sp_sym_fm_client_contact_tbl_f  t3   -- 客户联系信息表	
	ON t3.client_no  = t2.client_no
   AND t3.pref_flag = 'Y'
 LEFT JOIN (
    SELECT a.client_no,NVL(a.mobile_number,a.phone_number)  AS mobile_no
     FROM std.sp_sym_fm_client_contacts_f a --客户联系人信息表
     JOIN (SELECT client_no,MIN(contacts_type) AS contacts_type 
           FROM std.sp_sym_fm_client_contacts_f GROUP BY client_no)b 
       
       ON a.client_no = b.client_no AND  a.contacts_type = b.contacts_type
  
 ) t4  
   ON t4.client_no = t1.client_no
 LEFT JOIN ( SELECT  sys_code_value , dwh_code_value  scope  
               FROM edw.dim_code_mpg_lib 
			   WHERE sys_mark = 'sym'  
			   AND abtr_type = 'Scope'
		  ) t5 --企业规模码值转换
   ON  t1.client_scope  = t5.sys_code_value 	   
   
   
 WHERE  t1.client_type NOT IN ('100') ---剔掉个人
 
 UNION ALL  
 --信贷
 SELECT
   FROM_unixtime(unix_timestamp())  load_time
   ,CASE WHEN TRIM(NVL(t1.mfcustomerid,'')) = ''  THEN t1.customerid 
         ELSE t1.mfcustomerid
          END		       cust_no                  -- '核心客户号'
	,t1.customername       cust_name                     -- '客户名称'
	,'800001'              branch                        -- '开户行'
	,t2.industrytype       industry                      -- '客户所属行业'
	,t2.orgownershiptype   corp_investor                 -- '企业所有制形式'  110-国有控股 120-集体控股 170-私人控股 200-港澳台商控股企业 300-外商控股企业
	,CASE WHEN t1.certtype = 'Ent04'  THEN t1.certid  END  credit_no                     -- '统一社会信用代码'
	,null                  core_cust_type                -- '核心客户类型'
	,t2.orgnature          cust_type                     -- '企业性质01--法人企业 、02--非法人企业、03、个体工商户、04--事业单位、05--社会团体、06--党政机关、07--金融机构
	,CASE WHEN t3.country = 'CHN' THEN 'I' ELSE 'O'  END  inout_flag                    -- '境内境外标志:I-境内O-境外'
	,NVL(t5.scope ,t2.scope)              corp_size                     -- '企业规模 t2.scope   CS01：大型 CS02：中型 CS03：小型 CS04：微型 CS05：其他（非企业类单位）'
	,t3.country             nationality                   -- '国籍'
	,t2.relativetype        fix_tel_no                    -- '固定电话'
	,t2.officetel            phone_no                      -- '移动电话'
	,CASE WHEN  t1.belonggroupid IS NOT NULL  THEN  'Y'  ELSE 'N'  END  is_group_org                  -- '是否集团客户'
	,null                  cust_group_no                 -- '所属母公司'
	,t6.investmentprop     stock_percent                 -- '持股比率'
	,t2.mostbusiness       mostbusiness                  -- '经营范围'
	,t2.employeenumber      emp_num                       -- '从业人员数'
	,CASE WHEN t2.listingcorpornot ='2' OR listingcorpornot IS NULL   THEN  'N'  ELSE 'Y'  END  listed_ind                    -- '是否上市公司'
	,null               listed_addr                   -- '上市地'
	,null               listed_stock_cd               -- '上市公司股票代码'
	,null               listed_country_cd             -- '上市国别'
	,null               business_status               -- '经营状态'
	,CASE WHEN  TRIM(NVL(t1.belonggroupid,'')) <> '' THEN 'Y' ELSE 'N'  END     is_relation_flag              -- '是否关联方'
	,'10'               cust_lev_tot                  -- '客户信用级别总等级数'
	,t2.creditlevel     creditlevel                   -- '客户信用评级'
	,null               national_eco_sector           -- '国民经济部门'
	,null    fig_oragn_type                -- '金融结构类型代码'
	,t2.basicaccount     base_account_no               -- '基本户账号'
	,t2.basicbank        base_account_bank_name        -- '基本户开户名称'
	,null                rural_city_flag               -- '农村城市标志'
	,regexp_replace(t4.putoutdate,'/','-')       frst_loan_date                -- '首次建立信贷关系日期'
	,CASE WHEN   TRIM(NVL(t1.mfcustomerid,'')) <> ''  THEN 'Y' ELSE 'N'  END   is_core_cust                  -- '是否核心客户 是-Y，否-N'
	,t1.customerid        orig_cust_no                  -- '原系统客户号'
	,t2.inputdate         create_date                   -- '创建日期'
	,t2.updatedate        update_date                   -- '更改日期'
	,'credit'             sys_src                       -- '系统标识'
 FROM  std.sp_cms_customer_info_f  t1 
 JOIN  std.sp_cms_ent_info_f  t2 
  ON    t1.customerid =t2.customerid 
 LEFT JOIN (SELECT addr1.*,ROW_NUMBER() OVER(PARTITION BY   customerid ORDER BY updatedate DESC ) rn
             FROM  std.sp_fmals_customer_address_a    addr1  --客户地址信息  fmals.customer_address
            WHERE   addtype='010' ) t3
   ON   t3.customerid = t1.customerid
   AND  t3.rn = 1
 LEFT JOIN ( SELECT bd1.* ,ROW_NUMBER() OVER(PARTITION BY  customerid ORDER BY putoutdate ASC) AS rn 
              FROM cdm.t_ag_credit_business_duebill_f bd1 
	       ) t4 
   ON t1.customerid = t4.customerid AND t4.rn = 1
 LEFT JOIN ( SELECT  sys_code_value , dwh_code_value  scope  
               FROM edw.dim_code_mpg_lib 
			   WHERE sys_mark = 'credit'  
			   AND abtr_type = 'Scope'
		  ) t5 --企业规模码值转换
   ON  t2.scope  = t5.sys_code_value 
 LEFT JOIN (SELECT  customerid ,certtype ,certid  ,investmentprop -- 持股比例
                  ,ROW_NUMBER() OVER(PARTITION BY  customerid ORDER BY inputdate ) rn
             FROM   std.sp_fmals_customer_relative_a  
            WHERE  relationship = '5201'   --关联关系  股东
        ) t6
   ON  t6.customerid = t1.customerid
  AND  t6.rn = 1
  
	 
; 


--输出加工完成事件
INSERT OVERWRITE  DIRECTORY '/user/etl/ctl/edw/cust/OK/${hivevar:load_dat}/dwd_cust_corp_basic_info_sys' SELECT '';

--日志记录
INSERT INTO pdm.job_log_detail (data_date,tab_title,tab_name,job_step,job_time,job_info)
SELECT '${hivevar:load_dat}','edw','dwd_cust_corp_basic_info_sys','99',current_timestamp(),'END';
