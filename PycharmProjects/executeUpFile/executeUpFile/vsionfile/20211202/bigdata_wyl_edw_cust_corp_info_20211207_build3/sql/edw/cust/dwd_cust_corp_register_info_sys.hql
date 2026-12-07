-- 目 标 表: [edw.dwd_cust_corp_register_info_sys][对公客户注册信息(分系统)]
-- 源 表 名: 
--           [std.sp_sym_fm_client_f][核心客户信息] 
--           [std.sp_sym_fm_client_contact_tbl_f][核心客户联系信息]
--           [std.sp_sym_fm_client_contacts_f][核心对公客户信息表] 
--           [std.sp_cms_customer_info_f][信贷客户信息表]
--           [std.sp_cms_ent_info_f ][信贷企业客户信息]
--           [std.sp_fmals_customer_address_a][客户地址信息]  
--           [cdm.t_parm_credit_cms_code_library_f][信贷码表]  
-- 源表码值：
-- 加载策略: [01] (注,00:其他 01:覆盖,02:更新,03:追加,04:拉链)
-- 运行周期: [1] (注, 1:天,2:星期,3:旬,4:月,5:季,6:半年,7:年，00:其他)
-- 保留策略：3月 (1天, 5天, 10天 , 1月, 3月, 6月, 12月, 18月, 24月)  
-- 脚本功能: 对公客户注册信息(分系统)
-- 创建时间: 2021-11-16
-- 文 件 名: dwd_cust_corp_register_info_sys.hql
-- 作    者: weiyuanling
-- 修改记录: 
 
--日志记录
INSERT INTO pdm.job_log_detail (data_date,tab_title,tab_name,job_step,job_time,job_info)
SELECT '${hivevar:load_dat}','edw','dwd_cust_corp_register_info_sys','00',current_timestamp(),'start';

-- 删除当日数据
ALTER TABLE edw.dwd_cust_corp_register_info_sys DROP IF EXISTS PARTITION (data_date = '${hivevar:load_dat}');


-- 插入数据
 


INSERT INTO edw.dwd_cust_corp_register_info_sys PARTITION (data_date = '${hivevar:load_dat}')
(
     load_time                     -- '数据加载时间'
    ,cust_no                       -- '客户号'
    ,register_date                 -- '注册日期'
    ,register_ccy                  -- '注册币种'
    ,register_capital_amt          -- '注册金额'
    ,register_area_code            -- '注册行政区划'
    ,register_detail_addr          -- '详细注册地址'
    ,paiclup_capital_amt           -- '实收资本'
    ,paiclup_capital_ccy           -- '实收资本币种'
    ,is_core_cust                  -- '是否核心客户' 
	,orig_cust_no                  -- '原系统客户号'
    ,create_date                   -- '创建日期'
    ,update_date                   -- '更新日期'
    ,sys_src                       -- '系统标识'
  
)
---核心
SELECT  from_unixtime(unix_timestamp())                  load_time            --数据加载时间
       ,t1.client_no         cust_no                  -- '核心客户号'
	  
       ,from_unixtime(unix_timestamp(t1.incor_date ,'yyyymmdd'),'yyyy-mm-dd')         register_date                 -- '注册日期'
       ,t1.capital_ccy       register_ccy                  -- '注册币种'
       ,t1.paid_up_capital   register_capital_amt          -- '注册金额'
       ,t1.client_city       register_area_code            -- '注册行政区划'
       ,t2.address           register_detail_addr          -- '详细注册地址'
       ,null     paiclup_capital_amt           -- '实收资本'
       ,null     paiclup_capital_ccy           -- '实收资本币种'
       ,'Y'     is_core_cust                  -- '是否核心客户'
	   ,t1.client_no    orig_cust_no                  -- '原系统客户号'
       ,from_unixtime(unix_timestamp(t1.creation_date ,'yyyymmdd'),'yyyy-mm-dd')      create_date                   -- '创建日期'
       ,from_unixtime(unix_timestamp(t1.creation_date ,'yyyymmdd'),'yyyy-mm-dd')      update_date                   -- '更新日期' 
       ,'sym'  sys_src                       -- '系统标识'
 FROM std.sp_sym_fm_client_f t1
 LEFT JOIN std.sp_sym_fm_client_contact_tbl_f  t2   -- 客户联系信息表	
	ON t1.client_no = t2.client_no 
   AND t2.pref_flag= 'Y'
   AND t2.contact_type= '06' 
 WHERE  t1.client_type NOT IN ('100') ---剔掉个人
 
 UNION  ALL  
 --信贷
 SELECT
    from_unixtime(unix_timestamp())  load_time
   ,CASE WHEN TRIM(NVL(t1.mfcustomerid,'')) = ''  THEN t1.customerid 
         ElSE t1.mfcustomerid
          END		       cust_no                  -- '核心客户号'
	,t2.setupdate   register_date                 -- '注册日期'
    ,CASE WHEN  TRIM(NVL(t2.rccurrency,'')) = ''  
         THEN 'CNY'  
         ElSE ttt.bankno 
         END   register_ccy                  -- '注册币种'
    ,null           register_capital_amt          -- '注册金额'
    ,t3.city        register_area_code            -- '注册行政区划'
    ,t3.address1    register_detail_addr          -- '详细注册地址'
    ,t2.paiclupcapital   paiclup_capital_amt           -- '实收资本'
    ,'CNY'             paiclup_capital_ccy           -- '实收资本币种'
    ,CASE WHEN   TRIM(NVL(t1.mfcustomerid,'')) <> ''  THEN 'Y' ElSE 'N'  END   is_core_cust                  -- '是否核心客户'
	,t1.customerid    orig_cust_no                  -- '原系统客户号'
    ,t2.inputdate    create_date                   -- '创建日期'
    ,t2.updatedate   update_date                   -- '更新日期'
	,'credit'             sys_src                       -- '系统标识'
 FROM  std.sp_cms_customer_info_f  t1 
 JOIN  std.sp_cms_ent_info_f  t2 
  ON    t1.customerid =t2.customerid 
 LEFT JOIN (SELECT addr1.*,ROW_NUMBER()OVER(PARTITION BY customerid ORDER BY updatedate DESC ) rn
             FROM  std.sp_fmals_customer_address_a    addr1  --客户地址信息  fmals.customer_address
            WHERE   addtype='010' ) t3
   ON   t3.customerid = t1.customerid
   AND  t3.rn = 1
    
 LEFT JOIN (SELECT  itemno , bankno , itemname 
             FROM  cdm.t_parm_credit_cms_code_library_f 
            WHERE codeno = 'Currency' 
			) ttt
  ON  t2.rccurrency = ttt.itemno   
; 


--输出加工完成事件
INSERT OVERWRITE  DIRECTORY '/user/etl/ctl/edw/cust/OK/${hivevar:load_dat}/dwd_cust_corp_register_info_sys' SELECT '';

--日志记录
INSERT INTO pdm.job_log_detail (data_date,tab_title,tab_name,job_step,job_time,job_info)
SELECT '${hivevar:load_dat}','edw','dwd_cust_corp_register_info_sys','99',current_timestamp(),'END';
