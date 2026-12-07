-- 目 标 表:
--           [adm_opt.quality_monitor_report_dd][质量监控报表]
-- 源 表 名:
--           [std.st_fin_buy_info][理财购入模型表]
--           [std.st_fin_dividend_info][代销理财分红模型表]
--           [std.st_fin_redeem_info][代销理财赎回模型表]
--           [std.st_fin_product_info][代销理财产品表]
-- 源表码值：
-- 加载策略: [01] (注,00:其他 01:覆盖,02:更新,03:追加,04:拉链)
-- 保留策略：30天 (1天,5天,10天,1月,3月,6月,12月,18月,24月)
-- 运行周期: [1] (注, 1:天,2:星期,3:旬,4:月,5:季,6:半年,7:年，00:其他)
-- 脚本功能: 源表数据抽数加工至目标表
-- 创建时间: 2023-12-12
-- 保障时间: [07:30][08:30][][]
-- 行内负责人: 李丹妮
-- 文 件 名: quality_monitor_report_dd_part8.sql
-- 作    者: linjilu
-- 需 求 方: 模型
-- 修改记录:
-- ----------------------------------------------------------------------------







-- 清空
ALTER TABLE adm_opt.quality_monitor_report_dd DROP IF EXISTS PARTITION(data_date = '${hivevar:load_dat}',partition_flag='part8');
ALTER TABLE adm_opt.quality_monitor_report_dd ADD IF NOT EXISTS PARTITION(data_date = '${hivevar:load_dat}',partition_flag='part8');


-- 公共模型_st_fin_buy_info表唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part8_temp_0001;
CREATE TABLE adm_opt.quality_monitor_report_dd_part8_temp_0001 AS
SELECT COUNT(*) AS cnt FROM (SELECT cust_no,product_no,product_name,trans_no,COUNT(*) FROM std.st_fin_buy_info WHERE data_date = '${hivevar:load_dat}' GROUP BY cust_no,product_no,product_name,trans_no HAVING COUNT(*)>1)t1
;

-- 公共模型_st_fin_buy_info用户购买操作时间与资金划扣日期
DROP TABLE adm_opt.quality_monitor_report_dd_part8_temp_0002;
CREATE TABLE adm_opt.quality_monitor_report_dd_part8_temp_0002 AS
SELECT COUNT(*) AS cnt FROM std.st_fin_buy_info WHERE data_date = '${hivevar:load_dat}' AND buy_oprt_time>deduction_date
;

-- 公共模型_st_fin_buy_info交易金额异值校验
DROP TABLE adm_opt.quality_monitor_report_dd_part8_temp_0003;
CREATE TABLE adm_opt.quality_monitor_report_dd_part8_temp_0003 AS
SELECT COUNT(*) AS cnt FROM std.st_fin_buy_info WHERE data_date = '${hivevar:load_dat}' AND buy_amount<0
;

-- 公共模型_st_fin_redeem_info表唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part8_temp_0004;
CREATE TABLE adm_opt.quality_monitor_report_dd_part8_temp_0004 AS
SELECT COUNT(*) AS cnt FROM (SELECT cust_no,product_no,product_name,trans_no,COUNT(*) FROM std.st_fin_redeem_info WHERE data_date = '${hivevar:load_dat}' GROUP BY cust_no,product_no,product_name,trans_no HAVING COUNT(*)>1)t1
;

-- 公共模型_st_fin_redeem_info用户赎回操作时间与资金划扣日期
DROP TABLE adm_opt.quality_monitor_report_dd_part8_temp_0005;
CREATE TABLE adm_opt.quality_monitor_report_dd_part8_temp_0005 AS
SELECT COUNT(*) AS cnt FROM std.st_fin_redeem_info WHERE data_date = '${hivevar:load_dat}' AND redeem_oprt_time>deduction_date
;

-- 公共模型_st_fin_redeem_info交易金额异值校验
DROP TABLE adm_opt.quality_monitor_report_dd_part8_temp_0006;
CREATE TABLE adm_opt.quality_monitor_report_dd_part8_temp_0006 AS
SELECT COUNT(*) AS cnt FROM std.st_fin_redeem_info WHERE data_date = '${hivevar:load_dat}' AND redeem_amount<0
;

-- 公共模型_st_fin_redeem_info份额准确性校验    过滤掉分红再投 
DROP TABLE adm_opt.quality_monitor_report_dd_part8_temp_0007;
CREATE TABLE adm_opt.quality_monitor_report_dd_part8_temp_0007 AS
SELECT COUNT(*) AS cnt FROM (
SELECT t1.asset_no,buy_share+dividend_share-redeem_share AS diff_share
FROM 
(SELECT  asset_no,SUM(buy_share) buy_share FROM std.st_fin_buy_info WHERE data_date = '${hivevar:load_dat}' GROUP BY asset_no) t1 
JOIN
(SELECT  asset_no,SUM(dividend_share) dividend_share FROM std.st_fin_dividend_info WHERE data_date = '${hivevar:load_dat}' AND is_dividend_rein='N' GROUP BY asset_no) t2  ON t1.asset_no=t2.asset_no
JOIN 
(SELECT  asset_no,SUM(redeem_share) redeem_share FROM std.st_fin_redeem_info WHERE data_date = '${hivevar:load_dat}' GROUP BY asset_no)t3  ON t1.asset_no=t3.asset_no
)t1
WHERE diff_share<0
;

-- 公共模型_st_fin_dividend_info表唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part8_temp_0008;
CREATE TABLE adm_opt.quality_monitor_report_dd_part8_temp_0008 AS
SELECT COUNT(*) AS cnt FROM (SELECT cust_no,product_no,product_name,trans_no,COUNT(*) FROM std.st_fin_dividend_info WHERE data_date = '${hivevar:load_dat}' GROUP BY cust_no,product_no,product_name,trans_no HAVING COUNT(*)>1)t1
;

-- 公共模型_st_fin_dividend_info用户赎回操作时间与资金划扣日期
DROP TABLE adm_opt.quality_monitor_report_dd_part8_temp_0009;
CREATE TABLE adm_opt.quality_monitor_report_dd_part8_temp_0009 AS
SELECT COUNT(*) AS cnt FROM std.st_fin_dividend_info WHERE data_date = '${hivevar:load_dat}' AND dividendoprt_time>deduction_date
;
-- 公共模型_st_fin_dividend_info交易金额异值校验
DROP TABLE adm_opt.quality_monitor_report_dd_part8_temp_0010;
CREATE TABLE adm_opt.quality_monitor_report_dd_part8_temp_0010 AS
SELECT COUNT(*) AS cnt FROM std.st_fin_dividend_info WHERE data_date = '${hivevar:load_dat}' AND dividend_amount<0
;

-- 公共模型_st_fin_product_info表唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part8_temp_0011;
CREATE TABLE adm_opt.quality_monitor_report_dd_part8_temp_0011 AS
SELECT COUNT(*) AS cnt FROM (SELECT product_no,product_full_name,COUNT(*) FROM std.st_fin_product_info WHERE data_date = '${hivevar:load_dat}' GROUP BY product_no,product_full_name HAVING COUNT(*)>1)t1
;

-- 公共模型_st_fin_product_info表产品类型枚举值准确性校验 NONONO 有3条南银理财为空
DROP TABLE adm_opt.quality_monitor_report_dd_part8_temp_0012;
CREATE TABLE adm_opt.quality_monitor_report_dd_part8_temp_0012 AS
SELECT COUNT(*) AS cnt FROM std.st_fin_product_info    WHERE data_date = '${hivevar:load_dat}' AND  product_type NOT IN('6','7') AND product_no IS NOT NULL
;


INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part8')
(
    load_time          -- 数据加载时间
   ,rule_name          -- 规则名称
   ,rule_dscr          -- 规则描述
   ,rule_belong        -- 规则归属
   ,rule_db1           -- 规则库名1（主体）
   ,rule_db2           -- 规则库名2
   ,rule_db3           -- 规则库名3
   ,rule_table         -- 规则表名
   ,check_type         -- 校验类型
   ,rule_type          -- 规则类型
   ,rule_content       -- 规则内容
   ,contrast_type      -- 对比关系
   ,contrast_value     -- 对比值
   ,rule_status        -- 规则状态
   ,rule_level         -- 规则等级
   ,strong_weak        -- 强弱规则
   ,alarm_content      -- 告警内容
   ,alarm_falg         -- 告警标识（1-命中，0-未命中）
   ,notice_type        -- 通知类型
   ,related_fields     -- 涉及字段
   ,monitor_objects    -- 监控对象
   ,director           -- 负责人
)
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time                      -- 数据加载时间
   ,'公共模型_st_fin_buy_info表唯一性校验' AS rule_name          -- 规则名称
   ,'理财购买信息表cust_no,product_no,product_name,trans_no主键是否重复' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_fin_buy_info' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM (SELECT cust_no,product_no,product_name,trans_no,COUNT(*) FROM std.st_fin_buy_info WHERE data_date = "${hivevar:load_dat}" GROUP BY cust_no,product_no,product_name,trans_no HAVING COUNT(*)>1)t1' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '理财购买信息表主键重复' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part8_temp_0001 t1
UNION ALL 
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'公共模型_st_fin_buy_info用户购买操作时间与资金划扣日期' AS rule_name          -- 规则名称
   ,'理财购买信息表用户购买操作时间小于资金划扣日期' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_fin_buy_info' AS rule_table         -- 规则表名
   ,'理财信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_fin_buy_info WHERE data_date = "${hivevar:load_dat}" AND buy_oprt_time>deduction_date' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '理财购买信息表用户购买操作时间大于资金划扣日期' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'buy_oprt_time，deduction_date' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part8_temp_0002 t1
UNION ALL 
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'公共模型_st_fin_buy_info交易金额异值校验' AS rule_name          -- 规则名称
   ,'理财购买信息表交易金额是否小于0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_fin_buy_info' AS rule_table         -- 规则表名
   ,'理财信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_fin_buy_info WHERE data_date = "${hivevar:load_dat}" AND buy_amount<0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '理财购买信息表交易金额小于0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'buy_amount' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part8_temp_0003 t1
UNION ALL 
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'公共模型_st_fin_redeem_info表唯一性校验' AS rule_name          -- 规则名称
   ,'理财赎回信息表cust_no,product_no,product_name,trans_no主键是否重复' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_fin_redeem_info' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM (SELECT cust_no,product_no,product_name,trans_no,COUNT(*) FROM std.st_fin_redeem_info WHERE data_date = "${hivevar:load_dat}" GROUP BY cust_no,product_no,product_name,trans_no HAVING COUNT(*)>1)t1' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '理财赎回信息表主键重复' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part8_temp_0004 t1
UNION ALL 
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'公共模型_st_fin_redeem_info用户赎回操作时间与资金划扣日期' AS rule_name          -- 规则名称
   ,'理财赎回信息表用户赎回操作时间小于资金划扣日期' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_fin_redeem_info' AS rule_table         -- 规则表名
   ,'理财信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_fin_redeem_info WHERE data_date = "${hivevar:load_dat}" AND redeem_oprt_time>deduction_date' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '理财赎回信息表用户赎回操作时间大于资金划扣日期' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'redeem_oprt_time,deduction_date' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part8_temp_0005 t1
UNION ALL 
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'公共模型_st_fin_redeem_info交易金额异值校验' AS rule_name          -- 规则名称
   ,'理财赎回信息表交易金额是否小于0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_fin_redeem_info' AS rule_table         -- 规则表名
   ,'理财信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_fin_redeem_info WHERE data_date = "${hivevar:load_dat}" AND redeem_amount<0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '理财赎回信息表交易金额小于0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'redeem_amount' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part8_temp_0006 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'公共模型_st_fin_redeem_info份额准确性校验' AS rule_name          -- 规则名称
   ,'理财购买的份额（buy_share）+理财分红的份额(dividend_share)大于等于理财赎回的份额(redeem_share)' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'std' AS rule_db2           -- 规则库名2
   ,'std' AS rule_db3           -- 规则库名3
   ,'std.st_fin_buy_info,std.st_fin_dividend_info,std.st_fin_redeem_info' AS rule_table         -- 规则表名
   ,'理财信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM (SELECT t1.asset_no,buy_share+dividend_share-redeem_share AS diff_share FROM (SELECT  asset_no,SUM(buy_share) buy_share FROM std.st_fin_buy_info WHERE data_date = "${hivevar:load_dat}" GROUP BY asset_no) t1 JOIN (SELECT  asset_no,SUM(dividend_share) dividend_share FROM std.st_fin_dividend_info WHERE data_date = "${hivevar:load_dat}" AND is_dividend_rein="N" GROUP BY asset_no) t2  ON t1.asset_no=t2.asset_no JOIN (SELECT  asset_no,SUM(redeem_share) redeem_share FROM std.st_fin_redeem_info WHERE data_date = "${hivevar:load_dat}" GROUP BY asset_no)t3  ON t1.asset_no=t3.asset_no )t1 WHERE diff_share<0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '理财购买的份额（buy_share）+理财分红的份额(dividend_share)<理财赎回的份额(redeem_share)' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'buy_share,dividend_share,redeem_share' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part8_temp_0007 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'公共模型_st_fin_dividend_info表唯一性校验' AS rule_name          -- 规则名称
   ,'理财分红信息表cust_no,product_no,product_name,trans_no主键是否重复' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_fin_dividend_info' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM (SELECT cust_no,product_no,product_name,trans_no,COUNT(*) FROM std.st_fin_dividend_info WHERE data_date = "${hivevar:load_dat}" GROUP BY cust_no,product_no,product_name,trans_no HAVING COUNT(*)>1)t1' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '理财分红信息表主键重复' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part8_temp_0008 t1;


INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part8')
(
    load_time          -- 数据加载时间
   ,rule_name          -- 规则名称
   ,rule_dscr          -- 规则描述
   ,rule_belong        -- 规则归属
   ,rule_db1           -- 规则库名1（主体）
   ,rule_db2           -- 规则库名2
   ,rule_db3           -- 规则库名3
   ,rule_table         -- 规则表名
   ,check_type         -- 校验类型
   ,rule_type          -- 规则类型
   ,rule_content       -- 规则内容
   ,contrast_type      -- 对比关系
   ,contrast_value     -- 对比值
   ,rule_status        -- 规则状态
   ,rule_level         -- 规则等级
   ,strong_weak        -- 强弱规则
   ,alarm_content      -- 告警内容
   ,alarm_falg         -- 告警标识（1-命中，0-未命中）
   ,notice_type        -- 通知类型
   ,related_fields     -- 涉及字段
   ,monitor_objects    -- 监控对象
   ,director           -- 负责人
)
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'公共模型_st_fin_dividend_info用户赎回操作时间与资金划扣日期' AS rule_name          -- 规则名称
   ,'理财分红信息表用户分红操作时间小于资金划扣日期' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_fin_dividend_info' AS rule_table         -- 规则表名
   ,'理财信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_fin_dividend_info WHERE data_date = "${hivevar:load_dat}" AND dividendoprt_time>deduction_date' AS rule_content       --规则内容"
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '理财分红信息表用户分红操作时间>资金划扣日期' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'dividendoprt_time，deduction_date' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part8_temp_0009 t1
UNION ALL 
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'公共模型_st_fin_dividend_info交易金额异值校验' AS rule_name          -- 规则名称
   ,'理财分红信息表分红金额是否小于0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_fin_dividend_info' AS rule_table         -- 规则表名
   ,'理财信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_fin_dividend_info WHERE data_date = "${hivevar:load_dat}" AND dividend_amount<0' AS rule_content       --规则内容"
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '理财分红信息表分红金额小于0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'dividend_amount' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part8_temp_0010 t1
UNION ALL 
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'公共模型_st_fin_product_info表唯一性校验' AS rule_name          -- 规则名称
   ,'理财产品信息表product_no,product_full_name主键是否重复' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_fin_product_info' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM (SELECT product_no,product_full_name,COUNT(*) FROM std.st_fin_product_info WHERE data_date = "${hivevar:load_dat}" GROUP BY product_no,product_full_name HAVING COUNT(*)>1)t1' AS rule_content       --规则内容"
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '理财产品信息表主键重复' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part8_temp_0011 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'公共模型_st_fin_product_info表产品类型枚举值准确性校验' AS rule_name          -- 规则名称
   ,'理财产品信息表产品类型是否符合对应的枚举集合' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_fin_product_info' AS rule_table         -- 规则表名
   ,'理财信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_fin_product_info    WHERE data_date = "${hivevar:load_dat}"  AND  product_type NOT IN("6","7") AND product_no IS NOT NULL' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '理财产品信息表产品类型不符合对应的枚举集合' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'product_type' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part8_temp_0012 t1
;

-- 输出加工完成事件
INSERT OVERWRITE DIRECTORY '/user/etl/ctl/smart/adm_opt/quality/OK/${hivevar:load_dat}/quality_monitor_report_dd_part8' SELECT '';



