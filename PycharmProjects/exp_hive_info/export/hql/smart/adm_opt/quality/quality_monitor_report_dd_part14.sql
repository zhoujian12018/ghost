-- 目 标 表:
--           [adm_opt.quality_monitor_report_dd][质量监控报表]
-- 源 表 名:
--           [edw.dws_gl_data_dd][科目余额表]
--           [edw.dws_bill_index_dd][票据统计指标]
--           [edw.dws_loan_debit_index_dd][贷款借据统计指标]
--           [edw.dws_mid_acct_index_dd][中间业务统计指标]
--           [edw.dws_out_acct_index_dd][表外业务统计指标]
--           [edw.dws_rb_save_acct_index_dd][存款统计指标]
--           [edw.dws_trade_finc_index_dd][贸易融资统计指标]
--           [edw.dwd_agt_fund_bondsdeal_info_dd][债券投资余额信息]
--           [edw.dwd_agt_fund_deposit_info_dd][同业存款余额信息]
--           [edw.dwd_agt_fund_loan_info_dd][同业借贷余额信息]
--           [edw.dwd_agt_fund_security_info_dd][债券基本信息表]
--           [edw.dwd_pty_fund_client_info_dd][同业客户基础信息]
-- 源表码值：
-- 加载策略: [01] (注,00:其他 01:覆盖,02:更新,03:追加,04:拉链)
-- 保留策略：30天 (1天,5天,10天,1月,3月,6月,12月,18月,24月)
-- 运行周期: [1] (注, 1:天,2:星期,3:旬,4:月,5:季,6:半年,7:年,00:其他)
-- 脚本功能: 源表数据抽数加工至目标表
-- 创建时间: 2024-09-24
-- 保障时间: [07:30][08:00][][]
-- 行内负责人: 李丹妮
-- 文 件 名: quality_monitor_report_dd_part14.sql
-- 作    者: chenxiwang
-- 需 求 方: 模型
-- 修改记录:
-- ----------------------------------------------------------------------------


-- 清空
ALTER TABLE adm_opt.quality_monitor_report_dd DROP IF EXISTS PARTITION(data_date = '${hivevar:load_dat}',partition_flag='part14');
ALTER TABLE adm_opt.quality_monitor_report_dd ADD IF NOT EXISTS PARTITION(data_date = '${hivevar:load_dat}',partition_flag='part14');


-- 成本分摊_dws_gl_data_dd_科目余额表唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part14_temp_0001;
CREATE TABLE adm_opt.quality_monitor_report_dd_part14_temp_0001 AS
SELECT COUNT(1) AS cnt FROM(SELECT subject_code FROM edw.dws_gl_data_dd WHERE data_date = '${hivevar:load_dat}' GROUP BY subject_code,subject_name,branch HAVING COUNT(subject_code) > 1) tt
;

-- 成本分摊_dws_bill_index_dd_票据统计指标表唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part14_temp_0002;
CREATE TABLE adm_opt.quality_monitor_report_dd_part14_temp_0002 AS
SELECT COUNT(1) AS cnt FROM(SELECT trans_no FROM edw.dws_bill_index_dd WHERE data_date = '${hivevar:load_dat}' GROUP BY trans_no HAVING COUNT(trans_no) > 1) tt
;

-- 成本分摊_dws_loan_debit_index_dd_贷款统计指标表唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part14_temp_0003;
CREATE TABLE adm_opt.quality_monitor_report_dd_part14_temp_0003 AS
SELECT COUNT(1) AS cnt FROM(SELECT bill_no FROM edw.dws_loan_debit_index_dd WHERE data_date = '${hivevar:load_dat}' GROUP BY bill_no HAVING COUNT(bill_no) > 1) tt
;

-- 成本分摊_dws_mid_acct_index_dd_中间业务统计指标唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part14_temp_0004;
CREATE TABLE adm_opt.quality_monitor_report_dd_part14_temp_0004 AS
SELECT COUNT(1) AS cnt FROM(SELECT order_no FROM edw.dws_mid_acct_index_dd WHERE data_date = '${hivevar:load_dat}' GROUP BY order_no HAVING COUNT(order_no) > 1) tt
;

-- 成本分摊_dws_out_acct_index_dd_表外业务统计指标唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part14_temp_0005;
CREATE TABLE adm_opt.quality_monitor_report_dd_part14_temp_0005 AS
SELECT COUNT(1) cnt FROM(SELECT bill_no FROM edw.dws_out_acct_index_dd WHERE data_date = '${hivevar:load_dat}' GROUP BY bill_no HAVING COUNT(bill_no) > 1) tt
;

-- 成本分摊_dws_rb_save_acct_index_dd_存款统计指标唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part14_temp_0006;
CREATE TABLE adm_opt.quality_monitor_report_dd_part14_temp_0006 AS
SELECT COUNT(1) cnt FROM( SELECT account_key FROM edw.dws_rb_save_acct_index_dd WHERE data_date = '${hivevar:load_dat}' GROUP BY account_key HAVING COUNT(account_key) > 1) tt
;

-- 成本分摊_dws_trade_finc_index_dd_贸易融资统计指标唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part14_temp_0007;
CREATE TABLE adm_opt.quality_monitor_report_dd_part14_temp_0007 AS
SELECT COUNT(1) cnt FROM( SELECT bill_no FROM edw.dws_trade_finc_index_dd WHERE data_date = '${hivevar:load_dat}' GROUP BY bill_no HAVING COUNT(bill_no) > 1) tt
;

-- 成本分摊_dwd_agt_fund_bondsdeal_info_dd_债券投资余额信息表唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part14_temp_0008;
CREATE TABLE adm_opt.quality_monitor_report_dd_part14_temp_0008 AS
SELECT COUNT(1) cnt FROM(SELECT minorassetcode FROM edw.dwd_agt_fund_bondsdeal_info_dd WHERE data_date = '${hivevar:load_dat}' GROUP BY minorassetcode HAVING COUNT(minorassetcode) > 1) tt
;

-- 成本分摊_dwd_agt_fund_deposit_info_dd_同业存款余额信息表唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part14_temp_0009;
CREATE TABLE adm_opt.quality_monitor_report_dd_part14_temp_0009 AS
SELECT COUNT(1) cnt FROM(SELECT acct_no FROM edw.dwd_agt_fund_deposit_info_dd WHERE data_date = '${hivevar:load_dat}' GROUP BY acct_no HAVING COUNT(acct_no) > 1) tt
;

-- 成本分摊_dwd_agt_fund_loan_info_dd_同业借贷余额信息表唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part14_temp_0010;
CREATE TABLE adm_opt.quality_monitor_report_dd_part14_temp_0010 AS
SELECT COUNT(1) cnt FROM(SELECT minorassetcode FROM edw.dwd_agt_fund_loan_info_dd WHERE data_date = '${hivevar:load_dat}' GROUP BY minorassetcode HAVING COUNT(minorassetcode) > 1) tt
;

-- 成本分摊_dwd_agt_fund_security_info_dd_债券基本信息表唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part14_temp_0011;
CREATE TABLE adm_opt.quality_monitor_report_dd_part14_temp_0011 AS
SELECT COUNT(1) cnt FROM(SELECT asset_code FROM edw.dwd_agt_fund_security_info_dd WHERE data_date = '${hivevar:load_dat}' GROUP BY asset_code HAVING COUNT(asset_code) > 1) tt
;

-- 成本分摊_dwd_pty_fund_client_info_dd_同业客户基础信息表唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part14_temp_0012;
CREATE TABLE adm_opt.quality_monitor_report_dd_part14_temp_0012 AS
SELECT COUNT(1) cnt FROM(SELECT client_no FROM edw.dwd_pty_fund_client_info_dd WHERE data_date = '${hivevar:load_dat}' GROUP BY client_no HAVING COUNT(client_no) > 1) tt
;

-- 成本分摊_dws_trade_finc_index_dd_贸易融资统计表五级分类校验
DROP TABLE adm_opt.quality_monitor_report_dd_part14_temp_0013;
CREATE TABLE adm_opt.quality_monitor_report_dd_part14_temp_0013 AS
SELECT COUNT(1) cnt FROM edw.dws_trade_finc_index_dd WHERE data_date = '${hivevar:load_dat}' AND class_five NOT IN ('正常','关注','次级','可疑','损失')
;

-- 成本分摊_dws_trade_finc_index_dd_贸易融资统计表主要担保方式校验
DROP TABLE adm_opt.quality_monitor_report_dd_part14_temp_0014;
CREATE TABLE adm_opt.quality_monitor_report_dd_part14_temp_0014 AS
SELECT COUNT(1) cnt FROM edw.dws_trade_finc_index_dd WHERE data_date = '${hivevar:load_dat}' AND main_gura_type NOT IN ('质押','抵押','保证','信用','组合','其它')
;

-- 成本分摊_dws_agt_gl_data_dd_科目余额表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part14_temp_0015;
CREATE TABLE adm_opt.quality_monitor_report_dd_part14_temp_0015 AS
SELECT COUNT(1) AS cnt FROM edw.dws_gl_data_dd WHERE data_date = '${hivevar:load_dat}'
;

-- 成本分摊_dws_bill_index_dd_票据统计指标表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part14_temp_0016;
CREATE TABLE adm_opt.quality_monitor_report_dd_part14_temp_0016 AS
SELECT COUNT(1) AS cnt FROM edw.dws_bill_index_dd WHERE data_date = '${hivevar:load_dat}'
;

-- 成本分摊_dws_rb_save_acct_index_dd_存款统计指标表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part14_temp_0017;
CREATE TABLE adm_opt.quality_monitor_report_dd_part14_temp_0017 AS
SELECT COUNT(1) AS cnt FROM edw.dws_rb_save_acct_index_dd WHERE data_date = '${hivevar:load_dat}'
;

-- 成本分摊_dws_loan_debit_index_dd_贷款统计指标表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part14_temp_0018;
CREATE TABLE adm_opt.quality_monitor_report_dd_part14_temp_0018 AS
SELECT COUNT(1) AS cnt FROM edw.dws_loan_debit_index_dd WHERE data_date = '${hivevar:load_dat}'
;

-- 成本分摊_dws_mid_acct_index_dd_中间业务统计指标非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part14_temp_0019;
CREATE TABLE adm_opt.quality_monitor_report_dd_part14_temp_0019 AS
SELECT COUNT(1) AS cnt FROM edw.dws_mid_acct_index_dd WHERE data_date = '${hivevar:load_dat}'
;

-- 成本分摊_dws_out_acct_index_dd_表外业务统计指标非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part14_temp_0020;
CREATE TABLE adm_opt.quality_monitor_report_dd_part14_temp_0020 AS
SELECT COUNT(1) AS cnt FROM edw.dws_out_acct_index_dd WHERE data_date = '${hivevar:load_dat}'
;

-- 成本分摊_dws_trade_finc_index_dd_贸易融资统计指标非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part14_temp_0021;
CREATE TABLE adm_opt.quality_monitor_report_dd_part14_temp_0021 AS
SELECT COUNT(1) AS cnt FROM edw.dws_trade_finc_index_dd WHERE data_date = '${hivevar:load_dat}'
;

-- 成本分摊_dwd_agt_fund_bondsdeal_info_dd_债券投资余额信息表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part14_temp_0022;
CREATE TABLE adm_opt.quality_monitor_report_dd_part14_temp_0022 AS
SELECT COUNT(1) AS cnt FROM edw.dwd_agt_fund_bondsdeal_info_dd WHERE data_date = '${hivevar:load_dat}'
;

-- 成本分摊_dwd_agt_fund_deposit_info_dd_同业存款余额信息表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part14_temp_0023;
CREATE TABLE adm_opt.quality_monitor_report_dd_part14_temp_0023 AS
SELECT COUNT(1) AS cnt FROM edw.dwd_agt_fund_deposit_info_dd WHERE data_date = '${hivevar:load_dat}'
;

-- 成本分摊_dwd_agt_fund_loan_info_dd_同业借贷余额信息表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part14_temp_0024;
CREATE TABLE adm_opt.quality_monitor_report_dd_part14_temp_0024 AS
SELECT COUNT(1) AS cnt FROM edw.dwd_agt_fund_loan_info_dd WHERE data_date = '${hivevar:load_dat}'
;

-- 成本分摊_dwd_agt_fund_security_info_dd_债券基本信息表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part14_temp_0025;
CREATE TABLE adm_opt.quality_monitor_report_dd_part14_temp_0025 AS
SELECT COUNT(1) AS cnt FROM edw.dwd_agt_fund_security_info_dd WHERE data_date = '${hivevar:load_dat}'
;

-- 成本分摊_dwd_pty_fund_client_info_dd_同业客户基础信息表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part14_temp_0026;
CREATE TABLE adm_opt.quality_monitor_report_dd_part14_temp_0026 AS
SELECT COUNT(1) AS cnt FROM edw.dwd_pty_fund_client_info_dd WHERE data_date = '${hivevar:load_dat}'
;

-- 成本分摊_dwd_pty_fund_client_info_dd_同业客户基础信息表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part14_temp_0027;
CREATE TABLE adm_opt.quality_monitor_report_dd_part14_temp_0027 AS
SELECT COUNT(1) AS cnt FROM (SELECT gl_code,SUM(loan_cptl_bal) AS balance FROM edw.dws_bill_index_dd WHERE data_date = '${hivevar:load_dat}' GROUP BY gl_code) t1 JOIN (SELECT subject_code,subject_name,ABS(SUM(balance)) AS balance FROM edw.dws_gl_data_dd WHERE data_date = '${hivevar:load_dat}' GROUP BY subject_code,subject_name) t2 ON t1.gl_code = t2.subject_code WHERE t1.balance <> t2.balance
;

INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part14')
(
    load_time          -- '数据加载时间'
   ,rule_name          -- '规则名称'
   ,rule_dscr          -- '规则描述'
   ,rule_belong        -- '规则归属'
   ,rule_db1           -- '规则库名1（主体）'
   ,rule_db2           -- '规则库名2'
   ,rule_db3           -- '规则库名3'
   ,rule_table         -- '规则表名'
   ,check_type         -- '校验类型'
   ,rule_type          -- '规则类型'
   ,rule_content       -- '规则内容'
   ,contrast_type      -- '对比关系'
   ,contrast_value     -- '对比值'
   ,rule_status        -- '规则状态'
   ,rule_level         -- '规则等级'
   ,strong_weak        -- '强弱规则'
   ,alarm_content      -- '告警内容'
   ,alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,notice_type        -- '通知类型'
   ,related_fields     -- '涉及字段'
   ,monitor_objects    -- '监控对象'
   ,director           -- '负责人'
)
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'成本分摊_dws_gl_data_dd_科目余额表唯一性校验' AS rule_name          -- '规则名称'
   ,'科目余额表科目代码+科目名称+机构号联合主键是否重复' AS rule_dscr          -- '规则描述'
   ,'公共模型' AS rule_belong        -- '规则归属'
   ,'edw' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'edw.dws_gl_data_dd' AS rule_table         -- '规则表名'
   ,'表级基础校验' AS check_type         -- '校验类型'
   ,'单sql校验' AS rule_type          -- '规则类型'
   ,"SELECT COUNT(1) AS cnt FROM(SELECT subject_code FROM edw.dws_gl_data_dd WHERE data_date = '${hivevar:load_dat}' GROUP BY subject_code,subject_name,branch HAVING COUNT(subject_code) > 1) tt" AS rule_content       -- '规则内容'
   ,'>' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   ,CASE WHEN cnt > 0 THEN '成本分摊_科目余额表主键重复' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'ALL' AS related_fields     -- '涉及字段'
   ,'表级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part14_temp_0001 t1

UNION ALL

SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'成本分摊_dws_bill_index_dd_票据统计指标表唯一性校验' AS rule_name          -- '规则名称'
   ,'票据统计指标trans_no主键是否重复' AS rule_dscr          -- '规则描述'
   ,'公共模型' AS rule_belong        -- '规则归属'
   ,'edw' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'edw.dws_bill_index_dd' AS rule_table         -- '规则表名'
   ,'表级基础校验' AS check_type         -- '校验类型'
   ,'单sql校验' AS rule_type          -- '规则类型'
   ,"SELECT COUNT(1) AS cnt FROM( SELECT trans_no FROM edw.dws_bill_index_dd WHERE data_date = '${hivevar:load_dat}' GROUP BY trans_no HAVING COUNT(trans_no) > 1) tt" AS rule_content       -- '规则内容'
   ,'>' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   ,CASE WHEN cnt > 0 THEN '成本分摊_票据统计指标表主键重复' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'ALL' AS related_fields     -- '涉及字段'
   ,'表级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part14_temp_0002 t1

UNION ALL

SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'成本分摊_dws_loan_debit_index_dd_贷款统计指标表唯一性校验' AS rule_name          -- '规则名称'
   ,'贷款统计指标bill_no主键是否重复' AS rule_dscr          -- '规则描述'
   ,'公共模型' AS rule_belong        -- '规则归属'
   ,'edw' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'edw.dws_loan_debit_index_dd' AS rule_table         -- '规则表名'
   ,'表级基础校验' AS check_type         -- '校验类型'
   ,'单sql校验' AS rule_type          -- '规则类型'
   ,"SELECT COUNT(1) AS cnt FROM( SELECT bill_no FROM edw.dws_loan_debit_index_dd WHERE data_date = '${hivevar:load_dat}' GROUP BY bill_no HAVING COUNT(bill_no) > 1) tt" AS rule_content       -- '规则内容'
   ,'>' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   ,CASE WHEN cnt > 0 THEN '成本分摊_贷款统计指标表主键重复' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'ALL' AS related_fields     -- '涉及字段'
   ,'表级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part14_temp_0003 t1

UNION ALL

SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'成本分摊_dws_mid_acct_index_dd_中间业务统计指标唯一性校验' AS rule_name          -- '规则名称'
   ,'中间业务统计指标order_no主键是否重复' AS rule_dscr          -- '规则描述'
   ,'公共模型' AS rule_belong        -- '规则归属'
   ,'edw' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'edw.dws_mid_acct_index_dd' AS rule_table         -- '规则表名'
   ,'表级基础校验' AS check_type         -- '校验类型'
   ,'单sql校验' AS rule_type          -- '规则类型'
   ,"SELECT COUNT(1) AS cnt FROM(SELECT order_no FROM edw.dws_mid_acct_index_dd WHERE data_date = '${hivevar:load_dat}' GROUP BY order_no HAVING COUNT(order_no) > 1) tt" AS rule_content       -- '规则内容'
   ,'>' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   ,CASE WHEN cnt > 0 THEN '成本分摊_中间业务统计指标表主键重复' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'ALL' AS related_fields     -- '涉及字段'
   ,'表级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part14_temp_0004 t1

UNION ALL

SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'成本分摊_dws_out_acct_index_dd_表外业务统计指标唯一性校验' AS rule_name          -- '规则名称'
   ,'表外业务统计指标bill_no主键是否重复' AS rule_dscr          -- '规则描述'
   ,'公共模型' AS rule_belong        -- '规则归属'
   ,'edw' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'edw.dws_out_acct_index_dd' AS rule_table         -- '规则表名'
   ,'表级基础校验' AS check_type         -- '校验类型'
   ,'单sql校验' AS rule_type          -- '规则类型'
   ,"SELECT COUNT(1) cnt FROM(SELECT bill_no FROM edw.dws_out_acct_index_dd WHERE data_date = '${hivevar:load_dat}' GROUP BY bill_no HAVING COUNT(bill_no) > 1) tt" AS rule_content       -- '规则内容'
   ,'>' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   ,CASE WHEN cnt > 0 THEN '成本分摊_表外业务统计指标表主键重复' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'ALL' AS related_fields     -- '涉及字段'
   ,'表级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part14_temp_0005 t1

UNION ALL

SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'成本分摊_dws_rb_save_acct_index_dd_存款统计指标唯一性校验' AS rule_name          -- '规则名称'
   ,'存款统计指标account_key主键是否重复' AS rule_dscr          -- '规则描述'
   ,'公共模型' AS rule_belong        -- '规则归属'
   ,'edw' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'edw.dws_rb_save_acct_index_dd' AS rule_table         -- '规则表名'
   ,'表级基础校验' AS check_type         -- '校验类型'
   ,'单sql校验' AS rule_type          -- '规则类型'
   ,"SELECT COUNT(1) cnt FROM( SELECT account_key FROM edw.dws_rb_save_acct_index_dd WHERE data_date = '${hivevar:load_dat}' GROUP BY account_key HAVING COUNT(account_key) > 1) tt" AS rule_content       -- '规则内容'
   ,'>' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   ,CASE WHEN cnt > 0 THEN '成本分摊_存款业务统计指标表主键重复' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'ALL' AS related_fields     -- '涉及字段'
   ,'表级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part14_temp_0006 t1

UNION ALL

SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'成本分摊_dws_trade_finc_index_dd_贸易融资统计指标唯一性校验' AS rule_name          -- '规则名称'
   ,'贸易融资统计指标bill_no主键是否重复' AS rule_dscr          -- '规则描述'
   ,'公共模型' AS rule_belong        -- '规则归属'
   ,'edw' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'edw.dws_trade_finc_index_dd' AS rule_table         -- '规则表名'
   ,'表级基础校验' AS check_type         -- '校验类型'
   ,'单sql校验' AS rule_type          -- '规则类型'
   ,"SELECT COUNT(1) cnt FROM( SELECT bill_no FROM edw.dws_trade_finc_index_dd WHERE data_date = '${hivevar:load_dat}' GROUP BY bill_no HAVING COUNT(bill_no) > 1) tt" AS rule_content       -- '规则内容'
   ,'>' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   ,CASE WHEN cnt > 0 THEN '成本分摊_贸易融资统计指标表主键重复' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'ALL' AS related_fields     -- '涉及字段'
   ,'表级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part14_temp_0007 t1

UNION ALL

SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'成本分摊_dwd_agt_fund_bondsdeal_info_dd_债券投资余额信息表唯一性校验' AS rule_name          -- '规则名称'
   ,'债券投资余额信息表minorassetcode主键重复' AS rule_dscr          -- '规则描述'
   ,'公共模型' AS rule_belong        -- '规则归属'
   ,'edw' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'edw.dwd_agt_fund_bondsdeal_info_dd' AS rule_table         -- '规则表名'
   ,'表级基础校验' AS check_type         -- '校验类型'
   ,'单sql校验' AS rule_type          -- '规则类型'
   ,"SELECT COUNT(1) cnt FROM(SELECT minorassetcode FROM edw.dwd_agt_fund_bondsdeal_info_dd WHERE data_date = '${hivevar:load_dat}' GROUP BY minorassetcode HAVING COUNT(minorassetcode) > 1) tt" AS rule_content       -- '规则内容'
   ,'>' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   ,CASE WHEN cnt > 0 THEN '成本分摊_债券投资余额信息表主键重复' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'ALL' AS related_fields     -- '涉及字段'
   ,'表级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part14_temp_0008 t1

UNION ALL

SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'成本分摊_dwd_agt_fund_deposit_info_dd_同业存款余额信息表唯一性校验' AS rule_name          -- '规则名称'
   ,'同业存款余额信息表acct_no主键重复' AS rule_dscr          -- '规则描述'
   ,'公共模型' AS rule_belong        -- '规则归属'
   ,'edw' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'edw.dwd_agt_fund_deposit_info_dd' AS rule_table         -- '规则表名'
   ,'表级基础校验' AS check_type         -- '校验类型'
   ,'单sql校验' AS rule_type          -- '规则类型'
   ,"SELECT COUNT(1) cnt FROM( SELECT acct_no FROM edw.dwd_agt_fund_deposit_info_dd WHERE data_date = '${hivevar:load_dat}' GROUP BY acct_no HAVING COUNT(acct_no) > 1) tt" AS rule_content       -- '规则内容'
   ,'>' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   ,CASE WHEN cnt > 0 THEN '成本分摊_同业存款余额信息表主键重复' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'ALL' AS related_fields     -- '涉及字段'
   ,'表级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part14_temp_0009 t1

UNION ALL

SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'成本分摊_dwd_agt_fund_loan_info_dd_同业借贷余额信息表唯一性校验' AS rule_name          -- '规则名称'
   ,'同业借贷余额信息表minorassetcode主键重复' AS rule_dscr          -- '规则描述'
   ,'公共模型' AS rule_belong        -- '规则归属'
   ,'edw' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'edw.dwd_agt_fund_loan_info_dd' AS rule_table         -- '规则表名'
   ,'表级基础校验' AS check_type         -- '校验类型'
   ,'单sql校验' AS rule_type          -- '规则类型'
   ,"SELECT COUNT(1) cnt FROM(SELECT minorassetcode FROM edw.dwd_agt_fund_loan_info_dd WHERE data_date = '${hivevar:load_dat}' GROUP BY minorassetcode HAVING COUNT(minorassetcode) > 1) tt" AS rule_content       -- '规则内容'
   ,'>' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   ,CASE WHEN cnt > 0 THEN '成本分摊_同业借贷余额信息表主键重复' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'ALL' AS related_fields     -- '涉及字段'
   ,'表级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part14_temp_0010 t1

UNION ALL

SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'成本分摊_dwd_agt_fund_security_info_dd_债券基本信息表唯一性校验' AS rule_name          -- '规则名称'
   ,'债券基本信息表asset_code主键重复' AS rule_dscr          -- '规则描述'
   ,'公共模型' AS rule_belong        -- '规则归属'
   ,'edw' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'edw.dwd_agt_fund_security_info_dd' AS rule_table         -- '规则表名'
   ,'表级基础校验' AS check_type         -- '校验类型'
   ,'单sql校验' AS rule_type          -- '规则类型'
   ,"SELECT COUNT(1) cnt FROM(SELECT asset_code FROM edw.dwd_agt_fund_security_info_dd WHERE data_date = '${hivevar:load_dat}' GROUP BY asset_code HAVING COUNT(asset_code) > 1) tt" AS rule_content       -- '规则内容'
   ,'>' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   ,CASE WHEN cnt > 0 THEN '成本分摊_债券基本信息表主键重复' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'ALL' AS related_fields     -- '涉及字段'
   ,'表级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part14_temp_0011 t1

UNION ALL

SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'成本分摊_dwd_pty_fund_client_info_dd_同业客户基础信息表唯一性校验' AS rule_name          -- '规则名称'
   ,'同业客户基础信息表client_no主键重复' AS rule_dscr          -- '规则描述'
   ,'公共模型' AS rule_belong        -- '规则归属'
   ,'edw' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'edw.dwd_pty_fund_client_info_dd' AS rule_table         -- '规则表名'
   ,'表级基础校验' AS check_type         -- '校验类型'
   ,'单sql校验' AS rule_type          -- '规则类型'
   ,"SELECT COUNT(1) cnt FROM(SELECT client_no FROM edw.dwd_pty_fund_client_info_dd WHERE data_date = '${hivevar:load_dat}' GROUP BY client_no HAVING COUNT(client_no) > 1) tt" AS rule_content       -- '规则内容'
   ,'>' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   ,CASE WHEN cnt > 0 THEN '成本分摊_同业客户信息表主键重复' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'ALL' AS related_fields     -- '涉及字段'
   ,'表级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part14_temp_0012 t1

UNION ALL

SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'成本分摊_dws_trade_finc_index_dd_贸易融资统计表五级分类校验' AS rule_name          -- '规则名称'
   ,'贸易融资统计表五级分类码值是否新增' AS rule_dscr          -- '规则描述'
   ,'公共模型' AS rule_belong        -- '规则归属'
   ,'edw' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'edw.dws_trade_finc_index_dd' AS rule_table         -- '规则表名'
   ,'表级基础校验' AS check_type         -- '校验类型'
   ,'单sql校验' AS rule_type          -- '规则类型'
   ,"SELECT COUNT(1) cnt FROM edw.dws_trade_finc_index_dd WHERE data_date = '${hivevar:load_dat}' AND class_five NOT IN ('正常','关注','次级','可疑','损失')" AS rule_content       -- '规则内容'
   ,'>' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   ,CASE WHEN cnt > 0 THEN '成本分摊_贸易融资统计指标表五级分类码值新增' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'ALL' AS related_fields     -- '涉及字段'
   ,'表级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part14_temp_0013 t1

UNION ALL

SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'成本分摊_dws_trade_finc_index_dd_贸易融资统计表主要担保方式校验' AS rule_name          -- '规则名称'
   ,'贸易融资统计表主要担保方式码值是否新增' AS rule_dscr          -- '规则描述'
   ,'公共模型' AS rule_belong        -- '规则归属'
   ,'edw' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'edw.dws_trade_finc_index_dd' AS rule_table         -- '规则表名'
   ,'表级基础校验' AS check_type         -- '校验类型'
   ,'单sql校验' AS rule_type          -- '规则类型'
   ,"SELECT COUNT(1) cnt FROM edw.dws_trade_finc_index_dd WHERE data_date = '${hivevar:load_dat}' AND main_gura_type NOT IN ('质押','抵押','保证','信用','组合','其它')" AS rule_content       -- '规则内容'
   ,'>' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   ,CASE WHEN cnt > 0 THEN '成本分摊_贸易融资统计指标表主要担保方式码值新增' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'ALL' AS related_fields     -- '涉及字段'
   ,'表级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part14_temp_0014 t1

UNION ALL

SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'成本分摊_dws_agt_gl_data_dd_科目余额表非空校验' AS rule_name          -- '规则名称'
   ,'成本分摊_科目余额表数据是否为空' AS rule_dscr          -- '规则描述'
   ,'公共模型' AS rule_belong        -- '规则归属'
   ,'edw' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'edw.dws_gl_data_dd' AS rule_table         -- '规则表名'
   ,'表级基础校验' AS check_type         -- '校验类型'
   ,'单sql校验' AS rule_type          -- '规则类型'
   ,"SELECT COUNT(1) AS cnt FROM edw.dws_gl_data_dd WHERE data_date = '${hivevar:load_dat}'" AS rule_content       -- '规则内容'
   ,'=' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   ,CASE WHEN cnt = 0 THEN '成本分摊_科目余额表数据为空' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'ALL' AS related_fields     -- '涉及字段'
   ,'表级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part14_temp_0015 t1

UNION ALL

SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'成本分摊_dws_bill_index_dd_票据统计指标表非空校验' AS rule_name          -- '规则名称'
   ,'成本分摊_票据统计指标表数据是否为空' AS rule_dscr          -- '规则描述'
   ,'公共模型' AS rule_belong        -- '规则归属'
   ,'edw' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'edw.dws_bill_index_dd' AS rule_table         -- '规则表名'
   ,'表级基础校验' AS check_type         -- '校验类型'
   ,'单sql校验' AS rule_type          -- '规则类型'
   ,"SELECT COUNT(1) AS cnt FROM edw.dws_bill_index_dd WHERE data_date = '${hivevar:load_dat}'" AS rule_content       -- '规则内容'
   ,'=' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   ,CASE WHEN cnt = 0 THEN '成本分摊_票据统计指标表数据为空' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'ALL' AS related_fields     -- '涉及字段'
   ,'表级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part14_temp_0016 t1

UNION ALL

SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'成本分摊_dws_rb_save_acct_index_dd_存款统计指标表非空校验' AS rule_name          -- '规则名称'
   ,'成本分摊_存款统计指标表数据是否为空' AS rule_dscr          -- '规则描述'
   ,'公共模型' AS rule_belong        -- '规则归属'
   ,'edw' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'edw.dws_rb_save_acct_index_dd' AS rule_table         -- '规则表名'
   ,'表级基础校验' AS check_type         -- '校验类型'
   ,'单sql校验' AS rule_type          -- '规则类型'
   ,"SELECT COUNT(1) AS cnt FROM edw.dws_rb_save_acct_index_dd WHERE data_date = '${hivevar:load_dat}'" AS rule_content       -- '规则内容'
   ,'=' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   ,CASE WHEN cnt = 0 THEN '成本分摊_存款统计指标表数据为空' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'ALL' AS related_fields     -- '涉及字段'
   ,'表级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part14_temp_0017 t1

UNION ALL

SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'成本分摊_dws_loan_debit_index_dd_贷款统计指标表非空校验' AS rule_name          -- '规则名称'
   ,'成本分摊_贷款统计指标表数据是否为空' AS rule_dscr          -- '规则描述'
   ,'公共模型' AS rule_belong        -- '规则归属'
   ,'edw' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'edw.dws_loan_debit_index_dd' AS rule_table         -- '规则表名'
   ,'表级基础校验' AS check_type         -- '校验类型'
   ,'单sql校验' AS rule_type          -- '规则类型'
   ,"SELECT COUNT(1) AS cnt FROM edw.dws_loan_debit_index_dd WHERE data_date = '${hivevar:load_dat}'" AS rule_content       -- '规则内容'
   ,'=' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   ,CASE WHEN cnt = 0 THEN '成本分摊_贷款统计指标表数据为空' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'ALL' AS related_fields     -- '涉及字段'
   ,'表级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part14_temp_0018 t1

UNION ALL

SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'成本分摊_dws_mid_acct_index_dd_中间业务统计指标非空校验' AS rule_name          -- '规则名称'
   ,'成本分摊_中间业务统计表数据是否为空' AS rule_dscr          -- '规则描述'
   ,'公共模型' AS rule_belong        -- '规则归属'
   ,'edw' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'edw.dws_mid_acct_index_dd' AS rule_table         -- '规则表名'
   ,'表级基础校验' AS check_type         -- '校验类型'
   ,'单sql校验' AS rule_type          -- '规则类型'
   ,"SELECT COUNT(1) AS cnt FROM edw.dws_mid_acct_index_dd WHERE data_date = '${hivevar:load_dat}'" AS rule_content       -- '规则内容'
   ,'=' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   ,CASE WHEN cnt = 0 THEN '成本分摊_中间业务统计指标表数据为空' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'ALL' AS related_fields     -- '涉及字段'
   ,'表级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part14_temp_0019 t1

UNION ALL

SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'成本分摊_dws_out_acct_index_dd_表外业务统计指标非空校验' AS rule_name          -- '规则名称'
   ,'成本分摊_表外业务统计表数据是否为空' AS rule_dscr          -- '规则描述'
   ,'公共模型' AS rule_belong        -- '规则归属'
   ,'edw' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'edw.dws_out_acct_index_dd' AS rule_table         -- '规则表名'
   ,'表级基础校验' AS check_type         -- '校验类型'
   ,'单sql校验' AS rule_type          -- '规则类型'
   ,"SELECT COUNT(1) AS cnt FROM edw.dws_out_acct_index_dd WHERE data_date = '${hivevar:load_dat}'" AS rule_content       -- '规则内容'
   ,'=' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   ,CASE WHEN cnt = 0 THEN '成本分摊_表外业务统计指标表数据为空' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'ALL' AS related_fields     -- '涉及字段'
   ,'表级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part14_temp_0020 t1

UNION ALL

SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'成本分摊_dws_trade_finc_index_dd_贸易融资统计指标非空校验' AS rule_name          -- '规则名称'
   ,'成本分摊_贸易融资计表数据是否为空' AS rule_dscr          -- '规则描述'
   ,'公共模型' AS rule_belong        -- '规则归属'
   ,'edw' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'edw.dws_trade_finc_index_dd' AS rule_table         -- '规则表名'
   ,'表级基础校验' AS check_type         -- '校验类型'
   ,'单sql校验' AS rule_type          -- '规则类型'
   ,"SELECT COUNT(1) AS cnt FROM edw.dws_trade_finc_index_dd WHERE data_date = '${hivevar:load_dat}'" AS rule_content       -- '规则内容'
   ,'=' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   ,CASE WHEN cnt = 0 THEN '成本分摊_贸易融资统计指标表数据为空' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'ALL' AS related_fields     -- '涉及字段'
   ,'表级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part14_temp_0021 t1

UNION ALL

SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'成本分摊_dwd_agt_fund_bondsdeal_info_dd_债券投资余额信息表非空校验' AS rule_name          -- '规则名称'
   ,'成本分摊_债券投资余额信息表数据是否为空' AS rule_dscr          -- '规则描述'
   ,'公共模型' AS rule_belong        -- '规则归属'
   ,'edw' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'edw.dwd_agt_fund_bondsdeal_info_dd' AS rule_table         -- '规则表名'
   ,'表级基础校验' AS check_type         -- '校验类型'
   ,'单sql校验' AS rule_type          -- '规则类型'
   ,"SELECT COUNT(1) AS cnt FROM edw.dwd_agt_fund_bondsdeal_info_dd WHERE data_date = '${hivevar:load_dat}'" AS rule_content       -- '规则内容'
   ,'=' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   ,CASE WHEN cnt = 0 THEN '成本分摊_债券投资余额信息表数据为空' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'ALL' AS related_fields     -- '涉及字段'
   ,'表级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part14_temp_0022 t1

UNION ALL

SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'成本分摊_dwd_agt_fund_deposit_info_dd_同业存款余额信息表非空校验' AS rule_name          -- '规则名称'
   ,'成本分摊_同业存款余额信息表数据是否为空' AS rule_dscr          -- '规则描述'
   ,'公共模型' AS rule_belong        -- '规则归属'
   ,'edw' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'edw.dwd_agt_fund_deposit_info_dd' AS rule_table         -- '规则表名'
   ,'表级基础校验' AS check_type         -- '校验类型'
   ,'单sql校验' AS rule_type          -- '规则类型'
   ,"SELECT COUNT(1) AS cnt FROM edw.dwd_agt_fund_deposit_info_dd WHERE data_date = '${hivevar:load_dat}'" AS rule_content       -- '规则内容'
   ,'=' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   ,CASE WHEN cnt = 0 THEN '成本分摊_同业存款余额信息表数据为空' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'ALL' AS related_fields     -- '涉及字段'
   ,'表级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part14_temp_0023 t1

UNION ALL

SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'成本分摊_dwd_agt_fund_loan_info_dd_同业借贷余额信息表非空校验' AS rule_name          -- '规则名称'
   ,'成本分摊_同业借贷余额信息表数据是否为空' AS rule_dscr          -- '规则描述'
   ,'公共模型' AS rule_belong        -- '规则归属'
   ,'edw' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'edw.dwd_agt_fund_loan_info_dd' AS rule_table         -- '规则表名'
   ,'表级基础校验' AS check_type         -- '校验类型'
   ,'单sql校验' AS rule_type          -- '规则类型'
   ,"SELECT COUNT(1) AS cnt FROM edw.dwd_agt_fund_loan_info_dd WHERE data_date = '${hivevar:load_dat}'" AS rule_content       -- '规则内容'
   ,'=' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   ,CASE WHEN cnt = 0 THEN '成本分摊_同业借贷余额信息表数据为空' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'ALL' AS related_fields     -- '涉及字段'
   ,'表级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part14_temp_0024 t1

UNION ALL

SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'成本分摊_dwd_agt_fund_security_info_dd_债券基本信息表非空校验' AS rule_name          -- '规则名称'
   ,'成本分摊_债券基本信息表数据是否为空' AS rule_dscr          -- '规则描述'
   ,'公共模型' AS rule_belong        -- '规则归属'
   ,'edw' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'edw.dwd_agt_fund_security_info_dd' AS rule_table         -- '规则表名'
   ,'表级基础校验' AS check_type         -- '校验类型'
   ,'单sql校验' AS rule_type          -- '规则类型'
   ,"SELECT COUNT(1) AS cnt FROM edw.dwd_agt_fund_security_info_dd WHERE data_date = '${hivevar:load_dat}'" AS rule_content       -- '规则内容'
   ,'=' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   ,CASE WHEN cnt = 0 THEN '成本分摊_债券基本信息表数据为空' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'ALL' AS related_fields     -- '涉及字段'
   ,'表级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part14_temp_0025 t1

UNION ALL

SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'成本分摊_dwd_pty_fund_client_info_dd_同业客户基础信息表非空校验' AS rule_name          -- '规则名称'
   ,'成本分摊_同业客户基础信息表数据是否为空' AS rule_dscr          -- '规则描述'
   ,'公共模型' AS rule_belong        -- '规则归属'
   ,'edw' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'edw.dwd_pty_fund_client_info_dd' AS rule_table         -- '规则表名'
   ,'表级基础校验' AS check_type         -- '校验类型'
   ,'单sql校验' AS rule_type          -- '规则类型'
   ,"SELECT COUNT(1) AS cnt FROM edw.dwd_pty_fund_client_info_dd WHERE data_date = '${hivevar:load_dat}'" AS rule_content       -- '规则内容'
   ,'=' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   ,CASE WHEN cnt = 0 THEN '成本分摊_同业客户基础信息表数据为空' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'ALL' AS related_fields     -- '涉及字段'
   ,'表级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part14_temp_0026 t1


UNION ALL

SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'成本分摊_dws_bill_index_dd_票据统计指标表的票面余额与总账票据本金科目余额勾稽校验' AS rule_name          -- '规则名称'
   ,'成本分摊_票据统计指标表的票面余额汇总与总账票据本金科目余额是否相等' AS rule_dscr          -- '规则描述'
   ,'公共模型' AS rule_belong        -- '规则归属'
   ,'edw' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'edw.dws_bill_index_dd' AS rule_table         -- '规则表名'
   ,'表级基础校验' AS check_type         -- '校验类型'
   ,'单sql校验' AS rule_type          -- '规则类型'
   ,"SELECT COUNT(1) AS cnt FROM (SELECT gl_code,SUM(loan_cptl_bal) AS balance FROM edw.dws_bill_index_dd WHERE data_date = '${hivevar:load_dat}' GROUP BY gl_code) t1 JOIN (SELECT subject_code,subject_name,ABS(SUM(balance)) AS balance FROM edw.dws_gl_data_dd WHERE data_date = '${hivevar:load_dat}' GROUP BY subject_code,subject_name) t2 ON t1.gl_code = t2.subject_code WHERE t1.balance <> t2.balance" AS rule_content       -- '规则内容'
   ,'>' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   ,CASE WHEN cnt = 0 THEN '成本分摊_票据统计指标票面余额总分不平' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'ALL' AS related_fields     -- '涉及字段'
   ,'表级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part14_temp_0027 t1
;


-- 输出加工完成事件
INSERT OVERWRITE DIRECTORY '/user/etl/ctl/adm_opt/quality/OK/${hivevar:load_dat}/quality_monitor_report_dd_part14' SELECT '';