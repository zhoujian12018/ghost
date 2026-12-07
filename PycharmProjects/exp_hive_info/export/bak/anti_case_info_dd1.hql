-- 目 标 表: [adm_rsk.anti_case_info_dd][案件信息]
-- 源 表 名:
--			 [std.sp_risk_anti_case_info_f][案件信息]
-- 源表码值:
-- 加载策略: [01](注,00:其他 01:覆盖,02:更新,03:追加,04:拉链)
-- 运行周期: [1](注, 1:天,2:星期,3:旬,4:月,5:季,6:半年,7:年,00:其他)
-- 脚本功能: 案件信息
-- 创建时间: 2024-04-19
-- 跑批方式: 每天全量
-- 文 件 名: anti_case_info_dd.hql
-- 作    者: chenxiwang
-- 需 求 方：高毓璇,朱少鑫
-- 保留策略：一直保留(1天，5天，10天，1月，3月，6月，12月，18月，24月)
-- 行内负责人: 高毓璇
-- 保障时间: [09:00][10:00]
-- 修改记录:

--日志记录
--SELECT default.workflow_log_insert_to_mysql('${hivevar:load_dat}','adm_rsk','anti_case_info_dd','00','START',data_date) 
--FROM pdm.table_log_info LIMIT 1;

--清空分区
ALTER TABLE adm_rsk.anti_case_info_dd DROP IF EXISTS PARTITION(data_date = '${hivevar:load_dat}');

INSERT INTO adm_rsk.anti_case_info_dd PARTITION(data_date='${hivevar:load_dat}') 
(
	load_time--数据加载时间
	,apply_id--apply_id
	,af_ifincollection_ew--是否通过贷后催收推送
)
SELECT 
	 date_format(current_timestamp(),'yyyy-MM-dd HH:mm:ss') AS load_time--数据加载时间
	,apply_id--apply_id
	,1 AS af_ifincollection_ew--是否通过贷后催收推送
FROM std.sp_risk_anti_case_info_f 
WHERE case_source='COLLECTIONAFTERLOAN'
;


--输出加工完成事件
INSERT OVERWRITE  DIRECTORY '/user/etl/ctl/smart/adm_rsk/OK/${hivevar:load_dat}/anti_case_info_dd' SELECT '';

--日志记录
--SELECT default.workflow_log_insert_to_mysql('${hivevar:load_dat}','adm_rsk','anti_case_info_dd','99','end', data_date) 
--FROM pdm.table_log_info LIMIT 1;