-- 目 标 表:
--           [adm_opt.quality_monitor_report_dd][质量监控报表]
-- 源 表 名:
--           [adm_opt.biz_assets_lblt_stts_dd][主要业务资产&负债统计表]
--           [adm_opt.screen_cust_stts_dd][主要业务客户统计表]
--           [adm_opt.screen_loan_stts_dd][贷款业务统计表]
--           [adm_opt.screen_real_economy_info_dd][实体经济业务信息]
--           [adm_opt.screen_loan_apply_info_dd][贷款申请信息明细]
--           [adm_opt.screen_loan_cust_portrait_dd][贷款客户画像]
--           [std.sp_eas001_t_gl_voucher_a][]
--           [std.sp_eas001_t_gl_voucherentry_a][]
--           [std.sp_eas001_t_bd_accountview_a][]
-- 源表码值：
-- 加载策略: [01] (注,00:其他 01:覆盖,02:更新,03:追加,04:拉链)
-- 保留策略：30天 (1天,5天,10天,1月,3月,6月,12月,18月,24月)
-- 运行周期: [1] (注, 1:天,2:星期,3:旬,4:月,5:季,6:半年,7:年，00:其他)
-- 脚本功能: 源表数据抽数加工至目标表
-- 创建时间: 2023-09-25
-- 保障时间: [07:30][08:00][][]
-- 行内负责人: 李丹妮
-- 文 件 名: quality_monitor_report_dd_part1.sql
-- 作    者: liqianfeng
-- 需 求 方: 模型
-- 修改记录:
-- 20231019 linjilu 修改告警内容仅在命中时显示
-- 20231108 linjilu 修改对比关系
-- 20231129 linjilu 融资保理总账排除福费廷三级科目 11701005
-- ----------------------------------------------------------------------------






-- 清空
ALTER TABLE adm_opt.quality_monitor_report_dd DROP IF EXISTS PARTITION(data_date = '${hivevar:load_dat}',partition_flag='part1');
ALTER TABLE adm_opt.quality_monitor_report_dd ADD IF NOT EXISTS PARTITION(data_date = '${hivevar:load_dat}',partition_flag='part1');


-- 全行大屏_biz_assets_lblt_stts_dd_表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part1_temp_0001;
CREATE TABLE adm_opt.quality_monitor_report_dd_part1_temp_0001 AS
SELECT COUNT(1) AS cnt FROM adm_opt.biz_assets_lblt_stts_dd WHERE data_date = '${hivevar:load_dat}'
;

-- 全行大屏_screen_cust_stts_dd_表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part1_temp_0002;
CREATE TABLE adm_opt.quality_monitor_report_dd_part1_temp_0002 AS
SELECT COUNT(1) AS cnt FROM adm_opt.screen_cust_stts_dd WHERE data_date = '${hivevar:load_dat}'
;

-- 全行大屏_screen_loan_stts_dd_表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part1_temp_0003;
CREATE TABLE adm_opt.quality_monitor_report_dd_part1_temp_0003 AS
SELECT COUNT(1) AS cnt FROM adm_opt.screen_loan_stts_dd WHERE data_date = '${hivevar:load_dat}'
;

-- 全行大屏_screen_real_economy_info_dd_表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part1_temp_0004;
CREATE TABLE adm_opt.quality_monitor_report_dd_part1_temp_0004 AS
SELECT COUNT(1) AS cnt FROM adm_opt.screen_real_economy_info_dd WHERE data_date = '${hivevar:load_dat}'
;

-- 全行大屏_screen_loan_apply_info_dd_表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part1_temp_0005;
CREATE TABLE adm_opt.quality_monitor_report_dd_part1_temp_0005 AS
SELECT COUNT(1) AS cnt FROM adm_opt.screen_loan_apply_info_dd WHERE data_date = '${hivevar:load_dat}'
;

-- 全行大屏_screen_loan_cust_portrait_dd_表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part1_temp_0006;
CREATE TABLE adm_opt.quality_monitor_report_dd_part1_temp_0006 AS
SELECT COUNT(1) AS cnt FROM adm_opt.screen_loan_cust_portrait_dd WHERE data_date = '${hivevar:load_dat}'
;

-- 全行大屏_biz_assets_lblt_stts_dd_资产总额准确性
DROP TABLE adm_opt.quality_monitor_report_dd_part1_temp_0007;
CREATE TABLE adm_opt.quality_monitor_report_dd_part1_temp_0007 AS
SELECT COUNT(1) AS cnt FROM adm_opt.biz_assets_lblt_stts_dd WHERE data_date = '${hivevar:load_dat}' AND COALESCE(assets_amt,0)<=COALESCE(loan_actl_bal,0)
;




-- 全行大屏_biz_assets_lblt_stts_dd_负债总额准确性
DROP TABLE adm_opt.quality_monitor_report_dd_part1_temp_0008;
CREATE TABLE adm_opt.quality_monitor_report_dd_part1_temp_0008 AS
SELECT COUNT(1) AS cnt FROM adm_opt.biz_assets_lblt_stts_dd WHERE data_date = '${hivevar:load_dat}' AND COALESCE(lblt_amt,0)<=COALESCE(rb_actl_bal,0)
;

-- 全行大屏_biz_assets_lblt_stts_dd_累计放款金额(不含票据)准确性
DROP TABLE adm_opt.quality_monitor_report_dd_part1_temp_0009;
CREATE TABLE adm_opt.quality_monitor_report_dd_part1_temp_0009 AS
SELECT COALESCE(t1.acml_loan_amt,0) - COALESCE(t2.loan_amt_to_bc,0) AS diff_loan_amt FROM (SELECT SUM(COALESCE(acml_loan_amt,0)) AS acml_loan_amt FROM adm_opt.biz_assets_lblt_stts_dd WHERE data_date = '${hivevar:load_dat}') t1 LEFT JOIN (SELECT SUM(COALESCE(loan_amt_to_b,0)+ COALESCE(loan_amt_to_c,0)) AS loan_amt_to_bc FROM adm_opt.screen_loan_stts_dd WHERE data_date = '${hivevar:load_dat}') t2 ON 1=1
;

-- 全行大屏_screen_loan_stts_dd_贷款时点余额(不含票据)准确性
DROP TABLE adm_opt.quality_monitor_report_dd_part1_temp_0010;
CREATE TABLE adm_opt.quality_monitor_report_dd_part1_temp_0010 AS
SELECT COALESCE(t1.loan_actl_bal,0) - COALESCE(t2.loan_bal_to_bc,0) AS diff_loan_bal FROM (SELECT NVL(ABS(SUM(CASE t2.fentrydc WHEN 0 THEN foriginalamount ELSE 0 END) - SUM(CASE t2.fentrydc WHEN 1 THEN foriginalamount ELSE 0 END)), 0) AS loan_actl_bal FROM std.sp_eas001_t_gl_voucher_a t1 LEFT JOIN std.sp_eas001_t_gl_voucherentry_a t2 ON t1.fid = t2.fbillid WHERE t2.faccountid IN (SELECT fid FROM std.sp_eas001_t_bd_accountview_a WHERE (fnumber LIKE '1140%' OR fnumber LIKE '1150%' OR fnumber LIKE '1215%' OR fnumber LIKE '1220%' OR fnumber LIKE '1170%') AND fnumber NOT IN('11701005'))) t1 LEFT JOIN (SELECT SUM(COALESCE(loan_bal_to_b,0)+ COALESCE(loan_bal_to_c,0)) AS loan_bal_to_bc FROM adm_opt.screen_loan_stts_dd WHERE data_date = '${hivevar:load_dat}') t2 ON 1=1
;

-- 全行大屏_screen_cust_stts_dd_累计服务客户数准确性
DROP TABLE adm_opt.quality_monitor_report_dd_part1_temp_0011;
CREATE TABLE adm_opt.quality_monitor_report_dd_part1_temp_0011 AS
SELECT COALESCE(whl_bank_cust_cnt,0) - (COALESCE(loan_cust_cnt,0) + COALESCE(rb_cust_cnt,0) + COALESCE(trans_cust_cnt,0)) AS diff_cnt FROM adm_opt.screen_cust_stts_dd WHERE data_date = '${hivevar:load_dat}'
;

-- 全行大屏_screen_cust_stts_dd_累计服务小微客户数准确性
DROP TABLE adm_opt.quality_monitor_report_dd_part1_temp_0012;
CREATE TABLE adm_opt.quality_monitor_report_dd_part1_temp_0012 AS
SELECT COALESCE(small_micro_cust_cnt,0) - COALESCE(loan_cust_cnt,0) AS diff_cnt FROM adm_opt.screen_cust_stts_dd WHERE data_date = '${hivevar:load_dat}'
;

-- 全行大屏_screen_cust_stts_dd_累计服务本地客户数准确性
DROP TABLE adm_opt.quality_monitor_report_dd_part1_temp_0013;
CREATE TABLE adm_opt.quality_monitor_report_dd_part1_temp_0013 AS
SELECT COALESCE(local_cust_cnt,0) - COALESCE(loan_cust_cnt,0) AS diff_cnt FROM adm_opt.screen_cust_stts_dd WHERE data_date = '${hivevar:load_dat}'
;

-- 全行大屏_screen_cust_stts_dd_累计服务实体客户数准确性
DROP TABLE adm_opt.quality_monitor_report_dd_part1_temp_0014;
CREATE TABLE adm_opt.quality_monitor_report_dd_part1_temp_0014 AS
SELECT COALESCE(real_eco_cust_cnt,0) - COALESCE(loan_cust_cnt,0) AS diff_cnt FROM adm_opt.screen_cust_stts_dd WHERE data_date = '${hivevar:load_dat}'
;



INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part1')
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
   ,'全行大屏_biz_assets_lblt_stts_dd_表非空校验' AS rule_name          -- '规则名称'
   ,'主要业务资产&负债统计表是否为空' AS rule_dscr          -- '规则描述'
   ,'全行大屏' AS rule_belong        -- '规则归属'
   ,'adm_opt' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'adm_opt.biz_assets_lblt_stts_dd' AS rule_table         -- '规则表名'
   ,'表级基础校验' AS check_type         -- '校验类型'
   ,'单sql校验' AS rule_type          -- '规则类型'
   ,'SELECT COUNT(1) FROM adm_opt.biz_assets_lblt_stts_dd WHERE data_date = "${hivevar:load_dat}"' AS rule_content       -- '规则内容'
   ,'=' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   ,CASE WHEN cnt = 0 THEN '主要业务资产&负债统计表为空' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'ALL' AS related_fields     -- '涉及字段'
   ,'表级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part1_temp_0001 t1

UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'全行大屏_screen_cust_stts_dd_表非空校验' AS rule_name          -- '规则名称'
   ,'主要业务客户统计表是否为空' AS rule_dscr          -- '规则描述'
   ,'全行大屏' AS rule_belong        -- '规则归属'
   ,'adm_opt' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'adm_opt.screen_cust_stts_dd' AS rule_table         -- '规则表名'
   ,'表级基础校验' AS check_type         -- '校验类型'
   ,'单sql校验' AS rule_type          -- '规则类型'
   ,'SELECT COUNT(1) FROM adm_opt.screen_cust_stts_dd WHERE data_date = "${hivevar:load_dat}"' AS rule_content       -- '规则内容'
   ,'=' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   , CASE WHEN cnt = 0 THEN '主要业务客户统计表为空' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'ALL' AS related_fields     -- '涉及字段'
   ,'表级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part1_temp_0002 t1

UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'全行大屏_screen_loan_stts_dd_表非空校验' AS rule_name          -- '规则名称'
   ,'贷款业务统计表是否为空' AS rule_dscr          -- '规则描述'
   ,'全行大屏' AS rule_belong        -- '规则归属'
   ,'adm_opt' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'adm_opt.screen_loan_stts_dd' AS rule_table         -- '规则表名'
   ,'表级基础校验' AS check_type         -- '校验类型'
   ,'单sql校验' AS rule_type          -- '规则类型'
   ,'SELECT COUNT(1) FROM adm_opt.screen_loan_stts_dd WHERE data_date = "${hivevar:load_dat}"' AS rule_content       -- '规则内容'
   ,'=' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   , CASE WHEN cnt = 0 THEN '贷款业务统计表为空' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'ALL' AS related_fields     -- '涉及字段'
   ,'表级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part1_temp_0003 t1

UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'全行大屏_screen_real_economy_info_dd_表非空校验' AS rule_name          -- '规则名称'
   ,'实体经济业务信息表是否为空' AS rule_dscr          -- '规则描述'
   ,'全行大屏' AS rule_belong        -- '规则归属'
   ,'adm_opt' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'adm_opt.screen_real_economy_info_dd' AS rule_table         -- '规则表名'
   ,'表级基础校验' AS check_type         -- '校验类型'
   ,'单sql校验' AS rule_type          -- '规则类型'
   ,'SELECT COUNT(1) FROM adm_opt.screen_real_economy_info_dd WHERE data_date = "${hivevar:load_dat}"' AS rule_content       -- '规则内容'
   ,'=' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   , CASE WHEN cnt = 0 THEN '实体经济业务信息表为空' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'ALL' AS related_fields     -- '涉及字段'
   ,'表级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part1_temp_0004 t1

UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'全行大屏_screen_loan_apply_info_dd_表非空校验' AS rule_name          -- '规则名称'
   ,'贷款申请信息明细表是否为空' AS rule_dscr          -- '规则描述'
   ,'全行大屏' AS rule_belong        -- '规则归属'
   ,'adm_opt' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'adm_opt.screen_loan_apply_info_dd' AS rule_table         -- '规则表名'
   ,'表级基础校验' AS check_type         -- '校验类型'
   ,'单sql校验' AS rule_type          -- '规则类型'
   ,'SELECT COUNT(1) FROM adm_opt.screen_loan_apply_info_dd WHERE data_date = "${hivevar:load_dat}"' AS rule_content       -- '规则内容'
   ,'=' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   , CASE WHEN cnt = 0 THEN '贷款申请信息明细表为空' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'ALL' AS related_fields     -- '涉及字段'
   ,'表级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part1_temp_0005 t1

UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'全行大屏_screen_loan_cust_portrait_dd_表非空校验' AS rule_name          -- '规则名称'
   ,'贷款客户画像表是否为空' AS rule_dscr          -- '规则描述'
   ,'全行大屏' AS rule_belong        -- '规则归属'
   ,'adm_opt' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'adm_opt.screen_loan_cust_portrait_dd' AS rule_table         -- '规则表名'
   ,'表级基础校验' AS check_type         -- '校验类型'
   ,'单sql校验' AS rule_type          -- '规则类型'
   ,'SELECT COUNT(1) FROM adm_opt.screen_loan_cust_portrait_dd WHERE data_date = "${hivevar:load_dat}"' AS rule_content       -- '规则内容'
   ,'=' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   , CASE WHEN cnt = 0 THEN '贷款客户画像表为空' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'ALL' AS related_fields     -- '涉及字段'
   ,'表级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part1_temp_0006 t1

UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'全行大屏_biz_assets_lblt_stts_dd_资产总额准确性' AS rule_name          -- '规则名称'
   ,'资产总额是否大于贷款时点余额' AS rule_dscr          -- '规则描述'
   ,'全行大屏' AS rule_belong        -- '规则归属'
   ,'adm_opt' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'adm_opt.biz_assets_lblt_stts_dd' AS rule_table         -- '规则表名'
   ,'财务总分校验' AS check_type         -- '校验类型'
   ,'单sql校验' AS rule_type          -- '规则类型'
   ,'SELECT COUNT(1) AS cnt FROM adm_opt.biz_assets_lblt_stts_dd WHERE data_date = "${hivevar:load_dat}" AND COALESCE(assets_amt,0)<=COALESCE(loan_actl_bal,0)' AS rule_content       -- '规则内容'
   ,'>' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   , CASE WHEN cnt > 0 THEN '资产总额小于等于贷款时点余额' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'assets_amt' AS related_fields     -- '涉及字段'
   ,'字段级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part1_temp_0007 t1
;


INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part1')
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
   ,'全行大屏_biz_assets_lblt_stts_dd_负债总额准确性' AS rule_name          -- '规则名称'
   ,'负债总额是否大于存款时点余额' AS rule_dscr          -- '规则描述'
   ,'全行大屏' AS rule_belong        -- '规则归属'
   ,'adm_opt' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'adm_opt.biz_assets_lblt_stts_dd' AS rule_table         -- '规则表名'
   ,'财务总分校验' AS check_type         -- '校验类型'
   ,'单sql校验' AS rule_type          -- '规则类型'
   ,'SELECT COUNT(1) AS cnt FROM adm_opt.biz_assets_lblt_stts_dd WHERE data_date = "${hivevar:load_dat}" AND COALESCE(lblt_amt,0)<=COALESCE(rb_actl_bal,0)' AS rule_content       -- '规则内容'
   ,'>' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   , CASE WHEN cnt > 0 THEN '负债总额小于等于存款时点余额' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'lblt_amt' AS related_fields     -- '涉及字段'
   ,'字段级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part1_temp_0008 t1

UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'全行大屏_biz_assets_lblt_stts_dd_累计放款金额(不含票据)准确性' AS rule_name          -- '规则名称'
   ,'累计放款金额是否等于B端贷款放款+C端贷款放款' AS rule_dscr          -- '规则描述'
   ,'全行大屏' AS rule_belong        -- '规则归属'
   ,'adm_opt' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'adm_opt.biz_assets_lblt_stts_dd；adm_opt.screen_loan_stts_dd' AS rule_table         -- '规则表名'
   ,'信贷核算校验' AS check_type         -- '校验类型'
   ,'双sql校验' AS rule_type          -- '规则类型'
   ,'SELECT SUM(COALESCE(acml_loan_amt,0)) AS acml_loan_amt FROM adm_opt.biz_assets_lblt_stts_dd WHERE data_date = "${hivevar:load_dat}"；SELECT SUM(COALESCE(loan_amt_to_b,0)+ COALESCE(loan_amt_to_c,0)) AS loan_amt_to_bc FROM adm_opt.screen_loan_stts_dd WHERE data_date = "${hivevar:load_dat}"' AS rule_content       -- '规则内容'
   ,'<>' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   , CASE WHEN diff_loan_amt<>0 THEN '累计放款金额不等于B端贷款放款+C端贷款放款' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN diff_loan_amt<>0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'acml_loan_amt；loan_amt_to_b；loan_amt_to_c' AS related_fields     -- '涉及字段'
   ,'字段级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'

FROM adm_opt.quality_monitor_report_dd_part1_temp_0009 t1

UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'全行大屏_screen_loan_stts_dd_贷款时点余额(不含票据)准确性' AS rule_name          -- '规则名称'
   ,'B端贷款余额+C端贷款余额是否等于贷款时点余额(不含票据)' AS rule_dscr          -- '规则描述'
   ,'全行大屏' AS rule_belong        -- '规则归属'
   ,'adm_opt' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'adm_opt.screen_loan_stts_dd' AS rule_table         -- '规则表名'
   ,'财务总分校验' AS check_type         -- '校验类型'
   ,'双sql校验' AS rule_type          -- '规则类型'
   ,'SELECT NVL(ABS(SUM(CASE t2.fentrydc WHEN 0 THEN foriginalamount ELSE 0 END) - SUM(CASE t2.fentrydc WHEN 1 THEN foriginalamount ELSE 0 END)), 0) AS loan_actl_bal FROM std.sp_eas001_t_gl_voucher_a t1 LEFT JOIN std.sp_eas001_t_gl_voucherentry_a t2 ON t1.fid = t2.fbillid WHERE t2.faccountid IN (SELECT fid FROM std.sp_eas001_t_bd_accountview_a WHERE (fnumber LIKE "1140%" OR fnumber LIKE "1150%" OR fnumber LIKE "1215%" OR fnumber LIKE "1220%" OR fnumber LIKE "1170%") AND fnumber NOT IN("11701005"))；SELECT SUM(COALESCE(loan_bal_to_b,0)+ COALESCE(loan_bal_to_c,0)) AS loan_bal_to_bc FROM adm_opt.screen_loan_stts_dd WHERE data_date = "${hivevar:load_dat}"' AS rule_content       -- '规则内容'
   ,'<>' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   ,CASE WHEN diff_loan_bal<>0 THEN 'B端贷款余额+C端贷款余额不等于贷款时点余额(不含票据）' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN diff_loan_bal<>0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'loan_bal_to_b；loan_bal_to_c' AS related_fields     -- '涉及字段'
   ,'字段级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part1_temp_0010 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'全行大屏_screen_cust_stts_dd_累计服务客户数准确性' AS rule_name          -- '规则名称'
   ,'累计服务客户数是否小于等于贷款客户数+存款客户数+交易客户数' AS rule_dscr          -- '规则描述'
   ,'全行大屏' AS rule_belong        -- '规则归属'
   ,'adm_opt' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'adm_opt.screen_cust_stts_dd' AS rule_table         -- '规则表名'
   ,'客户信息校验' AS check_type         -- '校验类型'
   ,'单sql校验' AS rule_type          -- '规则类型'
   ,'SELECT COALESCE(whl_bank_cust_cnt,0) - (COALESCE(loan_cust_cnt,0) + COALESCE(rb_cust_cnt,0) + COALESCE(trans_cust_cnt,0)) AS diff_cnt FROM adm_opt.screen_cust_stts_dd WHERE data_date = "${hivevar:load_dat}"' AS rule_content       -- '规则内容'
   ,'>' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   , CASE WHEN diff_cnt > 0 THEN '累计服务客户数大于贷款客户数+存款客户数+交易客户数' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN diff_cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'whl_bank_cust_cnt' AS related_fields     -- '涉及字段'
   ,'字段级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part1_temp_0011 t1

UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'全行大屏_screen_cust_stts_dd_累计服务小微客户数准确性' AS rule_name          -- '规则名称'
   ,'累计服务小微客户数是否小于贷款客户数' AS rule_dscr          -- '规则描述'
   ,'全行大屏' AS rule_belong        -- '规则归属'
   ,'adm_opt' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'adm_opt.screen_cust_stts_dd' AS rule_table         -- '规则表名'
   ,'客户信息校验' AS check_type         -- '校验类型'
   ,'单sql校验' AS rule_type          -- '规则类型'
   ,'SELECT COALESCE(small_micro_cust_cnt,0) - COALESCE(loan_cust_cnt,0) AS diff_cnt FROM adm_opt.screen_cust_stts_dd WHERE data_date = "${hivevar:load_dat}"' AS rule_content       -- '规则内容'
   ,'>=' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   , CASE WHEN diff_cnt >= 0 THEN '累计服务小微客户数大于等于贷款客户数' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN diff_cnt >= 0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'small_micro_cust_cnt' AS related_fields     -- '涉及字段'
   ,'字段级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part1_temp_0012 t1

UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'全行大屏_screen_cust_stts_dd_累计服务本地客户数准确性' AS rule_name          -- '规则名称'
   ,'累计服务本地客户数是否小于贷款客户数' AS rule_dscr          -- '规则描述'
   ,'全行大屏' AS rule_belong        -- '规则归属'
   ,'adm_opt' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'adm_opt.screen_cust_stts_dd' AS rule_table         -- '规则表名'
   ,'客户信息校验' AS check_type         -- '校验类型'
   ,'单sql校验' AS rule_type          -- '规则类型'
   ,'SELECT COALESCE(local_cust_cnt,0) - COALESCE(loan_cust_cnt,0) AS diff_cnt FROM adm_opt.screen_cust_stts_dd WHERE data_date = "${hivevar:load_dat}"' AS rule_content       -- '规则内容'
   ,'>=' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   , CASE WHEN diff_cnt >= 0 THEN '累计服务本地客户数大于等于贷款客户数' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN diff_cnt >= 0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'local_cust_cnt' AS related_fields     -- '涉及字段'
   ,'字段级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part1_temp_0013 t1

UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'全行大屏_screen_cust_stts_dd_累计服务实体客户数准确性' AS rule_name          -- '规则名称'
   ,'累计服务实体客户数是否小于贷款客户数' AS rule_dscr          -- '规则描述'
   ,'全行大屏' AS rule_belong        -- '规则归属'
   ,'adm_opt' AS rule_db1           -- '规则库名1（主体）'
   ,'' AS rule_db2           -- '规则库名2'
   ,'' AS rule_db3           -- '规则库名3'
   ,'adm_opt.screen_cust_stts_dd' AS rule_table         -- '规则表名'
   ,'客户信息校验' AS check_type         -- '校验类型'
   ,'单sql校验' AS rule_type          -- '规则类型'
   ,'SELECT COALESCE(real_eco_cust_cnt,0) - COALESCE(loan_cust_cnt,0) AS diff_cnt FROM adm_opt.screen_cust_stts_dd WHERE data_date = "${hivevar:load_dat}"' AS rule_content       -- '规则内容'
   ,'>=' AS contrast_type      -- '对比关系'
   ,'0' AS contrast_value     -- '对比值'
   ,'启动' AS rule_status        -- '规则状态'
   ,'高' AS rule_level         -- '规则等级'
   ,'强2' AS strong_weak        -- '强弱规则'
   , CASE WHEN diff_cnt >= 0 THEN '累计服务实体客户数大于等于贷款客户数' ELSE '' END AS alarm_content      -- '告警内容'
   ,(CASE WHEN diff_cnt >= 0 THEN '1' ELSE '0' END) AS alarm_falg         -- '告警标识（1-命中，0-未命中）'
   ,'' AS notice_type        -- '通知类型'
   ,'real_eco_cust_cnt' AS related_fields     -- '涉及字段'
   ,'字段级' AS monitor_objects    -- '监控对象'
   ,'李丹妮' AS director           -- '负责人'
FROM adm_opt.quality_monitor_report_dd_part1_temp_0014 t1
;

-- 输出加工完成事件
INSERT OVERWRITE DIRECTORY '/user/etl/ctl/smart/adm_opt/quality/OK/${hivevar:load_dat}/quality_monitor_report_dd_part1' SELECT '';



