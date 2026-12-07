-- 目 标 表:
--           [adm_opt.quality_monitor_report_dd][质量监控报表]
-- 源 表 名:
--           [edw.dwd_evt_pt_trans_change_detail_di][新交易支付流水]
--           [edw.dwd_evt_behavior_web_usertrack_mes_loan_di][信贷场景用户旅程千人千链信息表]
--           [std.sp_inte_pay_withdraw_instruction_f][出金交易表]
--           [std.sp_inte_pay_deposit_instruction_f][入金类交易主表]
--           [std.sp_inte_pay_transfer_instruction_f][转账]
--           [std.sp_inte_pay_charge_a][计费信息]
--           [std.sp_inte_pay_refund_instruction_a][退款详情]
--           [std.sp_fm_account_service_ca_withdraw_instruction_f][出金指令表]
--           [std.std.sp_fm_account_service_ca_flush_instruction_a][冲销指令]
--           [std.sp_fm_account_service_ca_deposit_instruction_f][入金指令表]
--           [std.sp_fm_account_service_ca_subject_instruction_f][科目指令表]
--
-- 源表码值：
-- 加载策略: [01] (注,00:其他 01:覆盖,02:更新,03:追加,04:拉链)
-- 保留策略：30天 (1天,5天,10天,1月,3月,6月,12月,18月,24月)
-- 运行周期: [1] (注, 1:天,2:星期,3:旬,4:月,5:季,6:半年,7:年，00:其他)
-- 脚本功能: 源表数据抽数加工至目标表
-- 创建时间: 2023-12-26
-- 保障时间: [07:30][08:30][][]
-- 行内负责人: 李丹妮
-- 文 件 名: quality_monitor_report_dd_part9.sql
-- 作    者: linjilu
-- 需 求 方: 模型
-- 修改记录:
-- 20240517 sunliubo 新增用户行为千人千链质量校验
-- ----------------------------------------------------------------------------







-- 清空
ALTER TABLE adm_opt.quality_monitor_report_dd DROP IF EXISTS PARTITION(data_date = '${hivevar:load_dat}',partition_flag='part9');
ALTER TABLE adm_opt.quality_monitor_report_dd ADD IF NOT EXISTS PARTITION(data_date = '${hivevar:load_dat}',partition_flag='part9');


-- 新支付交易流水交易条数校验(出金)
DROP TABLE adm_opt.quality_monitor_report_dd_part9_temp_0001;
CREATE TABLE adm_opt.quality_monitor_report_dd_part9_temp_0001 AS
SELECT t1.cnt-t2.cnt AS  diff_cnt
FROM
(SELECT COUNT(*) AS cnt FROM edw.dwd_evt_pt_trans_change_detail_di WHERE incr_data_date='${hivevar:load_dat}' AND data_flag='出金')t1
LEFT JOIN
(SELECT COUNT(*) AS cnt FROM std.sp_inte_pay_withdraw_instruction_f pwi    --出金交易表
WHERE (pwi.create_date>='${hivevar:load_dat}' AND pwi.create_date<DATE_ADD('${hivevar:load_dat}',1) OR pwi.modify_date>='${hivevar:load_dat}' AND pwi.modify_date<DATE_ADD('${hivevar:load_dat}',1)) 
AND NVL(pwi.channel_code,'INNER_PAY_SYSTEM')!='EPCC'   --过滤网联
)t2 ON 1=1
;

-- 新支付交易流水交易条数校验(入金)
DROP TABLE adm_opt.quality_monitor_report_dd_part9_temp_0002;
CREATE TABLE adm_opt.quality_monitor_report_dd_part9_temp_0002 AS
SELECT t1.cnt-t2.cnt AS  diff_cnt
FROM
(SELECT COUNT(*) AS cnt FROM edw.dwd_evt_pt_trans_change_detail_di WHERE incr_data_date='${hivevar:load_dat}' AND data_flag='入金')t1
LEFT JOIN
(SELECT COUNT(*) AS cnt FROM std.sp_inte_pay_deposit_instruction_f pwi                                      --入金类交易主表
WHERE (pwi.create_date>='${hivevar:load_dat}' AND pwi.create_date<DATE_ADD('${hivevar:load_dat}',1) OR pwi.modify_date>='${hivevar:load_dat}' AND pwi.modify_date<DATE_ADD('${hivevar:load_dat}',1)) 
AND NVL(pwi.channel_code,'INNER_PAY_SYSTEM')!='EPCC'   --过滤网联
)t2 ON 1=1
;


-- 新支付交易流水交易条数校验(转账出账方-非多借一贷交易) 
DROP TABLE adm_opt.quality_monitor_report_dd_part9_temp_0003;
CREATE TABLE adm_opt.quality_monitor_report_dd_part9_temp_0003 AS
SELECT t1.cnt-t2.cnt AS  diff_cnt
FROM
(SELECT COUNT(*) AS cnt FROM edw.dwd_evt_pt_trans_change_detail_di WHERE incr_data_date='${hivevar:load_dat}' AND data_flag='转账出账方-非多借一贷交易')t1
LEFT JOIN
(SELECT COUNT(*) AS cnt FROM std.sp_inte_pay_transfer_instruction_f   pwi                                        --转账
WHERE  pwi.biz_type NOT IN ('MANY_TO_ONE','TRANSFER_FILE_BATCH','BATCH_SUBTRACT')  --排除多借一贷 文件批量转账 新票据批量下账      
AND (pwi.create_date>='${hivevar:load_dat}' AND pwi.create_date<DATE_ADD('${hivevar:load_dat}',1) OR pwi.modify_date>='${hivevar:load_dat}' AND pwi.modify_date<DATE_ADD('${hivevar:load_dat}',1)) 
)t2 ON 1=1
;

-- 新支付交易流水交易条数校验(转账出账方-文件批量转账) 
DROP TABLE adm_opt.quality_monitor_report_dd_part9_temp_0004;
CREATE TABLE adm_opt.quality_monitor_report_dd_part9_temp_0004 AS
SELECT t1.cnt-t2.cnt AS  diff_cnt
FROM
(SELECT COUNT(*) AS cnt FROM edw.dwd_evt_pt_trans_change_detail_di WHERE incr_data_date='${hivevar:load_dat}' AND data_flag='转账出账方-文件批量转账')t1
LEFT JOIN
(SELECT COUNT(*) AS cnt FROM std.sp_inte_pay_transfer_instruction_f pwi 
WHERE  pwi.biz_type = 'TRANSFER_FILE_BATCH'      
AND (pwi.create_date>='${hivevar:load_dat}' AND pwi.create_date<DATE_ADD('${hivevar:load_dat}',1) OR pwi.modify_date>='${hivevar:load_dat}' AND pwi.modify_date<DATE_ADD('${hivevar:load_dat}',1)) 
)t2 ON 1=1
;


-- 新支付交易流水交易条数校验(出账方-批量下账+定期支取(新票据))
DROP TABLE adm_opt.quality_monitor_report_dd_part9_temp_0005;
CREATE TABLE adm_opt.quality_monitor_report_dd_part9_temp_0005 AS
SELECT t1.cnt-t2.cnt AS  diff_cnt
FROM
(SELECT COUNT(*) AS cnt FROM edw.dwd_evt_pt_trans_change_detail_di WHERE incr_data_date='${hivevar:load_dat}' AND data_flag='出账方-批量下账+定期支取(新票据)')t1
LEFT JOIN
(SELECT COUNT(*) AS cnt FROM std.sp_inte_pay_transfer_instruction_f pwi 
WHERE   pwi.biz_type = 'BATCH_SUBTRACT'      
AND (pwi.create_date>='${hivevar:load_dat}' AND pwi.create_date<DATE_ADD('${hivevar:load_dat}',1) OR pwi.modify_date>='${hivevar:load_dat}' AND pwi.modify_date<DATE_ADD('${hivevar:load_dat}',1)) 
)t2 ON 1=1
;

-- 新支付交易流水交易条数校验(转账出账方-多借一贷交易)
DROP TABLE adm_opt.quality_monitor_report_dd_part9_temp_0006;
CREATE TABLE adm_opt.quality_monitor_report_dd_part9_temp_0006 AS
SELECT t1.cnt-t2.cnt AS  diff_cnt
FROM
(SELECT COUNT(*) AS cnt FROM edw.dwd_evt_pt_trans_change_detail_di WHERE incr_data_date='${hivevar:load_dat}' AND data_flag='转账出账方-多借一贷交易')t1
LEFT JOIN
(SELECT COUNT(*) AS cnt FROM std.sp_inte_pay_transfer_instruction_f pwi 
WHERE   pwi.biz_type = 'MANY_TO_ONE'      
AND (pwi.create_date>='${hivevar:load_dat}' AND pwi.create_date<DATE_ADD('${hivevar:load_dat}',1) OR pwi.modify_date>='${hivevar:load_dat}' AND pwi.modify_date<DATE_ADD('${hivevar:load_dat}',1)) 
)t2 ON 1=1
;

-- 新支付交易流水交易条数校验(计费出账方) 
DROP TABLE adm_opt.quality_monitor_report_dd_part9_temp_0007;
CREATE TABLE adm_opt.quality_monitor_report_dd_part9_temp_0007 AS
SELECT t1.cnt-t2.cnt AS  diff_cnt
FROM
(SELECT COUNT(*) AS cnt FROM edw.dwd_evt_pt_trans_change_detail_di WHERE incr_data_date='${hivevar:load_dat}' AND data_flag='计费出账方')t1
LEFT JOIN
(SELECT COUNT(*) AS cnt FROM std.sp_inte_pay_charge_a pwi 
WHERE pwi.charge_record_no IS NOT NULL 
AND (pwi.create_date>='${hivevar:load_dat}' AND pwi.create_date<DATE_ADD('${hivevar:load_dat}',1) OR pwi.modify_date>='${hivevar:load_dat}' AND pwi.modify_date<DATE_ADD('${hivevar:load_dat}',1)) 
)t2 ON 1=1
;

-- 新支付交易流水交易条数校验(退款入金)
DROP TABLE adm_opt.quality_monitor_report_dd_part9_temp_0008;
CREATE TABLE adm_opt.quality_monitor_report_dd_part9_temp_0008 AS
SELECT t1.cnt-t2.cnt AS  diff_cnt
FROM
(SELECT COUNT(*) AS cnt FROM edw.dwd_evt_pt_trans_change_detail_di WHERE incr_data_date='${hivevar:load_dat}' AND data_flag='退款入金')t1
LEFT JOIN
(SELECT COUNT(*) AS cnt FROM         std.sp_inte_pay_refund_instruction_a   pwi                       --退款详情
        INNER JOIN std.sp_fm_account_service_ca_deposit_instruction_f cawi ON cawi.biz_no = pwi.acc_biz_no    --入金指令表
WHERE (pwi.create_date>='${hivevar:load_dat}' AND pwi.create_date<DATE_ADD('${hivevar:load_dat}',1) OR pwi.modify_date>='${hivevar:load_dat}' AND pwi.modify_date<DATE_ADD('${hivevar:load_dat}',1)) 
AND NVL(pwi.channel_code,'INNER_PAY_SYSTEM')!='EPCC'   --过滤网联
)t2 ON 1=1
;

-- 新支付交易流水交易条数校验(退款出金)
DROP TABLE adm_opt.quality_monitor_report_dd_part9_temp_0009;
CREATE TABLE adm_opt.quality_monitor_report_dd_part9_temp_0009 AS
SELECT t1.cnt-t2.cnt AS  diff_cnt
FROM
(SELECT COUNT(*) AS cnt FROM edw.dwd_evt_pt_trans_change_detail_di WHERE incr_data_date='${hivevar:load_dat}' AND data_flag='退款出金')t1
LEFT JOIN
(SELECT COUNT(*) AS cnt FROM std.sp_inte_pay_refund_instruction_a  pwi       --退款详情
        INNER JOIN std.sp_fm_account_service_ca_withdraw_instruction_f  cawi ON cawi.pay_no = pwi.biz_no    -- 出金指令表
WHERE (pwi.create_date>='${hivevar:load_dat}' AND pwi.create_date<DATE_ADD('${hivevar:load_dat}',1) OR pwi.modify_date>='${hivevar:load_dat}' AND pwi.modify_date<DATE_ADD('${hivevar:load_dat}',1)) 
AND NVL(pwi.channel_code,'INNER_PAY_SYSTEM')!='EPCC'   --过滤网联
)t2 ON 1=1
;

-- 新支付交易流水交易条数校验(退款冲账)
DROP TABLE adm_opt.quality_monitor_report_dd_part9_temp_0010;
CREATE TABLE adm_opt.quality_monitor_report_dd_part9_temp_0010 AS
SELECT t1.cnt-t2.cnt AS  diff_cnt
FROM
(SELECT COUNT(*) AS cnt FROM edw.dwd_evt_pt_trans_change_detail_di WHERE incr_data_date='${hivevar:load_dat}' AND data_flag='退款冲账')t1
LEFT JOIN
(SELECT COUNT(*) AS cnt FROM  std.sp_inte_pay_refund_instruction_a pwi       --退款详情
        INNER JOIN std.sp_fm_account_service_ca_flush_instruction_a cawi ON cawi.biz_no = pwi.acc_biz_no    --冲销指令
WHERE (pwi.create_date>='${hivevar:load_dat}' AND pwi.create_date<DATE_ADD('${hivevar:load_dat}',1) OR pwi.modify_date>='${hivevar:load_dat}' AND pwi.modify_date<DATE_ADD('${hivevar:load_dat}',1)) 
AND NVL(pwi.channel_code,'INNER_PAY_SYSTEM')!='EPCC'   --过滤网联
)t2 ON 1=1
;

-- 新支付交易流水交易条数校验(退款科目)
DROP TABLE adm_opt.quality_monitor_report_dd_part9_temp_0011;
CREATE TABLE adm_opt.quality_monitor_report_dd_part9_temp_0011 AS
SELECT t1.cnt-t2.cnt AS  diff_cnt
FROM
(SELECT COUNT(*) AS cnt FROM edw.dwd_evt_pt_trans_change_detail_di WHERE incr_data_date='${hivevar:load_dat}' AND data_flag='退款科目')t1
LEFT JOIN
(SELECT COUNT(*) AS cnt FROM                 std.sp_inte_pay_refund_instruction_a  pwi       --退款详情
        INNER JOIN std.sp_fm_account_service_ca_subject_instruction_f  cawi ON cawi.pay_no = pwi.biz_no    -- 科目指令表
WHERE (pwi.create_date>='${hivevar:load_dat}' AND pwi.create_date<DATE_ADD('${hivevar:load_dat}',1) OR pwi.modify_date>='${hivevar:load_dat}' AND pwi.modify_date<DATE_ADD('${hivevar:load_dat}',1)) 
AND NVL(pwi.channel_code,'INNER_PAY_SYSTEM')!='EPCC'   --过滤网联
)t2 ON 1=1
;


-- 新支付交易流水交易条数校验(网联出金)
DROP TABLE adm_opt.quality_monitor_report_dd_part9_temp_0012;
CREATE TABLE adm_opt.quality_monitor_report_dd_part9_temp_0012 AS
SELECT t1.cnt-t2.cnt AS  diff_cnt
FROM
(SELECT COUNT(*) AS cnt FROM edw.dwd_evt_pt_trans_change_detail_di WHERE incr_data_date='${hivevar:load_dat}' AND data_flag='网联出金')t1
LEFT JOIN
(SELECT COUNT(*) AS cnt FROM       std.sp_core_pay_income_income_withdraw_instruction_f a        --出金交易表
     WHERE a.channel_product_code IN ('NUCC_D001_01','NUCC_D001_03')
     AND (a.create_date>='${hivevar:load_dat}' AND a.create_date<DATE_ADD('${hivevar:load_dat}',1) OR a.modify_date>='${hivevar:load_dat}' AND a.modify_date<DATE_ADD('${hivevar:load_dat}',1)) 
)t2 ON 1=1
;

-- 新支付交易流水交易条数校验(网联入金)
DROP TABLE adm_opt.quality_monitor_report_dd_part9_temp_0013;
CREATE TABLE adm_opt.quality_monitor_report_dd_part9_temp_0013 AS
SELECT t1.cnt-t2.cnt AS  diff_cnt
FROM
(SELECT COUNT(*) AS cnt FROM edw.dwd_evt_pt_trans_change_detail_di WHERE incr_data_date='${hivevar:load_dat}' AND data_flag='网联入金')t1
LEFT JOIN
(SELECT COUNT(*) AS cnt FROM       std.sp_core_pay_income_income_deposit_instruction_f a     --入金类交易主表
    WHERE a.channel_product_code ='NUCC_C001_01'
     AND (a.create_date>='${hivevar:load_dat}' AND a.create_date<DATE_ADD('${hivevar:load_dat}',1) OR a.modify_date>='${hivevar:load_dat}' AND a.modify_date<DATE_ADD('${hivevar:load_dat}',1)) 
)t2 ON 1=1
;

-- 新支付交易流水交易条数校验(网联退款)
DROP TABLE adm_opt.quality_monitor_report_dd_part9_temp_0014;
CREATE TABLE adm_opt.quality_monitor_report_dd_part9_temp_0014 AS
SELECT t1.cnt-t2.cnt AS  diff_cnt
FROM
(SELECT COUNT(*) AS cnt FROM edw.dwd_evt_pt_trans_change_detail_di WHERE incr_data_date='${hivevar:load_dat}' AND data_flag='网联退款')t1
LEFT JOIN
(SELECT COUNT(*) AS cnt FROM       std.sp_core_pay_income_income_refund_instruction_f a      --入金类交易主表
     WHERE a.channel_product_code IN ('NUCC_D002_01','NUCC_D002_02','NUCC_Q002_01','NUCC_Q002_02')
     AND (a.create_date>='${hivevar:load_dat}' AND a.create_date<DATE_ADD('${hivevar:load_dat}',1) OR a.modify_date>='${hivevar:load_dat}' AND a.modify_date<DATE_ADD('${hivevar:load_dat}',1)) 
)t2 ON 1=1
;

-- 千人千链增量分区是否是区间行为数据
DROP TABLE adm_opt.quality_monitor_report_dd_part9_temp_0015;
CREATE TABLE adm_opt.quality_monitor_report_dd_part9_temp_0015 AS
SELECT COUNT(*) AS diff_cnt
from (
SELECT *
FROM edw.dwd_evt_behavior_web_usertrack_mes_loan_di
WHERE start_date<>end_date
  AND incr_data_date='${hivevar:load_dat}'
  )tt 
;

INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part9')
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
   ,'新支付交易流水交易条数校验(出金)' AS rule_name          -- 规则名称
   ,'新支付交易流水出金交易条数与sp表数据是否一致' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'edw' AS rule_db1           -- 规则库名1（主体）
   ,'std' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'edw.dwd_evt_pt_trans_change_detail_di,std.sp_inte_pay_withdraw_instruction_f ' AS rule_table         -- 规则表名
   ,'交易明细校验' AS check_type         --校验类型
   ,'双sql校验' AS rule_type          --规则类型
   ,'SELECT t1.cnt-t2.cnt AS  diff_cnt FROM (SELECT COUNT(*) AS cnt FROM edw.dwd_evt_pt_trans_change_detail_di WHERE incr_data_date="${hivevar:load_dat}" AND data_flag="出金")t1 LEFT JOIN (SELECT COUNT(*) AS cnt FROM std.sp_inte_pay_withdraw_instruction_f pwi WHERE (pwi.create_date>="${hivevar:load_dat}" AND pwi.create_date<DATE_ADD("${hivevar:load_dat}",1) OR pwi.modify_date>="${hivevar:load_dat}" AND pwi.modify_date<DATE_ADD("${hivevar:load_dat}",1))  AND NVL(pwi.channel_code,"INNER_PAY_SYSTEM")!="EPCC"   )t2 ON 1=1' AS rule_content       --规则内容
   ,'<>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN diff_cnt <> 0 THEN '新支付交易流水出金交易条数与sp表数据不一致' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN diff_cnt <> 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part9_temp_0001 t1
UNION ALL 
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'新支付交易流水交易条数校验(入金)' AS rule_name          -- 规则名称
   ,'新支付交易流水入金交易条数与sp表数据是否一致' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'edw' AS rule_db1           -- 规则库名1（主体）
   ,'std' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'edw.dwd_evt_pt_trans_change_detail_di,std.sp_inte_pay_deposit_instruction_f' AS rule_table         -- 规则表名
   ,'交易明细校验' AS check_type         --校验类型
   ,'双sql校验' AS rule_type          --规则类型
   ,'SELECT t1.cnt-t2.cnt AS  diff_cnt FROM (SELECT COUNT(*) AS cnt FROM edw.dwd_evt_pt_trans_change_detail_di WHERE incr_data_date="${hivevar:load_dat}" AND data_flag="入金")t1 LEFT JOIN (SELECT COUNT(*) AS cnt FROM std.sp_inte_pay_deposit_instruction_f pwi  WHERE (pwi.create_date>="${hivevar:load_dat}" AND pwi.create_date<DATE_ADD("${hivevar:load_dat}",1) OR pwi.modify_date>="${hivevar:load_dat}" AND pwi.modify_date<DATE_ADD("${hivevar:load_dat}",1)) AND NVL(pwi.channel_code,"INNER_PAY_SYSTEM")!="EPCC" )t2 ON 1=1' AS rule_content       --规则内容
   ,'<>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN diff_cnt <> 0 THEN '新支付交易流水入金交易条数与sp表数据不一致' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN diff_cnt <> 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part9_temp_0002 t1
UNION ALL 
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'新支付交易流水交易条数校验(转账出账方-非多借一贷交易) ' AS rule_name          -- 规则名称
   ,'新支付交易流水(转账出账方-非多借一贷交易)交易条数与sp表数据是否一致' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'edw' AS rule_db1           -- 规则库名1（主体）
   ,'std' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'edw.dwd_evt_pt_trans_change_detail_di,std.sp_inte_pay_transfer_instruction_f' AS rule_table         -- 规则表名
   ,'交易明细校验' AS check_type         --校验类型
   ,'双sql校验' AS rule_type          --规则类型
   ,'SELECT t1.cnt-t2.cnt AS  diff_cnt FROM (SELECT COUNT(*) AS cnt FROM edw.dwd_evt_pt_trans_change_detail_di WHERE incr_data_date="${hivevar:load_dat}" AND data_flag="转账出账方-非多借一贷交易")t1 LEFT JOIN (SELECT COUNT(*) AS cnt FROM std.sp_inte_pay_transfer_instruction_f   pwi  WHERE  pwi.biz_type NOT IN ("MANY_TO_ONE","TRANSFER_FILE_BATCH","BATCH_SUBTRACT")  AND (pwi.create_date>="${hivevar:load_dat}" AND pwi.create_date<DATE_ADD("${hivevar:load_dat}",1) OR pwi.modify_date>="${hivevar:load_dat}" AND pwi.modify_date<DATE_ADD("${hivevar:load_dat}",1)) )t2 ON 1=1' AS rule_content       --规则内容
   ,'<>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN diff_cnt <> 0 THEN '新支付交易流水(转账出账方-非多借一贷交易)交易条数与sp表数据不一致' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN diff_cnt <> 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part9_temp_0003 t1
UNION ALL 
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'新支付交易流水交易条数校验(转账出账方-文件批量转账) ' AS rule_name          -- 规则名称
   ,'新支付交易流水(转账出账方-文件批量转账)交易条数与sp表数据是否一致' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'edw' AS rule_db1           -- 规则库名1（主体）
   ,'std' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'edw.dwd_evt_pt_trans_change_detail_di,std.sp_inte_pay_transfer_instruction_f' AS rule_table         -- 规则表名
   ,'交易明细校验' AS check_type         --校验类型
   ,'双sql校验' AS rule_type          --规则类型
   ,'SELECT t1.cnt-t2.cnt AS  diff_cnt FROM (SELECT COUNT(*) AS cnt FROM edw.dwd_evt_pt_trans_change_detail_di WHERE incr_data_date="${hivevar:load_dat}" AND data_flag="转账出账方-文件批量转账")t1 LEFT JOIN (SELECT COUNT(*) AS cnt FROM std.sp_inte_pay_transfer_instruction_f pwi WHERE  pwi.biz_type = "TRANSFER_FILE_BATCH"  AND (pwi.create_date>="${hivevar:load_dat}" AND pwi.create_date<DATE_ADD("${hivevar:load_dat}",1) OR pwi.modify_date>="${hivevar:load_dat}" AND pwi.modify_date<DATE_ADD("${hivevar:load_dat}",1)) )t2 ON 1=1' AS rule_content       --规则内容
   ,'<>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN diff_cnt <> 0 THEN '新支付交易流水(转账出账方-文件批量转账)交易条数与sp表数据不一致' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN diff_cnt <> 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part9_temp_0004 t1
UNION ALL 
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'新支付交易流水交易条数校验(出账方-批量下账+定期支取(新票据))' AS rule_name          -- 规则名称
   ,'新支付交易流水(出账方-批量下账+定期支取(新票据))交易条数与sp表数据是否一致' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'edw' AS rule_db1           -- 规则库名1（主体）
   ,'std' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'edw.dwd_evt_pt_trans_change_detail_di,std.sp_inte_pay_transfer_instruction_f' AS rule_table         -- 规则表名
   ,'交易明细校验' AS check_type         --校验类型
   ,'双sql校验' AS rule_type          --规则类型
   ,'SELECT t1.cnt-t2.cnt AS  diff_cnt FROM (SELECT COUNT(*) AS cnt FROM edw.dwd_evt_pt_trans_change_detail_di WHERE incr_data_date="${hivevar:load_dat}" AND data_flag="出账方-批量下账+定期支取(新票据)")t1 LEFT JOIN (SELECT COUNT(*) AS cnt FROM std.sp_inte_pay_transfer_instruction_f pwi  WHERE   pwi.biz_type = "BATCH_SUBTRACT"   AND (pwi.create_date>="${hivevar:load_dat}" AND pwi.create_date<DATE_ADD("${hivevar:load_dat}",1) OR pwi.modify_date>="${hivevar:load_dat}" AND pwi.modify_date<DATE_ADD("${hivevar:load_dat}",1)) )t2 ON 1=1' AS rule_content       --规则内容
   ,'<>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN diff_cnt <> 0 THEN '新支付交易流水(出账方-批量下账+定期支取(新票据))交易条数与sp表数据不一致' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN diff_cnt <> 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part9_temp_0005 t1
UNION ALL 
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'新支付交易流水交易条数校验(转账出账方-多借一贷交易)' AS rule_name          -- 规则名称
   ,'新支付交易流水(转账出账方-多借一贷交易)交易条数与sp表数据是否一致' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'edw' AS rule_db1           -- 规则库名1（主体）
   ,'std' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'edw.dwd_evt_pt_trans_change_detail_di,std.sp_inte_pay_transfer_instruction_f' AS rule_table         -- 规则表名
   ,'交易明细校验' AS check_type         --校验类型
   ,'双sql校验' AS rule_type          --规则类型
   ,'SELECT t1.cnt-t2.cnt AS  diff_cnt FROM (SELECT COUNT(*) AS cnt FROM edw.dwd_evt_pt_trans_change_detail_di WHERE incr_data_date="${hivevar:load_dat}" AND data_flag="转账出账方-多借一贷交易")t1 LEFT JOIN (SELECT COUNT(*) AS cnt FROM std.sp_inte_pay_transfer_instruction_f pwi  WHERE   pwi.biz_type = "MANY_TO_ONE"  AND (pwi.create_date>="${hivevar:load_dat}" AND pwi.create_date<DATE_ADD("${hivevar:load_dat}",1) OR pwi.modify_date>="${hivevar:load_dat}" AND pwi.modify_date<DATE_ADD("${hivevar:load_dat}",1)) )t2 ON 1=1' AS rule_content       --规则内容
   ,'<>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN diff_cnt <> 0 THEN '新支付交易流水(转账出账方-多借一贷交易)交易条数与sp表数据不一致' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN diff_cnt <> 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part9_temp_0006 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'新支付交易流水交易条数校验(计费出账方)' AS rule_name          -- 规则名称
   ,'新支付交易流水(计费出账方)交易条数与sp表数据是否一致' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'edw' AS rule_db1           -- 规则库名1（主体）
   ,'std' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'edw.dwd_evt_pt_trans_change_detail_di,std.sp_inte_pay_charge_a' AS rule_table         -- 规则表名
   ,'交易明细校验' AS check_type         --校验类型
   ,'双sql校验' AS rule_type          --规则类型
   ,'SELECT t1.cnt-t2.cnt AS  diff_cnt FROM (SELECT COUNT(*) AS cnt FROM edw.dwd_evt_pt_trans_change_detail_di WHERE incr_data_date="${hivevar:load_dat}" AND data_flag="计费出账方")t1 LEFT JOIN (SELECT COUNT(*) AS cnt FROM std.sp_inte_pay_charge_a pwi WHERE pwi.charge_record_no IS NOT NULL AND (pwi.create_date>="${hivevar:load_dat}" AND pwi.create_date<DATE_ADD("${hivevar:load_dat}",1) OR pwi.modify_date>="${hivevar:load_dat}" AND pwi.modify_date<DATE_ADD("${hivevar:load_dat}",1)) )t2 ON 1=1' AS rule_content       --规则内容
   ,'<>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN diff_cnt <> 0 THEN '新支付交易流水(计费出账方)交易条数与sp表数据不一致' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN diff_cnt <> 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part9_temp_0007 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'新支付交易流水交易条数校验(退款入金)' AS rule_name          -- 规则名称
   ,'新支付交易流水(退款入金)交易条数与sp表数据是否一致' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'edw' AS rule_db1           -- 规则库名1（主体）
   ,'std' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'edw.dwd_evt_pt_trans_change_detail_di,std.sp_inte_pay_refund_instruction_a,std.sp_fm_account_service_ca_deposit_instruction_f' AS rule_table         -- 规则表名
   ,'交易明细校验' AS check_type         --校验类型
   ,'双sql校验' AS rule_type          --规则类型
   ,'SELECT t1.cnt-t2.cnt AS  diff_cnt FROM (SELECT COUNT(*) AS cnt FROM edw.dwd_evt_pt_trans_change_detail_di WHERE incr_data_date="${hivevar:load_dat}" AND data_flag="退款入金")t1 LEFT JOIN (SELECT COUNT(*) AS cnt FROM         std.sp_inte_pay_refund_instruction_a   pwi    INNER JOIN std.sp_fm_account_service_ca_deposit_instruction_f cawi ON cawi.biz_no = pwi.acc_biz_no     WHERE (pwi.create_date>="${hivevar:load_dat}" AND pwi.create_date<DATE_ADD("${hivevar:load_dat}",1) OR pwi.modify_date>="${hivevar:load_dat}" AND pwi.modify_date<DATE_ADD("${hivevar:load_dat}",1)) AND NVL(pwi.channel_code,"INNER_PAY_SYSTEM")!="EPCC"   )t2 ON 1=1' AS rule_content       --规则内容
   ,'<>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN diff_cnt <> 0 THEN'新支付交易流水(退款入金)交易条数与sp表数据不一致' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN diff_cnt <> 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part9_temp_0008 t1;


INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part9')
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
   ,'新支付交易流水交易条数校验(退款出金)' AS rule_name          -- 规则名称
   ,'新支付交易流水(退款出金)交易条数与sp表数据是否一致' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'edw' AS rule_db1           -- 规则库名1（主体）
   ,'std' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'edw.dwd_evt_pt_trans_change_detail_di,std.sp_inte_pay_refund_instruction_a,std.sp_fm_account_service_ca_withdraw_instruction_f' AS rule_table         -- 规则表名
   ,'交易明细校验' AS check_type         --校验类型
   ,'双sql校验' AS rule_type          --规则类型
   ,'SELECT t1.cnt-t2.cnt AS  diff_cnt FROM (SELECT COUNT(*) AS cnt FROM edw.dwd_evt_pt_trans_change_detail_di WHERE incr_data_date="${hivevar:load_dat}" AND data_flag="退款出金")t1 LEFT JOIN (SELECT COUNT(*) AS cnt FROM std.sp_inte_pay_refund_instruction_a  pwi   INNER JOIN std.sp_fm_account_service_ca_withdraw_instruction_f  cawi ON cawi.pay_no = pwi.biz_no   WHERE (pwi.create_date>="${hivevar:load_dat}" AND pwi.create_date<DATE_ADD("${hivevar:load_dat}",1) OR pwi.modify_date>="${hivevar:load_dat}" AND pwi.modify_date<DATE_ADD("${hivevar:load_dat}",1)) AND NVL(pwi.channel_code,"INNER_PAY_SYSTEM")!="EPCC"   )t2 ON 1=1' AS rule_content       --规则内容
   ,'<>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN diff_cnt <> 0 THEN '新支付交易流水(退款出金)交易条数与sp表数据不一致' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN diff_cnt <> 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part9_temp_0009 t1
UNION ALL 
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'新支付交易流水交易条数校验(退款冲账)' AS rule_name          -- 规则名称
   ,'新支付交易流水(退款冲账)交易条数与sp表数据是否一致' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'edw' AS rule_db1           -- 规则库名1（主体）
   ,'std' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'edw.dwd_evt_pt_trans_change_detail_di,std.sp_inte_pay_refund_instruction_a,std.sp_fm_account_service_ca_flush_instruction_a' AS rule_table         -- 规则表名
   ,'交易明细校验' AS check_type         --校验类型
   ,'双sql校验' AS rule_type          --规则类型
   ,'SELECT t1.cnt-t2.cnt AS  diff_cnt FROM (SELECT COUNT(*) AS cnt FROM edw.dwd_evt_pt_trans_change_detail_di WHERE incr_data_date="${hivevar:load_dat}" AND data_flag="退款冲账")t1 LEFT JOIN (SELECT COUNT(*) AS cnt FROM         std.sp_inte_pay_refund_instruction_a pwi   INNER JOIN std.sp_fm_account_service_ca_flush_instruction_a cawi ON cawi.biz_no = pwi.acc_biz_no    WHERE (pwi.create_date>="${hivevar:load_dat}" AND pwi.create_date<DATE_ADD("${hivevar:load_dat}",1) OR pwi.modify_date>="${hivevar:load_dat}" AND pwi.modify_date<DATE_ADD("${hivevar:load_dat}",1))  AND NVL(pwi.channel_code,"INNER_PAY_SYSTEM")!="EPCC"   )t2 ON 1=1' AS rule_content       --规则内容
   ,'<>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN diff_cnt <> 0 THEN '新支付交易流水(退款冲账)交易条数与sp表数据不一致' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN diff_cnt <> 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part9_temp_0010 t1
UNION ALL 
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'新支付交易流水交易条数校验(退款科目)' AS rule_name          -- 规则名称
   ,'新支付交易流水(退款科目)交易条数与sp表数据是否一致' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'edw' AS rule_db1           -- 规则库名1（主体）
   ,'std' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'edw.dwd_evt_pt_trans_change_detail_di,std.sp_inte_pay_refund_instruction_a,std.sp_fm_account_service_ca_subject_instruction_f' AS rule_table         -- 规则表名
   ,'交易明细校验' AS check_type         --校验类型
   ,'双sql校验' AS rule_type          --规则类型
   ,'SELECT t1.cnt-t2.cnt AS  diff_cnt FROM (SELECT COUNT(*) AS cnt FROM edw.dwd_evt_pt_trans_change_detail_di WHERE incr_data_date="${hivevar:load_dat}" AND data_flag="退款科目")t1 LEFT JOIN (SELECT COUNT(*) AS cnt FROM  std.sp_inte_pay_refund_instruction_a  pwi  INNER JOIN std.sp_fm_account_service_ca_subject_instruction_f  cawi ON cawi.pay_no = pwi.biz_no    WHERE (pwi.create_date>="${hivevar:load_dat}" AND pwi.create_date<DATE_ADD("${hivevar:load_dat}",1) OR pwi.modify_date>="${hivevar:load_dat}" AND pwi.modify_date<DATE_ADD("${hivevar:load_dat}",1)) AND NVL(pwi.channel_code,"INNER_PAY_SYSTEM")!="EPCC"  )t2 ON 1=1' AS rule_content       --规则内容
   ,'<>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN diff_cnt <> 0 THEN '新支付交易流水(退款科目)交易条数与sp表数据不一致' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN diff_cnt <> 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part9_temp_0011 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'新支付交易流水交易条数校验(网联出金)' AS rule_name          -- 规则名称
   ,'新支付交易流水(网联出金)交易条数与sp表数据是否一致' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'edw' AS rule_db1           -- 规则库名1（主体）
   ,'std' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'edw.dwd_evt_pt_trans_change_detail_di,std.sp_core_pay_income_income_withdraw_instruction_f' AS rule_table         -- 规则表名
   ,'交易明细校验' AS check_type         --校验类型
   ,'双sql校验' AS rule_type          --规则类型
   ,'SELECT t1.cnt-t2.cnt AS  diff_cnt FROM (SELECT COUNT(*) AS cnt FROM edw.dwd_evt_pt_trans_change_detail_di WHERE incr_data_date="${hivevar:load_dat}" AND data_flag="网联出金")t1 LEFT JOIN (SELECT COUNT(*) AS cnt FROM       std.sp_core_pay_income_income_withdraw_instruction_f a    WHERE a.channel_product_code IN ("NUCC_D001_01","NUCC_D001_03")      AND (a.create_date>="${hivevar:load_dat}" AND a.create_date<DATE_ADD("${hivevar:load_dat}",1) OR a.modify_date>="${hivevar:load_dat}" AND a.modify_date<DATE_ADD("${hivevar:load_dat}",1)) )t2 ON 1=1' AS rule_content       --规则内容
   ,'<>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN diff_cnt <> 0 THEN '新支付交易流水(网联出金)交易条数与sp表数据不一致' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN diff_cnt <> 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part9_temp_0012 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'新支付交易流水交易条数校验(网联入金)' AS rule_name          -- 规则名称
   ,'新支付交易流水(网联入金)交易条数与sp表数据是否一致' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'edw' AS rule_db1           -- 规则库名1（主体）
   ,'std' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'edw.dwd_evt_pt_trans_change_detail_di,std.sp_core_pay_income_income_deposit_instruction_f' AS rule_table         -- 规则表名
   ,'交易明细校验' AS check_type         --校验类型
   ,'双sql校验' AS rule_type          --规则类型
   ,'SELECT t1.cnt-t2.cnt AS  diff_cnt FROM (SELECT COUNT(*) AS cnt FROM edw.dwd_evt_pt_trans_change_detail_di WHERE incr_data_date="${hivevar:load_dat}" AND data_flag="网联入金")t1 LEFT JOIN (SELECT COUNT(*) AS cnt FROM       std.sp_core_pay_income_income_deposit_instruction_f a   WHERE a.channel_product_code ="NUCC_C001_01"  AND (a.create_date>="${hivevar:load_dat}" AND a.create_date<DATE_ADD("${hivevar:load_dat}",1) OR a.modify_date>="${hivevar:load_dat}" AND a.modify_date<DATE_ADD("${hivevar:load_dat}",1))  )t2 ON 1=1' AS rule_content       --规则内容
   ,'<>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN diff_cnt <> 0 THEN '新支付交易流水(网联入金)交易条数与sp表数据不一致' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN diff_cnt <> 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part9_temp_0013 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'新支付交易流水交易条数校验(网联退款)' AS rule_name          -- 规则名称
   ,'新支付交易流水(网联退款)交易条数与sp表数据是否一致' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'edw' AS rule_db1           -- 规则库名1（主体）
   ,'std' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'edw.dwd_evt_pt_trans_change_detail_di,std.sp_core_pay_income_income_refund_instruction_f' AS rule_table         -- 规则表名
   ,'交易明细校验' AS check_type         --校验类型
   ,'双sql校验' AS rule_type          --规则类型
   ,'SELECT t1.cnt-t2.cnt AS  diff_cnt FROM (SELECT COUNT(*) AS cnt FROM edw.dwd_evt_pt_trans_change_detail_di WHERE incr_data_date="${hivevar:load_dat}" AND data_flag="网联退款")t1 LEFT JOIN (SELECT COUNT(*) AS cnt FROM       std.sp_core_pay_income_income_refund_instruction_f a  WHERE a.channel_product_code IN ("NUCC_D002_01","NUCC_D002_02","NUCC_Q002_01","NUCC_Q002_02") AND (a.create_date>="${hivevar:load_dat}" AND a.create_date<DATE_ADD("${hivevar:load_dat}",1) OR a.modify_date>="${hivevar:load_dat}" AND a.modify_date<DATE_ADD("${hivevar:load_dat}",1)) )t2 ON 1=1' AS rule_content       --规则内容
   ,'<>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN diff_cnt <> 0 THEN '新支付交易流水(网联退款)交易条数与sp表数据不一致' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN diff_cnt <> 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part9_temp_0014 t1
UNION ALL 
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'千人千链增量分区是否是区间行为数据' AS rule_name          -- 规则名称
   ,'千人千链增量分区是否是区间行为数据的start_date<>end_date' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'edw' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'edw.dwd_evt_behavior_web_usertrack_mes_loan_di' AS rule_table         -- 规则表名
   ,'用户行为' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt from ( SELECT * FROM edw.dwd_evt_behavior_web_usertrack_mes_loan_di WHERE start_date<>end_date AND incr_data_date="${hivevar:load_dat}" )tt ' AS rule_content       --规则内容
   ,'<>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN diff_cnt <> 0 THEN '千人千链增量分区数据存在start_date<>end_date' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN diff_cnt <> 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part9_temp_0015 t1
;

-- 输出加工完成事件
INSERT OVERWRITE DIRECTORY '/user/etl/ctl/smart/adm_opt/quality/OK/${hivevar:load_dat}/quality_monitor_report_dd_part9' SELECT '';



