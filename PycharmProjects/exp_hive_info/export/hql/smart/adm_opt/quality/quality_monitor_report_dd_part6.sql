-- 目 标 表:
--           [adm_opt.quality_monitor_report_dd][质量监控报表]
-- 源 表 名:
--           [cdm.t_dis_trans_info_wd][理财_交易信息_大宽表]
--           [cdm.t_ag_dis_member_trans_wd][理财会员交易信息_大宽表]
-- 源表码值：
-- 加载策略: [01] (注,00:其他 01:覆盖,02:更新,03:追加,04:拉链)
-- 保留策略：30天 (1天,5天,10天,1月,3月,6月,12月,18月,24月)
-- 运行周期: [1] (注, 1:天,2:星期,3:旬,4:月,5:季,6:半年,7:年，00:其他)
-- 脚本功能: 源表数据抽数加工至目标表
-- 创建时间: 2023-11-23
-- 保障时间: [07:30][08:30][][]
-- 行内负责人: 李丹妮
-- 文 件 名: quality_monitor_report_dd_part6.sql
-- 作    者: linjilu
-- 需 求 方: 模型
-- 修改记录:
-- 20240923 chenxiwang 公共模型_t_ag_dis_member_trans_wd表当日支取笔数与当日支取金额勾稽校验2、公共模型_t_ag_dis_member_trans_wd表累计支取笔数与累计支取金额勾稽校验2、公共模型_t_ag_dis_member_trans_wd表最近一次的上一次支取时间与最近一次的上一次支取金额勾稽校验2、公共模型_t_ag_dis_member_trans_wd表最近一次支取时间与最近一次支取金额勾稽校验1、公共模型_t_dis_trans_info_wd表第一次支取时间和第一次支取金额勾稽校验、公共模型_t_dis_trans_info_wd表最近一次支取时间和最近一次支取金额勾稽校验 等规则剔除 'XCZ'  产品
-- ----------------------------------------------------------------------------







-- 清空
ALTER TABLE adm_opt.quality_monitor_report_dd DROP IF EXISTS PARTITION(data_date = '${hivevar:load_dat}',partition_flag='part6');
ALTER TABLE adm_opt.quality_monitor_report_dd ADD IF NOT EXISTS PARTITION(data_date = '${hivevar:load_dat}',partition_flag='part6');


-- 公共模型_t_dis_trans_info_wd表唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0001;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0001 AS
SELECT COUNT(*) AS cnt FROM (SELECT order_id,COUNT(*) FROM cdm.t_dis_trans_info_wd WHERE data_date = '${hivevar:load_dat}' GROUP BY order_id HAVING COUNT(*)>1)t1
;

-- 公共模型_t_dis_trans_info_wd表第一次支取时间和第一次支取金额勾稽校验
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0002;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0002 AS
SELECT COUNT(*) AS cnt FROM cdm.t_dis_trans_info_wd WHERE data_date = '${hivevar:load_dat}' AND product_id NOT IN('YJX','JJX','BJX','NJX','XCZ') AND first_draw_time IS NOT NULL AND first_draw_cptl_amt<=0
;

-- 公共模型_t_dis_trans_info_wd表最近一次支取时间和最近一次支取金额勾稽校验
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0003;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0003 AS
SELECT COUNT(*)  AS cnt FROM cdm.t_dis_trans_info_wd WHERE data_date = '${hivevar:load_dat}' AND product_id NOT IN('YJX','JJX','BJX','NJX','XCZ') AND last_draw_time IS NOT NULL AND lastt_draw_cptl_amt<=0
;

-- 公共模型_t_dis_trans_info_wd表剩余本金余额异常值校验
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0004;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0004 AS
SELECT COUNT(*) AS cnt FROM cdm.t_dis_trans_info_wd WHERE data_date = '${hivevar:load_dat}' AND cptl_bal<0
;

-- 公共模型_t_dis_trans_info_wd表累计_提前支取次数和累计_提前支取金额勾稽校验
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0005;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0005 AS
SELECT COUNT(*) AS cnt FROM cdm.t_dis_trans_info_wd WHERE data_date = '${hivevar:load_dat}' AND all_advn_draw_cnt>0 AND all_advn_draw_cptl_amt<=0 AND all_advn_draw_intr_amt<=0
;

-- 公共模型_t_dis_trans_info_wd表累计_到期支取次数和累计_到期支取金额勾稽校验
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0006;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0006 AS
SELECT COUNT(*) AS cnt FROM cdm.t_dis_trans_info_wd WHERE data_date = '${hivevar:load_dat}' AND all_expr_draw_cnt>0 AND all_expr_draw_cptl_amt<=0 AND all_expr_draw_intr_amt<=0
;

-- 公共模型_t_dis_trans_info_wd表当日_提前支取次数和当日_提前支取金额勾稽校验
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0007;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0007 AS
SELECT COUNT(*) AS cnt FROM cdm.t_dis_trans_info_wd WHERE data_date = '${hivevar:load_dat}' AND cur_advn_draw_cnt>0 AND cur_advn_draw_cptl_amt<=0 AND cur_advn_draw_intr_amt<=0
;

-- 公共模型_t_dis_trans_info_wd表当日_到期支取次数和当日_到期支取金额勾稽校验
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0008;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0008 AS
SELECT COUNT(*) AS cnt FROM cdm.t_dis_trans_info_wd WHERE data_date = '${hivevar:load_dat}'  AND cur_expr_draw_cnt>0 AND cur_expr_draw_cptl_amt<=0  AND cur_expr_draw_intr_amt<=0
;

-- 公共模型_t_ag_dis_member_trans_wd表唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0009;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0009 AS
SELECT COUNT(*) AS cnt FROM (SELECT member_no,product_no,product_name,channel_no,COUNT(*) FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = '${hivevar:load_dat}' GROUP BY member_no,product_no,product_name,channel_no HAVING COUNT(*)>1)t1
;
-- 公共模型_t_ag_dis_member_trans_wd表首次购买时间与首次购买金额勾稽校验1
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0010;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0010 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = '${hivevar:load_dat}' AND first_buy_time IS NOT NULL AND first_buy_amount<=0
;

-- 公共模型_t_ag_dis_member_trans_wd表首次购买时间与首次购买金额勾稽校验2
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0011;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0011 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = '${hivevar:load_dat}' AND first_buy_time IS  NULL AND first_buy_amount>0
;

-- 公共模型_t_ag_dis_member_trans_wd表当日购买笔数与当日购买金额勾稽校验1
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0012;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0012 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = '${hivevar:load_dat}' AND today_buy_count>0 AND today_buy_amount<=0
;

-- 公共模型_t_ag_dis_member_trans_wd表当日购买笔数与当日购买金额勾稽校验2
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0013;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0013 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = '${hivevar:load_dat}' AND today_buy_count<=0 AND today_buy_amount>0
;

-- 公共模型_t_ag_dis_member_trans_wd表累计购买笔数与累计购买金额勾稽校验1
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0014;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0014 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = '${hivevar:load_dat}' AND total_buy_count>0 AND total_buy_amount<=0
;

-- 公共模型_t_ag_dis_member_trans_wd表累计购买笔数与累计购买金额勾稽校验2
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0015;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0015 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = '${hivevar:load_dat}' AND total_buy_count<=0 AND total_buy_amount>0
;

-- 公共模型_t_ag_dis_member_trans_wd表最近一次购买时间与最近一次购买金额勾稽校验1
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0016;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0016 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = '${hivevar:load_dat}' AND lately_buy_time IS NOT NULL AND lately_buy_amount<=0
;

-- 公共模型_t_ag_dis_member_trans_wd表最近一次购买时间与最近一次购买金额勾稽校验2
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0017;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0017 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = '${hivevar:load_dat}' AND lately_buy_time IS  NULL AND lately_buy_amount>0
;

-- 公共模型_t_ag_dis_member_trans_wd表最近一次的上一次购买时间与最近一次的上一次购买金额勾稽校验1
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0018;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0018 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = '${hivevar:load_dat}' AND pre_lately_buy_time IS NOT NULL AND pre_lately_buy_amount<=0
;

-- 公共模型_t_ag_dis_member_trans_wd表最近一次的上一次购买时间与最近一次的上一次购买金额勾稽校验2
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0019;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0019 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = '${hivevar:load_dat}' AND pre_lately_buy_time IS  NULL AND pre_lately_buy_amount>0
;

-- 公共模型_t_ag_dis_member_trans_wd表当日支取笔数与当日支取金额勾稽校验1
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0020;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0020 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = '${hivevar:load_dat}' AND today_out_count<=0 AND today_out_amount>0
;

-- 公共模型_t_ag_dis_member_trans_wd表当日支取笔数与当日支取金额勾稽校验2
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0021;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0021 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = '${hivevar:load_dat}' AND today_out_count>0 AND today_out_amount<=0 AND product_no NOT IN('YJX','JJX','BJX','NJX','XCZ')
;

-- 公共模型_t_ag_dis_member_trans_wd表累计支取笔数与累计支取金额勾稽校验1
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0022;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0022 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = '${hivevar:load_dat}' AND total_out_count<=0 AND total_out_amount>0
;

-- 公共模型_t_ag_dis_member_trans_wd表累计支取笔数与累计支取金额勾稽校验2
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0023;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0023 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = '${hivevar:load_dat}' AND total_out_count>0 AND total_out_amount<=0 AND product_no NOT IN('YJX','JJX','BJX','NJX','XCZ')
;

-- 公共模型_t_ag_dis_member_trans_wd表最近一次支取时间与最近一次支取金额勾稽校验1
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0024;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0024 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = '${hivevar:load_dat}' AND lately_out_time IS NOT NULL AND lately_out_amount<=0 AND product_no NOT IN('YJX','JJX','BJX','NJX','XCZ')
;

-- 公共模型_t_ag_dis_member_trans_wd表最近一次支取时间与最近一次支取金额勾稽校验2
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0025;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0025 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = '${hivevar:load_dat}' AND lately_out_time IS  NULL AND lately_out_amount>0
;

-- 公共模型_t_ag_dis_member_trans_wd表最近一次的上一次支取时间与最近一次的上一次支取金额勾稽校验1
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0026;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0026 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = '${hivevar:load_dat}' AND pre_lately_out_time IS  NULL AND pre_lately_out_amount>0
;

-- 公共模型_t_ag_dis_member_trans_wd表最近一次的上一次支取时间与最近一次的上一次支取金额勾稽校验2
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0027;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0027 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = '${hivevar:load_dat}' AND pre_lately_out_time IS NOT NULL AND pre_lately_out_amount<=0 AND product_no NOT IN('YJX','JJX','BJX','NJX','XCZ')
;

-- 公共模型_t_ag_dis_member_trans_wd表当日_提前支取次数与当日_提前支取本金、当日_提前支取利息勾稽校验1
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0028;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0028 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = '${hivevar:load_dat}' AND cur_advn_draw_cnt<=0 AND (cur_advn_draw_cptl_amt>0 OR cur_advn_draw_intr_amt>0)
;

-- 公共模型_t_ag_dis_member_trans_wd表当日_到期支取次数与当日_到期支取本金、当日_到期支取利息勾稽校验1
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0029;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0029 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = '${hivevar:load_dat}' AND cur_expr_draw_cnt<=0 AND (cur_expr_draw_cptl_amt>0 OR cur_expr_draw_intr_amt>0)
;

-- 公共模型_t_ag_dis_member_trans_wd表当日_提前支取次数与当日_提前支取本金、当日_提前支取利息勾稽校验2
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0030;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0030 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = '${hivevar:load_dat}' AND cur_advn_draw_cnt>0 AND cur_advn_draw_cptl_amt<=0 AND cur_advn_draw_intr_amt<=0
;

-- 公共模型_t_ag_dis_member_trans_wd表当日_到期支取次数与当日_到期支取本金、当日_到期支取利息勾稽校验2
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0031;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0031 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = '${hivevar:load_dat}' AND cur_expr_draw_cnt>0 AND cur_expr_draw_cptl_amt<=0 AND cur_expr_draw_intr_amt<=0
;

-- 公共模型_t_ag_dis_member_trans_wd表累计_提前支取次数与累计_提前支取本金、累计_提前支取利息勾稽校验1
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0032;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0032 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = '${hivevar:load_dat}' AND all_advn_draw_cnt<=0 AND (all_advn_draw_cptl_amt>0 OR all_advn_draw_intr_amt>0)
;

-- 公共模型_t_ag_dis_member_trans_wd表累计_到期支取次数与累计_到期支取本金、累计_到期支取利息勾稽校验1
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0033;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0033 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = '${hivevar:load_dat}' AND all_expr_draw_cnt<=0 AND (all_expr_draw_cptl_amt>0 OR all_expr_draw_intr_amt>0)
;

-- 公共模型_t_ag_dis_member_trans_wd表累计_提前支取次数与累计_提前支取本金、累计_提前支取利息勾稽校验2
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0034;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0034 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = '${hivevar:load_dat}' AND all_advn_draw_cnt>0 AND all_advn_draw_cptl_amt<=0 AND all_advn_draw_intr_amt<=0
;

-- 公共模型_t_ag_dis_member_trans_wd表累计_到期支取次数与累计_到期支取本金、累计_到期支取利息勾稽校验2
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0035;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0035 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = '${hivevar:load_dat}' AND all_expr_draw_cnt>0 AND all_expr_draw_cptl_amt<=0 AND all_expr_draw_intr_amt<=0
;

-- 公共模型_t_ag_dis_member_trans_wd表首次购买日购买金额与首次购买日购买笔数勾稽校验1
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0036;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0036 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = '${hivevar:load_dat}' AND first_day_buy_amt>0 AND first_day_buy_cnt<=0
;

-- 公共模型_t_ag_dis_member_trans_wd表首次购买日购买金额与首次购买日购买笔数勾稽校验2
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0037;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0037 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = '${hivevar:load_dat}' AND first_day_buy_amt<=0 AND first_day_buy_cnt>0
;

-- 公共模型_t_ag_dis_member_trans_wd表本月持仓天数与本月累计持仓金额勾稽校验1
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0038;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0038 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = '${hivevar:load_dat}' AND cur_hold_days>0 AND cur_total_hold_amount<=0
;

-- 公共模型_t_ag_dis_member_trans_wd表本月持仓天数与本月累计持仓金额勾稽校验2
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0039;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0039 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = '${hivevar:load_dat}' AND cur_hold_days<=0 AND cur_total_hold_amount>0
;

-- 公共模型_t_ag_dis_member_trans_wd表会员号非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0040;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0040 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = '${hivevar:load_dat}' AND TRIM(NVL(member_no,''))=''
;

-- 公共模型_t_ag_dis_member_trans_wd表证件号码非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0041;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0041 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = '${hivevar:load_dat}' AND TRIM(NVL(cert_id,''))=''
;

-- 公共模型_t_ag_dis_member_trans_wd表中台产品编号非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0042;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0042 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = '${hivevar:load_dat}' AND TRIM(NVL(product_no,''))=''
;

-- 公共模型_t_ag_dis_member_trans_wd表产品名称非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part6_temp_0043;
CREATE TABLE adm_opt.quality_monitor_report_dd_part6_temp_0043 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = '${hivevar:load_dat}' AND TRIM(NVL(product_name,''))=''
;

INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part6')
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
    from_unixtime(unix_timestamp()) AS load_time                      -- 数据加载时间
   ,'公共模型_t_dis_trans_info_wd表唯一性校验' AS rule_name          -- 规则名称
   ,'智能存款交易信息大宽表 业务主键 order_id' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_dis_trans_info_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM (SELECT order_id,COUNT(*) FROM cdm.t_dis_trans_info_wd WHERE data_date = "${hivevar:load_dat}" GROUP BY order_id HAVING COUNT(*)>1)t1' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '智能存款交易信息大宽表主键重复' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0001 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_dis_trans_info_wd表第一次支取时间和第一次支取金额勾稽校验' AS rule_name          -- 规则名称
   ,'第一次支取时间不为空，那么第一次支取金额应大于0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_dis_trans_info_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_dis_trans_info_wd WHERE data_date = "${hivevar:load_dat}" AND product_id NOT IN("YJX","JJX","BJX","NJX","XCZ") AND first_draw_time IS NOT NULL AND first_draw_cptl_amt<=0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '第一次支取时间不为空，第一次支取金额应<=0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'first_draw_time,first_draw_cptl_amt' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0002 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_dis_trans_info_wd表最近一次支取时间和最近一次支取金额勾稽校验' AS rule_name          -- 规则名称
   ,'最近一次支取时间不为空，那么最近一次支取金额应大于0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_dis_trans_info_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*)  AS cnt FROM cdm.t_dis_trans_info_wd WHERE data_date = "${hivevar:load_dat}" AND product_id NOT IN("YJX","JJX","BJX","NJX","XCZ") AND last_draw_time IS NOT NULL AND lastt_draw_cptl_amt<=0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '最近一次支取时间不为空，最近一次支取金额应<=0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'last_draw_time,lastt_draw_cptl_amt' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0003 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_dis_trans_info_wd表剩余本金余额异常值校验' AS rule_name          -- 规则名称
   ,'剩余本金余额是否小于0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_dis_trans_info_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_dis_trans_info_wd WHERE data_date = "${hivevar:load_dat}" AND cptl_bal<0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '剩余本金余额小于0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'cptl_bal' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0004 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_dis_trans_info_wd表累计_提前支取次数和累计_提前支取金额勾稽校验' AS rule_name          -- 规则名称
   ,'累计_提前支取次数 > 0 累计_提前支取本金 是否大于0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_dis_trans_info_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_dis_trans_info_wd WHERE data_date = "${hivevar:load_dat}" AND all_advn_draw_cnt>0 AND all_advn_draw_cptl_amt<=0 AND all_advn_draw_intr_amt<=0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '累计_提前支取次数>0 累计_提前支取金额<=0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'all_advn_draw_cnt,all_advn_draw_cptl_amt' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0005 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_dis_trans_info_wd表累计_到期支取次数和累计_到期支取金额勾稽校验' AS rule_name          -- 规则名称
   ,'累计_到期支取次数 > 0 累计_到期支取本金 是否大于0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_dis_trans_info_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_dis_trans_info_wd WHERE data_date = "${hivevar:load_dat}"  AND all_expr_draw_cnt>0 AND all_expr_draw_cptl_amt<=0 AND all_expr_draw_intr_amt<=0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '累计_到期支取次数>0 累计_到期支取金额<=0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'all_expr_draw_cnt,all_expr_draw_cptl_amt' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0006 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_dis_trans_info_wd表当日_提前支取次数和当日_提前支取金额勾稽校验' AS rule_name          -- 规则名称
   ,'当日_提前支取次数 > 0 当日_提前支取本金 是否大于0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_dis_trans_info_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_dis_trans_info_wd WHERE data_date = "${hivevar:load_dat}" AND cur_advn_draw_cnt>0 AND cur_advn_draw_cptl_amt<=0 AND cur_advn_draw_intr_amt<=0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '当日_提前支取次数 > 0 当日_提前支取金额<=0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'cur_advn_draw_cnt,cur_advn_draw_cptl_amt' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0007 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_dis_trans_info_wd表当日_到期支取次数和当日_到期支取本金勾稽校验' AS rule_name          -- 规则名称
   ,'当日_到期支取次数 > 0 当日_到期支取本金 是否大于0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_dis_trans_info_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_dis_trans_info_wd WHERE data_date = "${hivevar:load_dat}" AND cur_expr_draw_cnt>0 AND cur_expr_draw_cptl_amt<=0 AND cur_expr_draw_intr_amt<=0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '当日_到期支取次数 > 0 当日_到期支取金额<=0' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'cur_expr_draw_cnt,cur_expr_draw_cptl_amt' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0008 t1;


INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part6')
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
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_dis_member_trans_wd表唯一性校验' AS rule_name          -- 规则名称
   ,'理财会员交易信息 业务主键 member_no,product_no,product_name,channel_no' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_dis_member_trans_wd' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM (SELECT member_no,product_no,product_name,channel_no,COUNT(*) FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = "${hivevar:load_dat}" GROUP BY member_no,product_no,product_name,channel_no HAVING COUNT(*)>1)t1' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '理财会员交易信息主键重复' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0009 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_dis_member_trans_wd表首次购买时间与首次购买金额勾稽校验1' AS rule_name          -- 规则名称
   ,'[首次购买时间]不为空,[首次购买金额]<=0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_dis_member_trans_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = "${hivevar:load_dat}" AND first_buy_time IS NOT NULL AND first_buy_amount<=0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '[首次购买时间]不为空,[首次购买金额]<=0' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'first_buy_time,first_buy_amount' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0010 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_dis_member_trans_wd表首次购买时间与首次购买金额勾稽校验2' AS rule_name          -- 规则名称
   ,'[首次购买时间]为空,[首次购买金额]>0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_dis_member_trans_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = "${hivevar:load_dat}" AND first_buy_time IS  NULL AND first_buy_amount>0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '[首次购买时间]为空,[首次购买金额]>0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'first_buy_time,first_buy_amount' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0011 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_dis_member_trans_wd表当日购买笔数与当日购买金额勾稽校验1' AS rule_name          -- 规则名称
   ,'[当日购买笔数]>0,[当日购买金额]<=0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_dis_member_trans_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = "${hivevar:load_dat}" AND today_buy_count>0 AND today_buy_amount<=0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '[当日购买笔数]>0,[当日购买金额]<=0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'today_buy_count,today_buy_amount' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人

FROM adm_opt.quality_monitor_report_dd_part6_temp_0012 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_dis_member_trans_wd表当日购买笔数与当日购买金额勾稽校验2' AS rule_name          -- 规则名称
   ,'[当日购买笔数]<=0,[当日购买金额]>0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_dis_member_trans_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = "${hivevar:load_dat}" AND today_buy_count<=0 AND today_buy_amount>0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '[当日购买笔数]<=0,[当日购买金额]>0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'today_buy_count,today_buy_amount' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0013 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time                      -- 数据加载时间
   ,'公共模型_t_ag_dis_member_trans_wd表累计购买笔数与累计购买金额勾稽校验1' AS rule_name          -- 规则名称
   ,'[累计购买笔数]>0,[累计购买金额]<=0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_dis_member_trans_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = "${hivevar:load_dat}" AND total_buy_count>0 AND total_buy_amount<=0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '[累计购买笔数]>0,[累计购买金额]<=0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'total_buy_count,total_buy_amount' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0014 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_dis_member_trans_wd表累计购买笔数与累计购买金额勾稽校验2' AS rule_name          -- 规则名称
   ,'[累计购买笔数]<=0,[累计购买金额]>0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_dis_member_trans_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = "${hivevar:load_dat}" AND total_buy_count<=0 AND total_buy_amount>0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '[累计购买笔数]<=0,[累计购买金额]>0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'total_buy_count,total_buy_amount' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0015 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_dis_member_trans_wd表最近一次购买时间与最近一次购买金额勾稽校验1' AS rule_name          -- 规则名称
   ,'[最近一次购买时间]不为空,[最近一次购买金额]<=0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_dis_member_trans_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = "${hivevar:load_dat}" AND lately_buy_time IS NOT NULL AND lately_buy_amount<=0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '[最近一次购买时间]不为空,[最近一次购买金额]<=0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'lately_buy_time,lately_buy_amount' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0016 t1;


INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part6')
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
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_dis_member_trans_wd表最近一次购买时间与最近一次购买金额勾稽校验2' AS rule_name          -- 规则名称
   ,'[最近一次购买时间]为空,[最近一次购买金额]>0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_dis_member_trans_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = "${hivevar:load_dat}" AND lately_buy_time IS  NULL AND lately_buy_amount>0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '[最近一次购买时间]为空,[最近一次购买金额]>0' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'lately_buy_time,lately_buy_amount' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0017 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_dis_member_trans_wd表最近一次的上一次购买时间与最近一次的上一次购买金额勾稽校验1' AS rule_name          -- 规则名称
   ,'[最近一次的上一次购买时间]不为空,[最近一次的上一次购买金额]<=0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_dis_member_trans_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = "${hivevar:load_dat}" AND pre_lately_buy_time IS NOT NULL AND pre_lately_buy_amount<=0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '[最近一次的上一次购买时间]不为空,[最近一次的上一次购买金额]<=0' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'pre_lately_buy_time,pre_lately_buy_amount' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0018 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_dis_member_trans_wd表最近一次的上一次购买时间与最近一次的上一次购买金额勾稽校验2' AS rule_name          -- 规则名称
   ,'[最近一次的上一次购买时间]为空,[最近一次的上一次购买金额]>0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_dis_member_trans_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = "${hivevar:load_dat}" AND pre_lately_buy_time IS  NULL AND pre_lately_buy_amount>0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '[最近一次的上一次购买时间]为空,[最近一次的上一次购买金额]>0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'pre_lately_buy_time,pre_lately_buy_amount' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0019 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_dis_member_trans_wd表当日支取笔数与当日支取金额勾稽校验1' AS rule_name          -- 规则名称
   ,'[当日支取笔数]<=0,[当日支取金额]>0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_dis_member_trans_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = "${hivevar:load_dat}" AND today_out_count<=0 AND today_out_amount>0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '[当日支取笔数]<=0,[当日支取金额]>0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'today_out_count,today_out_amount' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0020 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_dis_member_trans_wd表当日支取笔数与当日支取金额勾稽校验2' AS rule_name          -- 规则名称
   ,'[当日支取笔数]>0,[当日支取金额]<=0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_dis_member_trans_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = "${hivevar:load_dat}" AND today_out_count>0 AND today_out_amount<=0 AND product_no NOT IN("YJX","JJX","BJX","NJX","XCZ")' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '[当日支取笔数]>0,[当日支取金额]<=0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'today_out_count,today_out_amount' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0021 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_dis_member_trans_wd表累计支取笔数与累计支取金额勾稽校验1' AS rule_name          -- 规则名称
   ,'[累计支取笔数]<=0,[累计支取金额]>0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_dis_member_trans_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = "${hivevar:load_dat}" AND total_out_count<=0 AND total_out_amount>0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '[累计支取笔数]<=0,[累计支取金额]>0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'total_out_count,total_out_amount' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0022 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_dis_member_trans_wd表累计支取笔数与累计支取金额勾稽校验2' AS rule_name          -- 规则名称
   ,'[累计支取笔数]>0,[累计支取金额]>0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_dis_member_trans_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = "${hivevar:load_dat}" AND total_out_count>0 AND total_out_amount<=0 AND product_no NOT IN("YJX","JJX","BJX","NJX","XCZ")' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '[累计支取笔数]>0,[累计支取金额]<=0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'total_out_count,total_out_amount' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0023 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_dis_member_trans_wd表最近一次支取时间与最近一次支取金额勾稽校验1' AS rule_name          -- 规则名称
   ,'[最近一次支取时间]不为空,[最近一次支取金额]<=0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_dis_member_trans_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = "${hivevar:load_dat}" AND lately_out_time IS NOT NULL AND lately_out_amount<=0 AND product_no NOT IN("YJX","JJX","BJX","NJX","XCZ")' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '[最近一次支取时间]不为空,[最近一次支取金额]<=0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'lately_out_time,lately_out_amount' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0024 t1
;


INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part6')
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
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_dis_member_trans_wd表最近一次支取时间与最近一次支取金额勾稽校验2' AS rule_name          -- 规则名称
   ,'[最近一次支取时间]为空,[最近一次支取金额]>0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_dis_member_trans_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = "${hivevar:load_dat}" AND lately_out_time IS  NULL AND lately_out_amount>0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '[最近一次支取时间]为空,[最近一次支取金额]>0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'lately_out_time,lately_out_amount' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0025 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_dis_member_trans_wd表最近一次的上一次支取时间与最近一次的上一次支取金额勾稽校验1' AS rule_name          -- 规则名称
   ,'[最近一次的上一次支取时间]为空,[最近一次的上一次支取金额]>0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_dis_member_trans_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = "${hivevar:load_dat}" AND pre_lately_out_time IS  NULL AND pre_lately_out_amount>0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '[最近一次的上一次支取时间]为空,[最近一次的上一次支取金额]>0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'pre_lately_out_time,pre_lately_out_amount' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0026 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_dis_member_trans_wd表最近一次的上一次支取时间与最近一次的上一次支取金额勾稽校验2' AS rule_name          -- 规则名称
   ,'[最近一次的上一次支取时间]不为空,[最近一次的上一次支取金额]<=0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_dis_member_trans_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = "${hivevar:load_dat}" AND pre_lately_out_time IS NOT NULL AND pre_lately_out_amount<=0 AND product_no NOT IN("YJX","JJX","BJX","NJX","XCZ")' AS rule_content       --规则内容"
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '[最近一次的上一次支取时间]不为空,[最近一次的上一次支取金额]<=0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'pre_lately_out_time,pre_lately_out_amount' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0027 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_dis_member_trans_wd表当日_提前支取次数与当日_提前支取本金、当日_提前支取利息勾稽校验1' AS rule_name          -- 规则名称
   ,'[当日_提前支取次数]<=0,[当日_提前支取本金]>0或[当日_提前支取利息]>0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_dis_member_trans_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = "${hivevar:load_dat}" AND cur_advn_draw_cnt<=0 AND (cur_advn_draw_cptl_amt>0 OR cur_advn_draw_intr_amt>0)' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '[当日_提前支取次数]<=0,[当日_提前支取本金]>0或[当日_提前支取利息]>0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'cur_advn_draw_cnt,cur_advn_draw_cptl_amt,cur_advn_draw_intr_amt' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0028 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_dis_member_trans_wd表当日_到期支取次数与当日_到期支取本金、当日_到期支取利息勾稽校验1' AS rule_name          -- 规则名称
   ,'[当日_到期支取次数]<=0,[当日_到期支取本金]>0或[当日_到期支取利息]>0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_dis_member_trans_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = "${hivevar:load_dat}" AND cur_expr_draw_cnt<=0 AND (cur_expr_draw_cptl_amt>0 OR cur_expr_draw_intr_amt>0)' AS rule_content       --规则内容"
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '[当日_到期支取次数]<=0,[当日_到期支取本金]>0或[当日_到期支取利息]>0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'cur_expr_draw_cnt,cur_expr_draw_cptl_amt,cur_expr_draw_intr_amt' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0029 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_dis_member_trans_wd表当日_提前支取次数与当日_提前支取本金、当日_提前支取利息勾稽校验2' AS rule_name          -- 规则名称
   ,'[当日_提前支取次数]>0,[当日_提前支取本金]<=0和[当日_提前支取利息]<=0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_dis_member_trans_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = "${hivevar:load_dat}" AND cur_advn_draw_cnt>0 AND cur_advn_draw_cptl_amt<=0 AND cur_advn_draw_intr_amt<=0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '[当日_提前支取次数]>0,[当日_提前支取本金]<=0和[当日_提前支取利息]<=0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'cur_advn_draw_cnt,cur_advn_draw_cptl_amt,cur_advn_draw_intr_amt' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0030 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_dis_member_trans_wd表当日_到期支取次数与当日_到期支取本金、当日_到期支取利息勾稽校验2' AS rule_name          -- 规则名称
   ,'[当日_到期支取次数]>0,[当日_到期支取本金]<=0和[当日_到期支取利息]<=0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_dis_member_trans_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = "${hivevar:load_dat}" AND cur_expr_draw_cnt>0 AND cur_expr_draw_cptl_amt<=0 AND cur_expr_draw_intr_amt<=0' AS rule_content       --规则内容"
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '[当日_到期支取次数]>0,[当日_到期支取本金]<=0和[当日_到期支取利息]<=0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'cur_expr_draw_cnt,cur_expr_draw_cptl_amt,cur_expr_draw_intr_amt' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0031 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_dis_member_trans_wd表累计_提前支取次数与累计_提前支取本金、累计_提前支取利息勾稽校验1' AS rule_name          -- 规则名称
   ,'[累计_提前支取次数]<=0,[累计_提前支取本金]>0或[累计_提前支取利息]>0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_dis_member_trans_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = "${hivevar:load_dat}" AND all_advn_draw_cnt<=0 AND (all_advn_draw_cptl_amt>0 OR all_advn_draw_intr_amt>0)' AS rule_content       --规则内容"
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '[累计_提前支取次数]<=0,[累计_提前支取本金]>0或[累计_提前支取利息]>0' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'all_advn_draw_cnt,all_advn_draw_cptl_amt,all_advn_draw_intr_amt' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0032 t1;

INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part6')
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
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_dis_member_trans_wd表累计_到期支取次数与累计_到期支取本金、累计_到期支取利息勾稽校验1' AS rule_name          -- 规则名称
   ,'[累计_到期支取次数]<=0,[累计_到期支取本金]>0或[累计_到期支取利息]>0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_dis_member_trans_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = "${hivevar:load_dat}" AND all_expr_draw_cnt<=0 AND (all_expr_draw_cptl_amt>0 OR all_expr_draw_intr_amt>0)' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '[累计_到期支取次数]<=0,[累计_到期支取本金]>0或[累计_到期支取利息]>0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'all_expr_draw_cnt,all_expr_draw_cptl_amt,all_expr_draw_intr_amt' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0033 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_dis_member_trans_wd表累计_提前支取次数与累计_提前支取本金、累计_提前支取利息勾稽校验2' AS rule_name          -- 规则名称
   ,'[累计_提前支取次数]>0,[累计_提前支取本金]<=0和[累计_提前支取利息]<=0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_dis_member_trans_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = "${hivevar:load_dat}" AND all_advn_draw_cnt>0 AND all_advn_draw_cptl_amt<=0 AND all_advn_draw_intr_amt<=0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '[累计_提前支取次数]>0,[累计_提前支取本金]<=0和[累计_提前支取利息]<=0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'all_advn_draw_cnt,all_advn_draw_cptl_amt,all_advn_draw_intr_amt' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0034 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_dis_member_trans_wd表累计_到期支取次数与累计_到期支取本金、累计_到期支取利息勾稽校验2' AS rule_name          -- 规则名称
   ,'[累计_到期支取次数]>0,[累计_到期支取本金]<=0和[累计_到期支取利息]<=0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_dis_member_trans_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = "${hivevar:load_dat}" AND all_expr_draw_cnt>0 AND all_expr_draw_cptl_amt<=0 AND all_expr_draw_intr_amt<=0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '[累计_到期支取次数]>0,[累计_到期支取本金]<=0和[累计_到期支取利息]<=0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'all_expr_draw_cnt,all_expr_draw_cptl_amt,all_expr_draw_intr_amt' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0035 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_dis_member_trans_wd表首次购买日购买金额与首次购买日购买笔数勾稽校验1' AS rule_name          -- 规则名称
   ,'[首次购买日购买金额]>0,[首次购买日购买笔数]<=0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_dis_member_trans_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = "${hivevar:load_dat}" AND first_day_buy_amt>0 AND first_day_buy_cnt<=0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '[首次购买日购买金额]>0,[首次购买日购买笔数]<=0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'first_day_buy_amt,first_day_buy_cnt' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0036 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_dis_member_trans_wd表首次购买日购买金额与首次购买日购买笔数勾稽校验2' AS rule_name          -- 规则名称
   ,'[首次购买日购买金额]<=0,[首次购买日购买笔数]>0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_dis_member_trans_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = "${hivevar:load_dat}" AND first_day_buy_amt<=0 AND first_day_buy_cnt>0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '[首次购买日购买金额]<=0,[首次购买日购买笔数]>0' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'first_day_buy_amt,first_day_buy_cnt' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0037 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_dis_member_trans_wd表本月持仓天数与本月累计持仓金额勾稽校验1' AS rule_name          -- 规则名称
   ,'本月持仓天数>0 本月累计持仓金额 <=0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_dis_member_trans_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = "${hivevar:load_dat}" AND cur_hold_days>0 AND cur_total_hold_amount<=0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '本月持仓天数>0 本月累计持仓金额 <=0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'cur_hold_days,cur_total_hold_amount' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0038 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_dis_member_trans_wd表本月持仓天数与本月累计持仓金额勾稽校验2' AS rule_name          -- 规则名称
   ,'本月持仓天数<=0 本月累计持仓金额 >0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_dis_member_trans_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = "${hivevar:load_dat}" AND cur_hold_days<=0 AND cur_total_hold_amount>0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '本月持仓天数<=0 本月累计持仓金额 >0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'cur_hold_days,cur_total_hold_amount' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0039 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_dis_member_trans_wd表会员号非空校验' AS rule_name          -- 规则名称
   ,'会员号member_no是否为空' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_dis_member_trans_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = "${hivevar:load_dat}" AND TRIM(NVL(member_no,""))=""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '会员号member_no为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'member_no' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0040 t1
;

INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part6')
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
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_dis_member_trans_wd表证件号码非空校验' AS rule_name          -- 规则名称
   ,'证件号码cert_id是否为空' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_dis_member_trans_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = "${hivevar:load_dat}" AND TRIM(NVL(cert_id,""))=""' AS rule_content       --规则内容"
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '证件号码cert_id为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'cert_id' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0041 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_dis_member_trans_wd表中台产品编号非空校验' AS rule_name          -- 规则名称
   ,'中台产品编号product_no是否为空' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_dis_member_trans_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = "${hivevar:load_dat}" AND TRIM(NVL(product_no,""))=""' AS rule_content       --规则内容"
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '中台产品编号product_no为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'product_no' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0042 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_dis_member_trans_wd表产品名称非空校验' AS rule_name          -- 规则名称
   ,'产品名称product_name是否为空' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_dis_member_trans_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_dis_member_trans_wd WHERE data_date = "${hivevar:load_dat}" AND TRIM(NVL(product_name,""))=""' AS rule_content       --规则内容"
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '产品名称product_name为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'product_name' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part6_temp_0043 t1
;

-- 输出加工完成事件
INSERT OVERWRITE DIRECTORY '/user/etl/ctl/smart/adm_opt/quality/OK/${hivevar:load_dat}/quality_monitor_report_dd_part6' SELECT '';



