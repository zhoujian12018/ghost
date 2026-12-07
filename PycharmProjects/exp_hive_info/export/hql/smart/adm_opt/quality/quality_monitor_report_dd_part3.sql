-- 目 标 表:
--           [adm_opt.quality_monitor_report_dd][质量监控报表]
-- 源 表 名:
--           [cdm.st_loan_repay_detail_wd][还款大宽表]
--           [std.st_loan_repay_plan_detail][还款计划]
--           [std.st_loan_repay_detail][还款流水]
--           [std.st_loan_debit][标准借据]
-- 源表码值：
-- 加载策略: [01] (注,00:其他 01:覆盖,02:更新,03:追加,04:拉链)
-- 保留策略：30天 (1天,5天,10天,1月,3月,6月,12月,18月,24月)
-- 运行周期: [1] (注, 1:天,2:星期,3:旬,4:月,5:季,6:半年,7:年，00:其他)
-- 脚本功能: 源表数据抽数加工至目标表
-- 创建时间: 2023-10-26
-- 保障时间: [07:30][08:30][][]
-- 行内负责人: 李丹妮
-- 文 件 名: quality_monitor_report_dd_part3.sql
-- 作    者: linjilu
-- 需 求 方: 模型
-- 修改记录:
-- linjilu 20231116 添加一条还款计划明细规则
-- ----------------------------------------------------------------------------







-- 清空
ALTER TABLE adm_opt.quality_monitor_report_dd DROP IF EXISTS PARTITION(data_date = '${hivevar:load_dat}',partition_flag='part3');
ALTER TABLE adm_opt.quality_monitor_report_dd ADD IF NOT EXISTS PARTITION(data_date = '${hivevar:load_dat}',partition_flag='part3');


-- 公共模型_st_loan_repay_detail_wd表唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part3_temp_0001;
CREATE TABLE adm_opt.quality_monitor_report_dd_part3_temp_0001 AS
SELECT COUNT(*) AS cnt FROM (SELECT bill_no,repay_cnt,COUNT(*) FROM cdm.st_loan_repay_detail_wd WHERE data_date = '${hivevar:load_dat}' GROUP BY bill_no,repay_cnt HAVING COUNT(*)>1) t1
;

-- 公共模型_st_loan_repay_detail_wd还款状态准确性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part3_temp_0002;
CREATE TABLE adm_opt.quality_monitor_report_dd_part3_temp_0002 AS
SELECT COUNT(*) AS cnt  FROM cdm.st_loan_repay_detail_wd WHERE data_date = '${hivevar:load_dat}' AND repay_cur_status NOT IN('结清','正常','冲销','逾期')
;

-- 公共模型_st_loan_repay_detail_wd还款本金准确性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part3_temp_0003;
CREATE TABLE adm_opt.quality_monitor_report_dd_part3_temp_0003 AS
SELECT COUNT(*) AS cnt  FROM cdm.st_loan_repay_detail_wd WHERE data_date = '${hivevar:load_dat}' AND repay_cur_status='结清' AND repay_should_cptl_amt<>repay_cptl_amt
;

-- 公共模型_st_loan_repay_plan_detail表唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part3_temp_0004;
CREATE TABLE adm_opt.quality_monitor_report_dd_part3_temp_0004 AS
SELECT COUNT(*) AS cnt FROM (SELECT business_no,period,COUNT(*) FROM std.st_loan_repay_plan_detail WHERE data_date = '${hivevar:load_dat}' GROUP BY business_no,period HAVING COUNT(*)>1) t1;
;

-- 公共模型_st_loan_repay_plan_detail表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part3_temp_0005;
CREATE TABLE adm_opt.quality_monitor_report_dd_part3_temp_0005 AS
SELECT COUNT(*) AS cnt FROM std.st_loan_repay_plan_detail WHERE data_date = '${hivevar:load_dat}'
;

-- 公共模型_st_loan_repay_plan_detail本期还款状态准确性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part3_temp_0006;
CREATE TABLE adm_opt.quality_monitor_report_dd_part3_temp_0006 AS
SELECT COUNT(*) AS cnt FROM std.st_loan_repay_plan_detail WHERE data_date = '${hivevar:load_dat}' AND status NOT IN('结清','正常','冲销','逾期')
;

-- 公共模型_st_loan_repay_plan_detail逾期状态准确性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part3_temp_0007;
CREATE TABLE adm_opt.quality_monitor_report_dd_part3_temp_0007 AS
SELECT COUNT(*) AS cnt FROM std.st_loan_repay_plan_detail WHERE data_date = '${hivevar:load_dat}'  AND cur_per_ovrd_days>0 AND status_nograce NOT IN('逾期','冲销')
;

-- 公共模型_st_loan_repay_plan_detail宽限期逾期准确性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part3_temp_0008;
CREATE TABLE adm_opt.quality_monitor_report_dd_part3_temp_0008 AS
SELECT COUNT(*) AS cnt FROM std.st_loan_repay_plan_detail WHERE data_date = '${hivevar:load_dat}' AND status_nograce='逾期' AND status='正常' AND  cur_per_ovrd_days=0 AND lastly_grace_date>'${hivevar:load_dat}'
;

-- 公共模型_st_loan_repay_plan_detail逾期状态借据与还款计划交叉校验   --非富条
DROP TABLE adm_opt.quality_monitor_report_dd_part3_temp_0009;
CREATE TABLE adm_opt.quality_monitor_report_dd_part3_temp_0009 AS
SELECT COUNT(*) AS cnt FROM
(SELECT product_mark,business_no FROM std.st_loan_repay_plan_detail WHERE data_date = '${hivevar:load_dat}' AND product_mark<>'ft' AND status_nograce='逾期' GROUP BY product_mark,business_no)t1 JOIN
(SELECT business_no,loan_state FROM std.st_loan_debit WHERE data_date = '${hivevar:load_dat}' AND product_mark<>'ft' AND loan_state NOT IN('逾期','非应计'))t2 ON t1.business_no=t2.business_no
;

-- 公共模型_st_loan_repay_plan_detail逾期状态借据与还款计划交叉校验   --富条
DROP TABLE adm_opt.quality_monitor_report_dd_part3_temp_0010;
CREATE TABLE adm_opt.quality_monitor_report_dd_part3_temp_0010 AS
SELECT COUNT(*) AS cnt FROM
(SELECT product_mark,business_no FROM std.st_loan_repay_plan_detail WHERE data_date = '${hivevar:load_dat}' AND product_mark='ft' AND status_nograce='逾期' GROUP BY product_mark,business_no)t1 JOIN
(SELECT business_no,loan_state FROM std.st_loan_debit WHERE data_date = '${hivevar:load_dat}' AND product_mark='ft' AND loan_state NOT IN('逾期','非应计') AND cur_ovd_days>1 )t2 ON t1.business_no=t2.business_no
;
-- 公共模型_st_loan_repay_plan_detail应还本金与实还本金勾稽校验
DROP TABLE adm_opt.quality_monitor_report_dd_part3_temp_0011;
CREATE TABLE adm_opt.quality_monitor_report_dd_part3_temp_0011 AS
SELECT COUNT(*) AS cnt FROM std.st_loan_repay_plan_detail WHERE data_date = '${hivevar:load_dat}' AND status='结清' AND repay_should_cptl_amt<>repay_cptl_amt
;

-- 公共模型_st_loan_repay_plan_detail应还利息与实还利息勾稽校验
DROP TABLE adm_opt.quality_monitor_report_dd_part3_temp_0012;
CREATE TABLE adm_opt.quality_monitor_report_dd_part3_temp_0012 AS
SELECT COUNT(*) AS cnt FROM std.st_loan_repay_plan_detail 
WHERE data_date = '${hivevar:load_dat}' AND status='结清' 
AND (receipt_date>=repay_should_date AND product_mark<>'ft' OR receipt_date>repay_should_date AND product_mark='ft') 
AND repay_should_intr_amt<>repay_intr_amt+exempt_intr_amt
;

-- 公共模型_st_loan_repay_plan_detail应还罚息与实还罚息勾稽校验
DROP TABLE adm_opt.quality_monitor_report_dd_part3_temp_0013;
CREATE TABLE adm_opt.quality_monitor_report_dd_part3_temp_0013 AS
SELECT COUNT(*) AS cnt FROM std.st_loan_repay_plan_detail 
WHERE data_date = '${hivevar:load_dat}' AND status='结清' AND receipt_date>=repay_should_date 
AND repay_should_dflt_intr_amt<>repay_dflt_intr_amt+exempt_dflt_intr_amt
;

-- 公共模型_st_loan_repay_plan_detail应还复利与实还复利勾稽校验
DROP TABLE adm_opt.quality_monitor_report_dd_part3_temp_0014;
CREATE TABLE adm_opt.quality_monitor_report_dd_part3_temp_0014 AS
SELECT COUNT(*) AS cnt FROM std.st_loan_repay_plan_detail WHERE data_date = '${hivevar:load_dat}' AND status='结清' AND receipt_date>=repay_should_date AND repay_should_cmpd_intr_amt<>repay_cmpd_intr_amt+exempt_cmpd_intr_amt
;

-- 公共模型_st_loan_repay_plan_detail结清状态和回收日期勾稽校验
DROP TABLE adm_opt.quality_monitor_report_dd_part3_temp_0015;
CREATE TABLE adm_opt.quality_monitor_report_dd_part3_temp_0015 AS
SELECT COUNT(*) AS cnt FROM std.st_loan_repay_plan_detail  t1
WHERE data_date = '${hivevar:load_dat}' AND status='结清' AND NVL(receipt_date,'')=''  
AND NVL(repay_should_cptl_amt,0)+NVL(repay_should_intr_amt,0)+NVL(repay_should_dflt_intr_amt,0)+NVL(repay_should_cmpd_intr_amt,0)+NVL(repay_should_fee_amt,0)>0 
AND NOT EXISTS(SELECT 1 FROM std.sp_ula_upright_acc_loan_detail_f t2 WHERE t2.subsidy_int_flag='1' AND t1.business_no=t2.loan_id )  --排除hs2的贴息部分
;

-- 公共模型_st_loan_repay_plan_detail结清状态借据与还款计划交叉校验
DROP TABLE adm_opt.quality_monitor_report_dd_part3_temp_0016;
CREATE TABLE adm_opt.quality_monitor_report_dd_part3_temp_0016 AS
SELECT COUNT(*) AS cnt FROM
(SELECT product_mark,business_no FROM std.st_loan_repay_plan_detail WHERE data_date = '${hivevar:load_dat}' AND status_nograce NOT IN('结清','冲销') AND NVL(repay_should_cptl_amt,0)+NVL(repay_should_intr_amt,0)+NVL(repay_should_dflt_intr_amt,0)+NVL(repay_should_cmpd_intr_amt,0)+NVL(repay_should_fee_amt,0)>0 GROUP BY product_mark,business_no)t1 JOIN
(SELECT business_no,loan_state FROM std.st_loan_debit WHERE data_date = '${hivevar:load_dat}' AND loan_state='结清')t2 ON t1.business_no=t2.business_no
;

-- 公共模型_st_loan_repay_detail唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part3_temp_0017;
CREATE TABLE adm_opt.quality_monitor_report_dd_part3_temp_0017 AS
SELECT COUNT(*) AS cnt FROM (SELECT business_no,period,serial_no,repayment_plan_no,COUNT(*) FROM std.st_loan_repay_detail t WHERE data_date = '${hivevar:load_dat}' GROUP BY business_no,period,serial_no,repayment_plan_no HAVING COUNT(*)>1)t1
;

-- 公共模型_st_loan_repay_detail非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part3_temp_0018;
CREATE TABLE adm_opt.quality_monitor_report_dd_part3_temp_0018 AS
SELECT COUNT(*) AS cnt FROM std.st_loan_repay_detail WHERE data_date = '${hivevar:load_dat}'
;

-- 公共模型_st_loan_repay_detail实还日期准确性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part3_temp_0019;
CREATE TABLE adm_opt.quality_monitor_report_dd_part3_temp_0019 AS
SELECT COUNT(*) AS cnt FROM std.st_loan_repay_detail WHERE data_date = '${hivevar:load_dat}' AND repay_date>data_date
;

INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part3')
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
    from_unixtime(unix_timestamp()) AS load_time                      -- 数据加载时间
   ,'公共模型_st_loan_repay_detail_wd表唯一性校验' AS rule_name          -- 规则名称
   ,'还款计划宽表bill_no、repay_cnt 业务主键是否重复' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.st_loan_repay_detail_wd' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM (SELECT bill_no,repay_cnt,COUNT(*) FROM cdm.st_loan_repay_detail_wd WHERE data_date = "${hivevar:load_dat}" GROUP BY bill_no,repay_cnt HAVING COUNT(*)>1) t1' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '还款计划宽表数据重复' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part3_temp_0001 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_repay_detail_wd还款状态准确性校验' AS rule_name          -- 规则名称
   ,'还款计划宽表本期还款状态是否符合对应的枚举集合' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.st_loan_repay_detail_wd' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt  FROM cdm.st_loan_repay_detail_wd WHERE data_date = "${hivevar:load_dat}" AND repay_cur_status NOT IN("结清","正常","冲销","逾期")' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '还款计划宽表本期还款状态不符合对应的枚举集合' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'repay_cur_status' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part3_temp_0002 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_repay_detail_wd还款本金准确性校验' AS rule_name          -- 规则名称
   ,'还款计划宽表本期还款状态为结清，应还本金是否等于实还本金' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.st_loan_repay_detail_wd' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt  FROM cdm.st_loan_repay_detail_wd WHERE data_date = "${hivevar:load_dat}" AND repay_cur_status="结清" AND repay_should_cptl_amt<>repay_cptl_amt' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '还款计划宽表本期还款状态为结清，应还本金不等于实还本金' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'repay_cur_status,repay_should_cptl_amt,repay_cptl_amt' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part3_temp_0003 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_repay_plan_detail表唯一性校验' AS rule_name          -- 规则名称
   ,'标准还款计划business_no,period 业务主键是否重复' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_repay_plan_detail' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM (SELECT business_no,period,COUNT(*) FROM std.st_loan_repay_plan_detail WHERE data_date = "${hivevar:load_dat}" GROUP BY business_no,period HAVING COUNT(*)>1) t1' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '标准还款计划表数据重复' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part3_temp_0004 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_repay_plan_detail表非空校验' AS rule_name          -- 规则名称
   ,'标准还款计划表数量是否0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_repay_plan_detail' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_loan_repay_plan_detail WHERE data_date = "${hivevar:load_dat}"' AS rule_content       --规则内容
   ,'=' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt = 0 THEN '标准还款计划表数据为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part3_temp_0005 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'公共模型_st_loan_repay_plan_detail本期还款状态准确性校验' AS rule_name          -- 规则名称
   ,'标准还款计划表本期还款状态是否符合对应的枚举集合' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_repay_plan_detail' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_loan_repay_plan_detail WHERE data_date = "${hivevar:load_dat}" AND status NOT IN("结清","正常","冲销","逾期")' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '标准还款计划表本期还款状态不符合对应的枚举集合' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'status' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part3_temp_0006 t1
;


INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part3')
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
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_repay_plan_detail逾期状态准确性校验' AS rule_name          -- 规则名称
   ,'标准还款计划表当前本期逾期天数>0,本期还款状态（不考虑宽限期） 是否为"逾期"（剔除冲销）' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_repay_plan_detail' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_loan_repay_plan_detail WHERE data_date = "${hivevar:load_dat}"  AND cur_per_ovrd_days>0 AND status_nograce NOT IN("逾期","冲销")' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '标准还款计划表当前本期逾期天数>0,本期还款状态（不考虑宽限期） 不为 "逾期"（剔除冲销）' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'cur_per_ovrd_days,status_nograce' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part3_temp_0007 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_repay_plan_detail宽限期逾期准确性校验' AS rule_name          -- 规则名称
   ,'标准还款计划表宽限期逾期（本期逾期状态（考虑宽限期）为正常，当前本期逾期天数），[宽限期最后一天] 是否< [data_date]' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_repay_plan_detail' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_loan_repay_plan_detail WHERE data_date = "${hivevar:load_dat}" AND status_nograce="逾期" AND status="正常" AND  cur_per_ovrd_days=0 AND lastly_grace_date>"${hivevar:load_dat}"' AS rule_content       --规则内容"
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '标准还款计划表宽限期逾期（本期逾期状态（考虑宽限期）为正常，当前本期逾期天数=0），[宽限期最后一天] > [data_date]' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'status_nograce,status,cur_per_ovrd_days,lastly_grace_date' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part3_temp_0008 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_repay_plan_detail逾期状态借据与还款计划交叉校验(非ft)' AS rule_name          -- 规则名称
   ,'标准还款计划表同一借据下任一本期还款状态（不考虑宽限期）为‘逾期’，标准借据表的借据状态是否为‘逾期’' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'std' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_repay_plan_detail；std.st_loan_debit' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'双sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM (SELECT product_mark,business_no FROM std.st_loan_repay_plan_detail WHERE data_date = "${hivevar:load_dat}" AND product_mark<>"ft" AND status_nograce="逾期" GROUP BY product_mark,business_no)t1 JOIN (SELECT business_no,loan_state FROM std.st_loan_debit WHERE data_date = "${hivevar:load_dat}" AND product_mark<>"ft" AND loan_state NOT IN("逾期","非应计"))t2 ON t1.business_no=t2.business_no' AS rule_content       --规则内容"
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '标准还款计划表同一借据下任一本期还款状态（不考虑宽限期）为‘逾期’，标准借据表的借据状态不为‘逾期’' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'status_nograce，loan_state' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part3_temp_0009 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_repay_plan_detail逾期状态借据与还款计划交叉校验(ft)' AS rule_name          -- 规则名称
   ,'标准还款计划表同一借据下任一本期还款状态（不考虑宽限期）为‘逾期’，标准借据表的借据状态是否为‘逾期’，逾期天数是否在1天以内' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'std' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_repay_plan_detail；std.st_loan_debit' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'双sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM (SELECT product_mark,business_no FROM std.st_loan_repay_plan_detail WHERE data_date = "${hivevar:load_dat}" AND product_mark="ft" AND  status_nograce="逾期" GROUP BY product_mark,business_no)t1 JOIN (SELECT business_no,loan_state FROM std.st_loan_debit WHERE data_date = "${hivevar:load_dat}" AND  product_mark="ft" AND loan_state NOT IN("逾期","非应计") AND cur_ovd_days>1 )t2 ON t1.business_no=t2.business_no' AS rule_content       --规则内容"
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   ,CASE WHEN cnt > 0 THEN '标准还款计划表同一借据下任一本期还款状态（不考虑宽限期）为‘逾期’，标准借据表的借据状态不为‘逾期’且逾期天数大于1' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'status_nograce，loan_state' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part3_temp_0010 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_repay_plan_detail应还本金与实还本金勾稽校验' AS rule_name          -- 规则名称
   ,'标准还款计划表本期还款状态为结清，应还本金是否等于实还本金' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_repay_plan_detail' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_loan_repay_plan_detail WHERE data_date = "${hivevar:load_dat}" AND status="结清" AND repay_should_cptl_amt<>repay_cptl_amt' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '标准还款计划表本期还款状态为结清，应还本金不等于实还本金' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'status,repay_should_cptl_amt,repay_cptl_amt ' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part3_temp_0011 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_repay_plan_detail应还利息与实还利息勾稽校验' AS rule_name          -- 规则名称
   ,'标准还款计划表本期还款状态为结清，实还日期大于等于应还日期（不考虑提前还款），应还利息是否等于实还利息+减免利息' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_repay_plan_detail' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_loan_repay_plan_detail WHERE data_date = "${hivevar:load_dat}" AND status="结清" AND (receipt_date>=repay_should_date AND product_mark<>"ft" OR receipt_date>repay_should_date AND product_mark="ft") AND repay_should_intr_amt<>repay_intr_amt+exempt_intr_amt' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '标准还款计划表本期还款状态为结清，实还日期大于等于应还日期（不考虑提前还款），应还利息不等于实还利息+减免利息' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'receipt_date,repay_should_date,repay_should_intr_amt,repay_intr_amt+exempt_intr_amt' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part3_temp_0012 t1
;


INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part3')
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
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_repay_plan_detail应还罚息与实还罚息勾稽校验' AS rule_name          -- 规则名称
   ,'标准还款计划表本期还款状态为结清，实还日期大于等于应还日期（不考虑提前还款），应还罚息是否等于实还罚息+减免罚息' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_repay_plan_detail' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_loan_repay_plan_detail WHERE data_date = "${hivevar:load_dat}" AND status="结清" AND receipt_date>=repay_should_date AND repay_should_dflt_intr_amt<>repay_dflt_intr_amt+exempt_dflt_intr_amt' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '标准还款计划表本期还款状态为结清，实还日期大于等于应还日期（不考虑提前还款），应还罚息不等于实还罚息+减免罚息' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'receipt_date,repay_should_date,repay_should_dflt_intr_amt,repay_dflt_intr_amt,exempt_dflt_intr_amt' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part3_temp_0013 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time                      -- 数据加载时间
   ,'公共模型_st_loan_repay_plan_detail应还复利与实还复利勾稽校验' AS rule_name          -- 规则名称
   ,'标准还款计划表本期还款状态为结清，实还日期大于等于应还日期（不考虑提前还款），应还复利是否等于实还复利+减免复利' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_repay_plan_detail' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_loan_repay_plan_detail WHERE data_date = "${hivevar:load_dat}" AND status="结清" AND receipt_date>=repay_should_date AND repay_should_cmpd_intr_amt<>repay_cmpd_intr_amt+exempt_cmpd_intr_amt' AS rule_content       --规则内容"
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '标准还款计划表本期还款状态为结清，实还日期大于等于应还日期（不考虑提前还款），应还复利不等于实还复利+减免复利' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'receipt_date,repay_should_date,repay_should_cmpd_intr_amt,repay_cmpd_intr_amt,exempt_cmpd_intr_amt' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part3_temp_0014 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_repay_plan_detail结清状态和回收日期勾稽校验' AS rule_name          -- 规则名称
   ,'标准还款计划表本期还款状态为结清，回收日期是否为空' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_repay_plan_detail' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_loan_repay_plan_detail  t1 WHERE data_date = "${hivevar:load_dat}" AND status="结清" AND NVL(receipt_date,"")=""  AND NVL(repay_should_cptl_amt,0)+NVL(repay_should_intr_amt,0)+NVL(repay_should_dflt_intr_amt,0)+NVL(repay_should_cmpd_intr_amt,0)+NVL(repay_should_fee_amt,0)>0  AND NOT EXISTS(SELECT 1 FROM std.sp_ula_upright_acc_loan_detail_f t2 WHERE t2.subsidy_int_flag="1" AND t1.business_no=t2.loan_id )  --排除hs2的贴息部分' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '标准还款计划表本期还款状态为结清，回收日期为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'status,receipt_date' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part3_temp_0015 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_repay_plan_detail结清状态借据与还款计划交叉校验' AS rule_name          -- 规则名称
   ,'标准还款计划表同一借据下任一期[本期状态]<>结清，借据表[借据状态]是否为结清' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'std' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_repay_plan_detail；std.st_loan_debit' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'双sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM (SELECT product_mark,business_no FROM std.st_loan_repay_plan_detail WHERE data_date = "${hivevar:load_dat}" AND status_nograce NOT IN("结清","冲销") AND NVL(repay_should_cptl_amt,0)+NVL(repay_should_intr_amt,0)+NVL(repay_should_dflt_intr_amt,0)+NVL(repay_should_cmpd_intr_amt,0)+NVL(repay_should_fee_amt,0)>0 GROUP BY product_mark,business_no)t1 JOIN (SELECT business_no,loan_state FROM std.st_loan_debit WHERE data_date = "${hivevar:load_dat}" AND loan_state="结清")t2 ON t1.business_no=t2.business_no' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '标准还款计划表同一借据下任一期[本期状态]<>结清，借据表[借据状态]为结清' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'status_nograce，loan_state' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part3_temp_0016 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_repay_detail唯一性校验' AS rule_name          -- 规则名称
   ,'标准还款流水business_no,period、serial_no 业务主键是否重复' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_repay_detail' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM (SELECT business_no,period,serial_no,repayment_plan_no,COUNT(*) FROM std.st_loan_repay_detail t WHERE data_date = "${hivevar:load_dat}" GROUP BY business_no,period,serial_no,repayment_plan_no HAVING COUNT(*)>1)t1' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '标准还款流水表数据重复' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part3_temp_0017 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_repay_detail非空校验' AS rule_name          -- 规则名称
   ,'标准还款流水表数量是否0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_repay_detail' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_loan_repay_detail WHERE data_date = "${hivevar:load_dat}"' AS rule_content       --规则内容
   ,'=' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt = 0 THEN '标准还款流水表数据为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part3_temp_0018 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_repay_detail实还日期准确性校验' AS rule_name          -- 规则名称
   ,'[实还日期repay_date] > [data_date]' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_repay_detail' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_loan_repay_detail WHERE data_date = "${hivevar:load_dat}" AND repay_date>data_date' AS rule_content       --规则内容"
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '标准还款流水表[实还日期repay_date] > [data_date]' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'repay_date' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part3_temp_0019 t1
;


-- 输出加工完成事件
INSERT OVERWRITE DIRECTORY '/user/etl/ctl/smart/adm_opt/quality/OK/${hivevar:load_dat}/quality_monitor_report_dd_part3' SELECT '';



