-- 目 标 表: [edw.dwd_cust_corp_cert_info_sys][对公客户证件信息表(分系统)]
-- 源 表 名: 
--           [std.sp_sym_fm_client_f][核心客户信息]
--           [std.sp_fm_client_document_f][核心客户证件信息表] 
--           [std.sp_cms_customer_info_f][信贷客户信息表] 
--           [std.sp_fmals_customer_cert_a][客户证件信息信息]  
-- 源表码值：
-- 加载策略: [01] (注,00:其他 01:覆盖,02:更新,03:追加,04:拉链)
-- 运行周期: [1] (注, 1:天,2:星期,3:旬,4:月,5:季,6:半年,7:年，00:其他)
-- 保留策略：3月 (1天, 5天, 10天 , 1月, 3月, 6月, 12月, 18月, 24月)  
-- 脚本功能: 对公客户证件信息表(分系统)
-- 创建时间: 2021-11-16
-- 文 件 名: dwd_cust_corp_cert_info_sys.hql
-- 作    者: weiyuanling
-- 修改记录: 
 
--日志记录
INSERT INTO pdm.job_log_detail (data_date,tab_title,tab_name,job_step,job_time,job_info)
SELECT '${hivevar:load_dat}','edw','dwd_cust_corp_cert_info_sys','00',current_timestamp(),'start';

-- 删除当日数据
ALTER TABLE edw.dwd_cust_corp_cert_info_sys DROP IF EXISTS PARTITION (data_date = '${hivevar:load_dat}');


-- 插入数据
 


INSERT INTO edw.dwd_cust_corp_cert_info_sys PARTITION (data_date = '${hivevar:load_dat}')
(
     load_time                     -- '数据加载时间'
   ,cust_no     --'客户号'
   ,cert_type        --'证件类型'
   ,cert_no          --'证件号码'
   ,issue_date       --'证件生效日'
   ,issue_due_date   --'证件到期日'
   ,pref_flag        --'首选证件标识'
   ,is_core_cust     --'是否核心客户'
   ,orig_cust_no       -- '原系统客户号'
   ,update_date      --'更新时间'
   ,sys_src          --'系统标识'
  
)
---核心
SELECT  from_unixtime(unix_timestamp())                  load_time            --数据加载时间
       ,t1.client_no         cust_no                  -- '核心客户号'
	  
       ,t2.document_type     cert_type        --'证件类型'  t2.document_type 
       ,t2.document_id       cert_no          --'证件号码'
       ,from_unixtime(unix_timestamp(t2.iss_date,'yyyymmdd'),'yyyy-mm-dd')        issue_date       --'证件生效日'
       ,from_unixtime(unix_timestamp(t2.expiry_date,'yyyymmdd'),'yyyy-mm-dd')        issue_due_date   --'证件到期日'
       ,CASE WHEN  t2.pref_flag = 'Y'  THEN 'Y' ELSE 'N' END   pref_flag        --'首选证件标识'
       ,'Y'    is_core_cust     --'是否核心客户'
	   ,t1.client_no    orig_cust_no       -- '原系统客户号'
       ,from_unixtime(unix_timestamp(t2.update_date,'yyyymmdd'),'yyyy-mm-dd')   update_date      --'更新时间' 
       ,'sym'  sys_src                       -- '系统标识'
 FROM std.sp_sym_fm_client_f t1
 LEFT JOIN std.sp_fm_client_document_f  t2  --客户证件信息表
	ON t1.client_no = t2.client_no 
 
 WHERE  t1.client_type NOT IN ('100') ---剔掉个人
 
 UNION  ALL  
 --信贷
 SELECT
    from_unixtime(unix_timestamp())  load_time
   ,CASE WHEN TRIM(NVL(t1.mfcustomerid,'')) = ''  THEN t1.customerid 
         ELSE t1.mfcustomerid
          END		       cust_no                  -- '核心客户号'
	,NVL(t2.certtype,t1.certtype )          cert_type        --'证件类型'  t1.certtype
    ,NVL(t2.certid,t1.certid )             cert_no          --'证件号码'
    ,CASE WHEN t1.certtype='Ind01' THEN regexp_replace(t2.idexpiry,'/','-') END issue_date       --'证件生效日'
    ,CASE WHEN t1.certtype='Ind01' THEN regexp_replace(t2.regdate,'/','-')   END       issue_due_date   --'证件到期日'
    ,CASE WHEN  t2.mainflag='1' THEN 'Y' ELSE 'N' END   pref_flag        --'首选证件标识'
    ,CASE WHEN   TRIM(NVL(t1.mfcustomerid,'')) <> ''  THEN 'Y' ELSE 'N'  END   is_core_cust     --'是否核心客户'
	,t1.customerid  orig_cust_no       -- '原系统客户号'
    ,regexp_replace(t1.inputdate,'/','-')  update_date      --'更新时间' 
	,'credit'             sys_src                       -- '系统标识'
 FROM  std.sp_cms_customer_info_f  t1 
 JOIN  std.sp_cms_ent_info_f  t3 
  ON    t1.customerid =t3.customerid 
 LEFT JOIN  std.sp_fmals_customer_cert_a  t2 
  ON    t1.customerid =t2.customerid  

	 
; 


--输出加工完成事件
INSERT OVERWRITE  DIRECTORY '/user/etl/ctl/edw/cust/OK/${hivevar:load_dat}/dwd_cust_corp_cert_info_sys' SELECT '';

--日志记录
INSERT INTO pdm.job_log_detail (data_date,tab_title,tab_name,job_step,job_time,job_info)
SELECT '${hivevar:load_dat}','edw','dwd_cust_corp_cert_info_sys','99',current_timestamp(),'END';
