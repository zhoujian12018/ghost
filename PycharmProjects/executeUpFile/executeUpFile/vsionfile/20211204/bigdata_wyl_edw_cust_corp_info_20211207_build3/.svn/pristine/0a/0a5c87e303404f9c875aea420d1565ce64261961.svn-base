-- 目 标 表: [edw.dwd_cust_corp_contacts_info][对公客户联系人信息(汇总)]
-- 源 表 名: 
--           [edw.dwd_cust_corp_contacts_info_sys][对公客户联系人信息(汇总)] 
--           [edw.dim_code_mpg_lib ][] 
-- 源表码值：
-- 加载策略: [01] (注,00:其他 01:覆盖,02:更新,03:追加,04:拉链)
-- 运行周期: [1] (注, 1:天,2:星期,3:旬,4:月,5:季,6:半年,7:年，00:其他)
-- 保留策略：3月 (1天, 5天, 10天 , 1月, 3月, 6月, 12月, 18月, 24月)  
-- 脚本功能: 对公客户联系人信息(汇总)
-- 创建时间: 2021-11-16
-- 文 件 名: dwd_cust_corp_contacts_info.hql
-- 作    者: weiyuanling
-- 修改记录: 
 
--日志记录
INSERT INTO pdm.job_log_detail (data_date,tab_title,tab_name,job_step,job_time,job_info)
SELECT '${hivevar:load_dat}','edw','dwd_cust_corp_contacts_info','00',current_timestamp(),'start';

-- 删除当日数据
ALTER TABLE edw.dwd_cust_corp_contacts_info DROP IF EXISTS PARTITION (data_date = '${hivevar:load_dat}');


-- 插入数据 

INSERT INTO edw.dwd_cust_corp_contacts_info PARTITION (data_date = '${hivevar:load_dat}')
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
    ,is_core_cust                  -- '是否核心客户' 
  
) 
SELECT
     a.load_time                     -- '数据加载时间'
    ,a.cust_no                       -- '客户号'
    ,a.contacts_type                 -- '联系人类型'
    ,a.contacts_name                 -- '联系人姓名'
    ,a.contacts_addr                 -- '联系人联系地址'
    ,a.contacts_tel_no               -- '联系人联系电话'
    ,a.contacts_cert_type            -- '联系人证件类型'
    ,a.contacts_cert_no              -- '联系人证件号码'
    ,a.issue_date                    -- '联系人证件生效日期'
    ,a.issue_due_date                -- '联系人证件失效日期' 
    ,a.is_core_cust                  -- '是否核心客户' 
FROM (
SELECT  from_unixtime(unix_timestamp())                  load_time            --数据加载时间 
       ,cust_no                       -- '客户号'
       ,contacts_type                 -- '联系人类型'
       ,contacts_name                 -- '联系人姓名'
       ,contacts_addr                 -- '联系人联系地址'
       ,contacts_tel_no               -- '联系人联系电话'
       ,t5.certtype   contacts_cert_type            -- '联系人证件类型'
       ,contacts_cert_no              -- '联系人证件号码'
       ,issue_date                    -- '联系人证件生效日期'
       ,issue_due_date                -- '联系人证件失效日期' 
       ,is_core_cust                  -- '是否核心客户' 
	   ,ROW_NUMBER() OVER(PARTITION BY  cust_no ,contacts_type ORDER BY sys_src DESC , weight ASC) rn 
 FROM edw.dwd_cust_corp_contacts_info_sys  t  --fr-法人  'gd'-股东     'syr'-受益人     'cwzg'-财务主管
  LEFT JOIN ( SELECT  sys_mark , sys_code_value , dwh_code_value  certtype  
               FROM edw.dim_code_mpg_lib 
			   WHERE sys_mark IN ( 'sym'  ,'credit') 
			   AND abtr_type = 'CertType'
		  ) t5 --证件类型码值转换
   ON  t.contacts_cert_type  = t5.sys_code_value 
   AND t.sys_src  = t5.sys_mark 
 WHERE  data_date = '${hivevar:load_dat}'
  
  ) a WHERE a.rn =1
  
; 


--输出加工完成事件
INSERT OVERWRITE  DIRECTORY '/user/etl/ctl/edw/cust/OK/${hivevar:load_dat}/dwd_cust_corp_contacts_info' SELECT '';

--日志记录
INSERT INTO pdm.job_log_detail (data_date,tab_title,tab_name,job_step,job_time,job_info)
SELECT '${hivevar:load_dat}','edw','dwd_cust_corp_contacts_info','99',current_timestamp(),'end';
