-- 目 标 表: [edw.dwd_cust_corp_register_info][对公客户注册信息(汇总)]
-- 源 表 名: 
--           [edw.dwd_cust_corp_register_info_sys][对公客户注册信息(分系统)]  
-- 源表码值：
-- 加载策略: [01] (注,00:其他 01:覆盖,02:更新,03:追加,04:拉链)
-- 运行周期: [1] (注, 1:天,2:星期,3:旬,4:月,5:季,6:半年,7:年，00:其他)
-- 保留策略：3月 (1天, 5天, 10天 , 1月, 3月, 6月, 12月, 18月, 24月)  
-- 脚本功能: 对公客户注册信息(汇总)
-- 创建时间: 2021-11-16
-- 文 件 名: dwd_cust_corp_register_info.hql
-- 作    者: weiyuanling
-- 修改记录: 
 
--日志记录
INSERT INTO pdm.job_log_detail (data_date,tab_title,tab_name,job_step,job_time,job_info)
SELECT '${hivevar:load_dat}','edw','dwd_cust_corp_register_info','00',current_timestamp(),'start';

-- 删除当日数据
ALTER TABLE edw.dwd_cust_corp_register_info DROP IF EXISTS PARTITION (data_date = '${hivevar:load_dat}');


-- 插入数据
 


INSERT INTO edw.dwd_cust_corp_register_info PARTITION (data_date = '${hivevar:load_dat}')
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
  
) 

SELECT 
     from_unixtime(unix_timestamp())   load_time                     -- '数据加载时间'
    , a.cust_no                       -- '客户号'
    ,MAX(CASE WHEN a.rn1 = 1 THEN  a.register_date END )  register_date                -- '注册日期'
    ,MAX(CASE WHEN a.rn1 = 1 THEN  a.register_ccy END )  register_ccy                  -- '注册币种'
    ,MAX(CASE WHEN a.rn1 = 1 THEN  a.register_capital_amt END )  register_capital_amt          -- '注册金额'
    ,MAX(CASE WHEN a.rn1 = 1 THEN  a.register_area_code END )  register_area_code            -- '注册行政区划'
    ,MAX(CASE WHEN a.rn2 = 1 THEN  a.register_detail_addr END ) register_detail_addr          -- '详细注册地址'
    ,MAX(CASE WHEN a.rn2 = 1 THEN  a.paiclup_capital_amt END )  paiclup_capital_amt           -- '实收资本'
    ,MAX(CASE WHEN a.rn1 = 1 THEN  a.paiclup_capital_ccy END ) paiclup_capital_ccy           -- '实收资本币种'
    ,a.is_core_cust                  -- '是否核心客户' 
FROM ( 
 SELECT  t.* 
	, ROW_NUMBER() OVER(PARTITION BY t.cust_no ORDER BY t.sys_src DESC)  rn1  ---先核心 后 信贷
    , ROW_NUMBER() OVER(PARTITION BY t.cust_no ORDER BY t.sys_src ASC)   rn2   ---先信贷 后 核心
 FROM edw.dwd_cust_corp_register_info_sys	 t 
 WHERE  data_date = '${hivevar:load_dat}' 
    ) a 
 GROUP BY  a.cust_no ,a.is_core_cust 
 
; 


--输出加工完成事件
INSERT OVERWRITE  DIRECTORY '/user/etl/ctl/edw/cust/OK/${hivevar:load_dat}/dwd_cust_corp_register_info' SELECT '';

--日志记录
INSERT INTO pdm.job_log_detail (data_date,tab_title,tab_name,job_step,job_time,job_info)
SELECT '${hivevar:load_dat}','edw','dwd_cust_corp_register_info','99',current_timestamp(),'END';
