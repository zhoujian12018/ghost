-- 目 标 表:
--           [adm_opt.quality_monitor_report_dd][质量监控报表]
-- 源 表 名:
--           [cdm.st_loan_loan_info_wd][标准层大宽表-贷款账单]
--           [std.sp_eas001_t_gl_voucher_a][]
--           [std.sp_eas001_t_gl_voucherentry_a][]
--           [std.sp_eas001_t_bd_accountview_a][]
--           [cdm.st_loan_repay_detail_wd][协议_还款明细_大宽表]
--           [std.st_loan_repay_detail][还款流水]
-- 源表码值：
-- 加载策略: [01] (注,00:其他 01:覆盖,02:更新,03:追加,04:拉链)
-- 保留策略：30天 (1天,5天,10天,1月,3月,6月,12月,18月,24月)
-- 运行周期: [1] (注, 1:天,2:星期,3:旬,4:月,5:季,6:半年,7:年，00:其他)
-- 脚本功能: 源表数据抽数加工至目标表
-- 创建时间: 2023-10-19
-- 保障时间: [07:30][08:30][][]
-- 行内负责人: 李丹妮
-- 文 件 名: quality_monitor_report_dd_part2.sql
-- 作    者: linjilu
-- 需 求 方: 模型
-- 修改记录:
-- 20231227 linjilu 添加一条规则
-- 20231108 linjilu 修改2条告警内容仅在命中时显示
-- 20231129 linjilu 融资保理总账排除福费廷三级科目 11701005
-- 20231226 linjilu 调整公共模型_st_loan_loan_info_wd客户联系电话完整性校验,ft过滤1010010产品
-- 20240830 sunliubo 融资保理总账排除福费廷科目fnumber NOT LIKE '117010%'
-- ----------------------------------------------------------------------------------------------







-- 清空
ALTER TABLE adm_opt.quality_monitor_report_dd DROP IF EXISTS PARTITION(data_date = '${hivevar:load_dat}',partition_flag='part2');
ALTER TABLE adm_opt.quality_monitor_report_dd ADD IF NOT EXISTS PARTITION(data_date = '${hivevar:load_dat}',partition_flag='part2');


-- 公共模型_st_loan_loan_info_wd表唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part2_temp_0001;
CREATE TABLE adm_opt.quality_monitor_report_dd_part2_temp_0001 AS
SELECT COUNT(*) AS cnt FROM (SELECT bill_no,COUNT(*) FROM cdm.st_loan_loan_info_wd WHERE data_date = '${hivevar:load_dat}' GROUP BY bill_no HAVING COUNT(*)>1) t1
;

-- 公共模型_st_loan_loan_info_wd对公在贷本金余额总分校验
DROP TABLE adm_opt.quality_monitor_report_dd_part2_temp_0003;
CREATE TABLE adm_opt.quality_monitor_report_dd_part2_temp_0003 AS
SELECT COALESCE(t1.loan_cptl_bal,0) - COALESCE(t2.loan_cptl_bal,0) AS diff_cptl_bal
FROM
(SELECT SUM(loan_cptl_bal) AS loan_cptl_bal FROM cdm.st_loan_loan_info_wd WHERE data_date = '${hivevar:load_dat}' AND product_type LIKE '对公%' AND write_off_flag = '否' AND product_id NOT IN ('1020010','1020020','1130020','2070') AND bill_status != '冲销')t1
LEFT JOIN (SELECT NVL(ABS(SUM(CASE t2.fentrydc WHEN 0 THEN foriginalamount ELSE 0 END)-SUM(CASE t2.fentrydc WHEN 1 THEN foriginalamount ELSE 0 END)),0) AS loan_cptl_bal 
                        FROM std.sp_eas001_t_gl_voucher_a t1 
                        LEFT JOIN std.sp_eas001_t_gl_voucherentry_a t2    ON t1.fid = t2.fbillid         
			WHERE t2.faccountid IN   (SELECT fid FROM std.sp_eas001_t_bd_accountview_a 
                                                WHERE (fnumber LIKE '1140%'  OR fnumber = '12151005' OR fnumber ='12200505')))t2 ON 1=1;

-- 公共模型_st_loan_loan_info_wd融资保理在贷本金余额总分校验
DROP TABLE adm_opt.quality_monitor_report_dd_part2_temp_0004;
CREATE TABLE adm_opt.quality_monitor_report_dd_part2_temp_0004 AS
SELECT COALESCE(t1.loan_cptl_bal,0) - COALESCE(t2.loan_cptl_bal,0) AS diff_cptl_bal
FROM
(SELECT SUM(loan_cptl_bal) AS loan_cptl_bal FROM cdm.st_loan_loan_info_wd WHERE data_date = '${hivevar:load_dat}' AND product_type ='贸易融资' AND write_off_flag = '否'AND bill_status != '冲销')t1
LEFT JOIN (SELECT NVL(ABS(SUM(CASE t2.fentrydc WHEN 0 THEN foriginalamount ELSE 0 END)-SUM(CASE t2.fentrydc WHEN 1 THEN foriginalamount ELSE 0 END)),0) AS loan_cptl_bal
                        FROM std.sp_eas001_t_gl_voucher_a t1 
                        LEFT JOIN std.sp_eas001_t_gl_voucherentry_a t2   ON t1.fid = t2.fbillid 
                        WHERE t2.faccountid IN  (SELECT fid FROM std.sp_eas001_t_bd_accountview_a  WHERE fnumber LIKE '1170%' AND fnumber NOT LIKE '117010%'))t2 ON 1=1;

-- 公共模型_st_loan_loan_info_wd个人经营贷款在贷本金余额总分校验
DROP TABLE adm_opt.quality_monitor_report_dd_part2_temp_0005;
CREATE TABLE adm_opt.quality_monitor_report_dd_part2_temp_0005 AS
SELECT COALESCE(t1.loan_cptl_bal,0) - COALESCE(t2.loan_cptl_bal,0) AS diff_cptl_bal
FROM
(SELECT SUM(loan_cptl_bal) AS loan_cptl_bal FROM cdm.st_loan_loan_info_wd WHERE data_date = '${hivevar:load_dat}' AND product_type ='对私-个人经营性贷款' AND write_off_flag = '否' AND bill_status != '冲销')t1
LEFT JOIN (SELECT NVL(ABS(SUM(CASE t2.fentrydc WHEN 0 THEN foriginalamount ELSE 0 END)-SUM(CASE t2.fentrydc WHEN 1 THEN foriginalamount ELSE 0 END)),0) AS loan_cptl_bal 
                        FROM std.sp_eas001_t_gl_voucher_a t1 
                        LEFT JOIN std.sp_eas001_t_gl_voucherentry_a t2   ON t1.fid = t2.fbillid 
                        WHERE t2.faccountid IN  (SELECT fid FROM std.sp_eas001_t_bd_accountview_a 
                                                WHERE (fnumber LIKE '115005%'   OR fnumber = '12150510'  OR fnumber ='12150515' OR fnumber ='12200520'  OR fnumber ='12200525')))t2 ON 1=1
;

-- 公共模型_st_loan_loan_info_wd个人消费贷款在贷本金余额总分校验
DROP TABLE adm_opt.quality_monitor_report_dd_part2_temp_0006;
CREATE TABLE adm_opt.quality_monitor_report_dd_part2_temp_0006 AS
SELECT COALESCE(t1.loan_cptl_bal,0) - COALESCE(t2.loan_cptl_bal,0) AS diff_cptl_bal
FROM
(SELECT SUM(loan_cptl_bal) AS loan_cptl_bal  FROM cdm.st_loan_loan_info_wd WHERE data_date = '${hivevar:load_dat}' AND product_type ='对私-个人消费性贷款' AND write_off_flag = '否' AND bill_status != '冲销')t1
LEFT JOIN(SELECT NVL(ABS(SUM(CASE t2.fentrydc WHEN 0 THEN foriginalamount ELSE 0 END)-SUM(CASE t2.fentrydc WHEN 1 THEN foriginalamount ELSE 0 END)),0) AS loan_cptl_bal 
                        FROM std.sp_eas001_t_gl_voucher_a t1 
                        LEFT JOIN std.sp_eas001_t_gl_voucherentry_a t2   ON t1.fid = t2.fbillid 
                        WHERE t2.faccountid IN   (SELECT fid FROM std.sp_eas001_t_bd_accountview_a 
                                                WHERE (fnumber LIKE '115010%'   OR fnumber = '12150505' OR fnumber ='12150520'  OR fnumber ='12150521'  OR fnumber ='12200515' OR  fnumber ='12200527')))t2 ON 1=1
;

-- 公共模型_st_loan_loan_info_wd放款金额校验
DROP TABLE adm_opt.quality_monitor_report_dd_part2_temp_0007;
CREATE TABLE adm_opt.quality_monitor_report_dd_part2_temp_0007 AS
SELECT COUNT(*) AS cnt FROM
(SELECT product_mark,bill_no,debit_amt FROM cdm.st_loan_loan_info_wd WHERE data_date = '${hivevar:load_dat}' AND bill_status !='冲销')t1 LEFT JOIN  
(SELECT product_mark,bill_no,SUM(repay_should_cptl_amt) repay_should_cptl_amt FROM cdm.st_loan_repay_detail_wd WHERE data_date='${hivevar:load_dat}' AND repay_cur_status<>'冲销' GROUP BY product_mark,bill_no) t2
ON t1.product_mark=t2.product_mark AND t1.bill_no=t2.bill_no
WHERE t1.debit_amt<>t2.repay_should_cptl_amt
;

-- 公共模型_st_loan_loan_info_wd放款与起息日期校验
DROP TABLE adm_opt.quality_monitor_report_dd_part2_temp_0008;
CREATE TABLE adm_opt.quality_monitor_report_dd_part2_temp_0008 AS
SELECT COUNT(*) AS cnt FROM cdm.st_loan_loan_info_wd WHERE data_date = '${hivevar:load_dat}' AND bill_status !='冲销' AND bill_grant_day<>cntr_strt_ints_day
;

-- 公共模型_st_loan_loan_info_wd产品编号完整性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part2_temp_0009;
CREATE TABLE adm_opt.quality_monitor_report_dd_part2_temp_0009 AS
SELECT COUNT(*) AS cnt FROM cdm.st_loan_loan_info_wd WHERE data_date = '${hivevar:load_dat}' AND bill_status !='冲销' AND TRIM(NVL(product_id,''))=''
;

-- 公共模型_st_loan_loan_info_wd产品名称完整性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part2_temp_0010;
CREATE TABLE adm_opt.quality_monitor_report_dd_part2_temp_0010 AS
SELECT COUNT(*) AS cnt FROM cdm.st_loan_loan_info_wd WHERE data_date = '${hivevar:load_dat}' AND bill_status !='冲销' AND TRIM(NVL(product_kind,''))=''
;

-- 公共模型_st_loan_loan_info_wd产品类型准确性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part2_temp_0011;
CREATE TABLE adm_opt.quality_monitor_report_dd_part2_temp_0011 AS
SELECT COUNT(*) AS cnt FROM cdm.st_loan_loan_info_wd WHERE data_date = '${hivevar:load_dat}' AND bill_status !='冲销' AND product_id NOT IN('1020010','1020020','1130020') AND product_type NOT IN('对私-个人经营性贷款','对公-经营性贷款','委托贷款','垫款','对私-个人消费性贷款','贸易融资','对公-固定资产贷款')
;

-- 公共模型_st_loan_loan_info_wd担保方式准确性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part2_temp_0012;
CREATE TABLE adm_opt.quality_monitor_report_dd_part2_temp_0012 AS
SELECT COUNT(*) AS cnt FROM cdm.st_loan_loan_info_wd WHERE data_date = '${hivevar:load_dat}' AND bill_status !='冲销' AND product_mark<>'zyxj' AND grnt_mode NOT IN('质押','抵押','保证','信用','组合','其它')
;

-- 公共模型_st_loan_loan_info_wd在贷本金余额与应还实还交叉校验
DROP TABLE adm_opt.quality_monitor_report_dd_part2_temp_0013;
CREATE TABLE adm_opt.quality_monitor_report_dd_part2_temp_0013 AS
SELECT COUNT(1) AS cnt FROM
(SELECT  product_mark,bill_no,loan_cptl_bal FROM  cdm.st_loan_loan_info_wd t1
WHERE data_date = '${hivevar:load_dat}' AND bill_status <>'冲销' AND bill_no <> '2020010714053101020300000021')t1
JOIN
(SELECT product_mark,bill_no,SUM(repay_should_cptl_amt) repay_should_cptl_amt FROM cdm.st_loan_repay_detail_wd t1 
WHERE data_date = '${hivevar:load_dat}' GROUP BY product_mark,bill_no)t2 ON t1.bill_no=t2.bill_no AND t1.product_mark=t2.product_mark
JOIN 
(SELECT product_mark,business_no,SUM(repay_cptl_amt) repay_cptl_amt FROM std.st_loan_repay_detail 
WHERE data_date = '${hivevar:load_dat}' GROUP BY product_mark,business_no) t3 ON t1.bill_no=t3.business_no AND t1.product_mark=t3.product_mark
WHERE t1.loan_cptl_bal<>t2.repay_should_cptl_amt - t3.repay_cptl_amt
;

-- 公共模型_st_loan_loan_info_wd在贷本金余额异常值校验
DROP TABLE adm_opt.quality_monitor_report_dd_part2_temp_0014;
CREATE TABLE adm_opt.quality_monitor_report_dd_part2_temp_0014 AS
SELECT COUNT(*) AS cnt FROM  cdm.st_loan_loan_info_wd t1 WHERE data_date = '${hivevar:load_dat}' AND bill_status !='冲销' AND loan_cptl_bal<0
;

--公共模型_st_loan_loan_info_wd借据状态枚举值准确性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part2_temp_0015;
CREATE TABLE adm_opt.quality_monitor_report_dd_part2_temp_0015 AS
SELECT COUNT(*) AS cnt FROM  cdm.st_loan_loan_info_wd t1 WHERE data_date = '${hivevar:load_dat}' AND bill_status NOT IN('正常','逾期','结清','非应计','冲销')
;

--公共模型_st_loan_loan_info_wd五级分类完整性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part2_temp_0016;
CREATE TABLE adm_opt.quality_monitor_report_dd_part2_temp_0016 AS
SELECT COUNT(*) AS cnt FROM cdm.st_loan_loan_info_wd WHERE data_date = '${hivevar:load_dat}' AND bill_status !='冲销' AND product_mark NOT IN ('mt','sll','zl','xjwy','zs','xjsll','za') AND TRIM(NVL(bill_five_class,''))=''
;


--公共模型_st_loan_loan_info_wd还款总额交叉校验
DROP TABLE adm_opt.quality_monitor_report_dd_part2_temp_0017;
CREATE TABLE adm_opt.quality_monitor_report_dd_part2_temp_0017 AS
SELECT COUNT(*) AS cnt FROM
(SELECT product_mark,bill_no,repay_amt FROM cdm.st_loan_loan_info_wd WHERE data_date = '${hivevar:load_dat}' AND bill_status !='冲销') t1 
JOIN
(SELECT product_mark,bill_no,SUM(repay_all_amt) repay_all_amt FROM cdm.st_loan_repay_detail_wd WHERE data_date = '${hivevar:load_dat}' GROUP BY product_mark,bill_no) t2  ON t1.bill_no=t2.bill_no AND t1.product_mark=t2.product_mark
WHERE repay_amt<>repay_all_amt
;

--公共模型_st_loan_loan_info_wd借据状态与在贷余额勾稽校验（结清）
DROP TABLE adm_opt.quality_monitor_report_dd_part2_temp_0018;
CREATE TABLE adm_opt.quality_monitor_report_dd_part2_temp_0018 AS
SELECT COUNT(*) AS cnt  FROM cdm.st_loan_loan_info_wd WHERE data_date = '${hivevar:load_dat}' AND bill_status='结清' AND (loan_cptl_bal>0 OR loan_intr_bal>0) AND repay_lately_time<='${hivevar:load_dat}'
;

--公共模型_st_loan_loan_info_wd借据状态与逾期天数勾稽校验
DROP TABLE adm_opt.quality_monitor_report_dd_part2_temp_0019;
CREATE TABLE adm_opt.quality_monitor_report_dd_part2_temp_0019 AS
SELECT COUNT(*) AS cnt FROM cdm.st_loan_loan_info_wd WHERE data_date = '${hivevar:load_dat}' AND product_mark<>'jdbt' AND bill_status='逾期' AND ovrd_cur_days<=0
;

--公共模型_st_loan_loan_info_wd借据状态与在贷余额勾稽校验（正常）
DROP TABLE adm_opt.quality_monitor_report_dd_part2_temp_0020;
CREATE TABLE adm_opt.quality_monitor_report_dd_part2_temp_0020 AS
SELECT COUNT(*) AS cnt FROM cdm.st_loan_loan_info_wd WHERE data_date = '${hivevar:load_dat}' AND bill_status='正常' AND loan_cptl_bal=0 AND loan_intr_bal=0
;

--共模型_st_loan_loan_info_wd逾期天数准确性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part2_temp_0021;
CREATE TABLE adm_opt.quality_monitor_report_dd_part2_temp_0021 AS
SELECT COUNT(*) AS cnt FROM cdm.st_loan_loan_info_wd WHERE data_date = '${hivevar:load_dat}' AND product_mark NOT IN('hb','hbxlh','hbxzd') AND bill_status <> '冲销' AND ovrd_cur_days>0 AND GREATEST(ovrd_cur_amt,ovrd_cur_intr_amt,ovrd_cur_dflt_intr_amt,ovrd_cur_cmpn_intr_amt)<=0
;

--公共模型_st_loan_loan_info_wd当前逾期本金金额与本金逾期天数勾稽校验
DROP TABLE adm_opt.quality_monitor_report_dd_part2_temp_0022;
CREATE TABLE adm_opt.quality_monitor_report_dd_part2_temp_0022 AS
SELECT COUNT(*) AS cnt FROM cdm.st_loan_loan_info_wd WHERE data_date = '${hivevar:load_dat}' AND bill_status <> '冲销' AND ovrd_cur_amt>0 AND ovrd_ctpl_days<=0
;

--公共模型_st_loan_loan_info_wd当前逾期利息金额与利息逾期天数勾稽校验
DROP TABLE adm_opt.quality_monitor_report_dd_part2_temp_0023;
CREATE TABLE adm_opt.quality_monitor_report_dd_part2_temp_0023 AS
SELECT COUNT(*) AS cnt FROM cdm.st_loan_loan_info_wd WHERE data_date = '${hivevar:load_dat}' AND bill_status <> '冲销' AND ovrd_cur_intr_amt>0 AND ovrd_intr_days<=0  
;

--公共模型_st_loan_loan_info_wd下次还款时间准确性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part2_temp_0024;
CREATE TABLE adm_opt.quality_monitor_report_dd_part2_temp_0024 AS
SELECT COUNT(*)  AS cnt FROM cdm.st_loan_loan_info_wd WHERE data_date = '${hivevar:load_dat}' AND bill_status NOT IN ('结清','冲销') AND TRIM(NVL(repay_next_time,''))=''
;

--公共模型_st_loan_loan_info_wd客户姓名完整性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part2_temp_0025;
CREATE TABLE adm_opt.quality_monitor_report_dd_part2_temp_0025 AS
SELECT COUNT(*) AS cnt FROM cdm.st_loan_loan_info_wd WHERE data_date = '${hivevar:load_dat}' AND bill_status <> '冲销' AND TRIM(NVL(cust_name,''))=''
;

--公共模型_st_loan_loan_info_wd客户证件号码完整性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part2_temp_0026;
CREATE TABLE adm_opt.quality_monitor_report_dd_part2_temp_0026 AS
SELECT COUNT(*) AS cnt FROM cdm.st_loan_loan_info_wd WHERE data_date = '${hivevar:load_dat}' AND bill_status <> '冲销' AND TRIM(NVL(cust_crtf_no,''))=''
;

--公共模型_st_loan_loan_info_wd客户联系电话完整性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part2_temp_0027;
CREATE TABLE adm_opt.quality_monitor_report_dd_part2_temp_0027 AS
SELECT COUNT(*) AS cnt FROM cdm.st_loan_loan_info_wd WHERE data_date = '${hivevar:load_dat}' AND bill_status <> '冲销' AND NOT(product_mark='credit' AND product_kind IN('普通流动资金贷款','商业承兑汇票贴现','银行承兑汇票贴现') OR product_mark='ft' AND product_id='1010010') AND bill_no<>'HHBP170919000010910'  AND TRIM(NVL(cust_telephone,''))=''
;

--公共模型_st_loan_loan_info_wd证件号码长度校验
DROP TABLE adm_opt.quality_monitor_report_dd_part2_temp_0028;
CREATE TABLE adm_opt.quality_monitor_report_dd_part2_temp_0028 AS
SELECT COUNT(*) AS cnt FROM cdm.st_loan_loan_info_wd 
WHERE data_date = '${hivevar:load_dat}' AND cust_crtf_type='身份证' AND LENGTH(TRIM(cust_crtf_no))<>15 AND LENGTH(TRIM(cust_crtf_no))<>18
;

--公共模型_st_loan_loan_info_wd借据状态与与逾期天数勾稽校验(正常)
DROP TABLE adm_opt.quality_monitor_report_dd_part2_temp_0002;
CREATE TABLE adm_opt.quality_monitor_report_dd_part2_temp_0002 AS
SELECT COUNT(*) AS cnt FROM cdm.st_loan_loan_info_wd WHERE data_date = '${hivevar:load_dat}' AND bill_status='正常' AND (product_mark<>'ft' AND ovrd_cur_days>0 OR product_mark='ft' AND ovrd_cur_days>1)
;

INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part2')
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
   ,'公共模型_st_loan_loan_info_wd表唯一性校验' AS rule_name          -- 规则名称
   ,'bill_no业务主键是否重复' AS rule_dscr                            -- 规则描述
   ,'公共模型' AS rule_belong                        -- 规则归属
   ,'cdm' AS rule_db1                                -- 规则库名1（主体）
   ,'' AS rule_db2                                   -- 规则库名2
   ,'' AS rule_db3                                   -- 规则库名3
   ,'cdm.st_loan_loan_info_wd' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type                     --校验类型
   ,'单sql校验' AS rule_type                         --规则类型
   ,'SELECT COUNT(*) AS cnt FROM (SELECT bill_no,COUNT(*) FROM cdm.st_loan_loan_info_wd WHERE data_date = "${hivevar:load_dat}" GROUP BY bill_no HAVING COUNT(*)>1) t1' AS rule_content       --规则内容
   ,'>' AS contrast_type                             --对比关系
   ,'0' AS contrast_value                            --对比值
   ,'启动' AS rule_status                            --规则状态
   ,'高' AS rule_level                               --规则等级
   ,'强2' AS strong_weak                             --强弱规则
   , CASE WHEN cnt > 0 THEN '借据宽表数据重复' ELSE '' END AS alarm_content              --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type                                --通知类型
   ,'ALL' AS related_fields                           --涉及字段
   ,'表级' AS monitor_objects                        --监控对象
   ,'李丹妮' AS director                             --负责人
FROM adm_opt.quality_monitor_report_dd_part2_temp_0001 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_loan_info_wd对公在贷本金余额总分校验' AS rule_name          -- 规则名称
   ,'对公业务的在贷本金余额之和是否与财务总账相等' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'std' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.st_loan_loan_info_wd；std.sp_eas001_t_gl_voucher；std.sp_eas001_t_gl_voucherentry_a；std.sp_eas001_t_bd_accountview_a' AS rule_table         -- 规则表名
   ,'财务总分校验' AS check_type         --校验类型
   ,'双sql校验' AS rule_type          --规则类型
   ,'SELECT COALESCE(t1.loan_cptl_bal,0) - COALESCE(t2.loan_cptl_bal,0) AS diff_cptl_bal FROM (SELECT SUM(loan_cptl_bal) AS loan_cptl_bal FROM cdm.st_loan_loan_info_wd WHERE data_date = "${hivevar:load_dat}" AND product_type like "对公%" and write_off_flag = "否" and product_id not in ("1020010","1020020","1130020","2070") and bill_status != "冲销")t1 LEFT JOIN (SELECT NVL(ABS(SUM(CASE t2.fentrydc WHEN 0 THEN foriginalamount ELSE 0 END)-SUM(CASE t2.fentrydc WHEN 1 THEN foriginalamount ELSE 0 END)),0) AS loan_cptl_bal  FROM std.sp_eas001_t_gl_voucher_a t1 LEFT JOIN std.sp_eas001_t_gl_voucherentry_a t2  ON t1.fid = t2.fbillid  WHERE t2.faccountid IN  (SELECT fid FROM std.sp_eas001_t_bd_accountview_a  WHERE (fnumber LIKE "1140%" OR fnumber = "12151005"    OR fnumber ="12200505")))t2 ON 1=1' AS rule_content       --规则内容"
   ,'<>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN diff_cptl_bal <> 0 THEN '对公业务的在贷本金余额之和与财务总账不相等' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN diff_cptl_bal <> 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'loan_cptl_bal' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part2_temp_0003 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_loan_info_wd融资保理在贷本金余额总分校验' AS rule_name          -- 规则名称
   ,'融资保理业务的在贷本金余额之和是否与财务总账相等' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'std' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.st_loan_loan_info_wd；std.sp_eas001_t_gl_voucher；std.sp_eas001_t_gl_voucherentry_a；std.sp_eas001_t_bd_accountview_a' AS rule_table         -- 规则表名
   ,'财务总分校验' AS check_type         --校验类型
   ,'双sql校验' AS rule_type          --规则类型
   ,'SELECT COALESCE(t1.loan_cptl_bal,0) - COALESCE(t2.loan_cptl_bal,0) AS diff_cptl_bal FROM (SELECT SUM(loan_cptl_bal) AS loan_cptl_bal FROM cdm.st_loan_loan_info_wd WHERE data_date = "${hivevar:load_dat}" AND product_type ="贸易融资" AND write_off_flag = "否" AND bill_status != "冲销")t1 LEFT JOIN (SELECT NVL(ABS(SUM(CASE t2.fentrydc WHEN 0 THEN foriginalamount ELSE 0 END)-SUM(CASE t2.fentrydc WHEN 1 THEN foriginalamount ELSE 0 END)),0) AS loan_cptl_bal  FROM std.sp_eas001_t_gl_voucher_a t1   LEFT JOIN std.sp_eas001_t_gl_voucherentry_a t2   ON t1.fid = t2.fbillid    WHERE t2.faccountid IN  (SELECT fid FROM std.sp_eas001_t_bd_accountview_a  WHERE fnumber LIKE "1170%" AND fnumber NOT LIKE "117010%" ))t2 ON 1=1' AS rule_content       --规则内容
   ,'<>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN diff_cptl_bal <> 0 THEN '融资保理业务的在贷本金余额之和与财务总账不相等' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN diff_cptl_bal <> 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'loan_cptl_bal' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part2_temp_0004 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_loan_info_wd个人经营贷款在贷本金余额总分校验' AS rule_name          -- 规则名称
   ,'个人经营贷款业务的在贷本金余额之和是否与财务总账相等' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'std' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.st_loan_loan_info_wd；std.sp_eas001_t_gl_voucher；std.sp_eas001_t_gl_voucherentry_a；std.sp_eas001_t_bd_accountview_a' AS rule_table         -- 规则表名
   ,'财务总分校验' AS check_type         --校验类型
   ,'双sql校验' AS rule_type          --规则类型
   ,'SELECT COALESCE(t1.loan_cptl_bal,0) - COALESCE(t2.loan_cptl_bal,0) AS diff_cptl_bal FROM (SELECT SUM(loan_cptl_bal) AS loan_cptl_bal FROM cdm.st_loan_loan_info_wd WHERE data_date = "${hivevar:load_dat}" AND  product_type ="对私-个人经营性贷款" AND write_off_flag = "否" AND bill_status != "冲销")t1 LEFT JOIN (SELECT NVL(ABS(SUM(CASE t2.fentrydc WHEN 0 THEN foriginalamount ELSE 0 END)-SUM(CASE t2.fentrydc WHEN 1 THEN foriginalamount ELSE 0 END)),0) AS loan_cptl_bal   FROM std.sp_eas001_t_gl_voucher_a t1  LEFT JOIN std.sp_eas001_t_gl_voucherentry_a t2   ON t1.fid = t2.fbillid  WHERE t2.faccountid IN  (SELECT fid FROM std.sp_eas001_t_bd_accountview_a  WHERE (fnumber LIKE "115005%"   OR fnumber = "12150510"  OR fnumber ="12150515" OR fnumber ="12200520"  OR fnumber ="12200525")))t2 ON 1=1' AS rule_content       --规则内容
   ,'<>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN diff_cptl_bal <> 0 THEN '个人经营贷款业务的在贷本金余额之和与财务总账不相等' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN diff_cptl_bal <> 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'loan_cptl_bal' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part2_temp_0005 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_loan_info_wd个人消费贷款在贷本金余额总分校验' AS rule_name          -- 规则名称
   ,'个人消费贷款业务的在贷本金余额之和是否与财务总账相等' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'std' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.st_loan_loan_info_wd；std.sp_eas001_t_gl_voucher；std.sp_eas001_t_gl_voucherentry_a；std.sp_eas002_t_bd_accountview_a' AS rule_table         -- 规则表名
   ,'财务总分校验' AS check_type         --校验类型
   ,'双sql校验' AS rule_type          --规则类型
   ,'SELECT COALESCE(t1.loan_cptl_bal,0) - COALESCE(t2.loan_cptl_bal,0) AS diff_cptl_bal FROM (SELECT SUM(loan_cptl_bal) AS loan_cptl_bal  FROM cdm.st_loan_loan_info_wd WHERE data_date = "${hivevar:load_dat}" AND product_type ="对私-个人消费性贷款" AND write_off_flag = "否" AND bill_status != "冲销")t1 LEFT JOIN(SELECT NVL(ABS(SUM(CASE t2.fentrydc WHEN 0 THEN foriginalamount ELSE 0 END)-SUM(CASE t2.fentrydc WHEN 1 THEN foriginalamount ELSE 0 END)),0) AS loan_cptl_bal FROM std.sp_eas001_t_gl_voucher_a t1                    LEFT JOIN std.sp_eas001_t_gl_voucherentry_a t2   ON t1.fid = t2.fbillid   WHERE t2.faccountid IN   (SELECT fid FROM std.sp_eas001_t_bd_accountview_a   WHERE (fnumber LIKE "115010%"   OR fnumber = "12150505" OR fnumber ="12150520"  OR fnumber ="12150521"  OR fnumber ="12200515" OR  fnumber ="12200527")))t2 ON 1=1' AS rule_content       --规则内容
   ,'<>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN diff_cptl_bal <> 0 THEN '个人消费贷款业务的在贷本金余额之和与财务总账不相等' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN diff_cptl_bal <> 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'loan_cptl_bal' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part2_temp_0006 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_loan_info_wd放款金额校验' AS rule_name          -- 规则名称
   ,'借据宽表放款金额之和 是否等于 【还款计划表】应还本金金额之和（剔除冲销）' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'cdm' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.st_loan_loan_info_wd；cdm.st_loan_repay_detail_wd' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'双sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM (SELECT product_mark,bill_no,debit_amt FROM cdm.st_loan_loan_info_wd WHERE data_date = "${hivevar:load_dat}" AND bill_status !="冲销")t1 LEFT JOIN  (SELECT product_mark,bill_no,SUM(repay_should_cptl_amt) repay_should_cptl_amt FROM cdm.st_loan_repay_detail_wd WHERE data_date="${hivevar:load_dat}" AND repay_cur_status<>"冲销" GROUP BY product_mark,bill_no) t2 ON t1.product_mark=t2.product_mark AND t1.bill_no=t2.bill_no WHERE t1.debit_amt<>t2.repay_should_cptl_amt' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '借据宽表放款金额之和 不等于 【还款计划表】应还本金金额之和' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'debit_amt' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part2_temp_0007 t1
UNION ALL
SELECT 
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_loan_info_wd借据状态与与逾期天数勾稽校验(正常)' AS rule_name          -- 规则名称
   ,'借据宽表借据状态为正常，逾期天数是否大于0(非ft)/逾期天数是否>1(ft)' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.st_loan_loan_info_wd' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.st_loan_loan_info_wd WHERE data_date = "${hivevar:load_dat}" AND bill_status="正常" AND (product_mark<>"ft" AND ovrd_cur_days>0 OR product_mark="ft" AND ovrd_cur_days>1)' AS rule_content       --规则内容"
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '借据宽表借据状态为正常，非ft逾期天数大于0,ft逾期天数大于1' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'bill_status,ovrd_cur_days' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part2_temp_0002 t1
;


INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part2')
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
   ,'公共模型_st_loan_loan_info_wd放款与起息日期校验' AS rule_name          -- 规则名称
   ,'借据宽表贷款发放日期bill_grant_day 是否等于 贷款起息日期cntr_strt_ints_day' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.st_loan_loan_info_wd' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.st_loan_loan_info_wd WHERE data_date = "${hivevar:load_dat}" AND bill_status !="冲销" AND bill_grant_day<>cntr_strt_ints_day' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '借据宽表贷款发放日期 不等于 贷款起息日期' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'bill_grant_day；cntr_strt_ints_day' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part2_temp_0008 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_loan_info_wd产品编号完整性校验' AS rule_name          -- 规则名称
   ,'借据宽表产品编号是否为空' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.st_loan_loan_info_wd' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.st_loan_loan_info_wd WHERE data_date = "${hivevar:load_dat}" AND bill_status !="冲销" AND TRIM(NVL(product_id,""))=""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '借据宽表产品编号为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'product_id' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part2_temp_0009 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_loan_info_wd产品名称完整性校验' AS rule_name          -- 规则名称
   ,'借据宽表产品名称是否为空' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.st_loan_loan_info_wd' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.st_loan_loan_info_wd WHERE data_date = "${hivevar:load_dat}" AND bill_status !="冲销" AND TRIM(NVL(product_kind,""))=""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '借据宽表产品名称为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'product_kind' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part2_temp_0010 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_loan_info_wd产品类型准确性校验' AS rule_name          -- 规则名称
   ,'借据宽表产品类型product_type是否符合对应的枚举集合' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.st_loan_loan_info_wd' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.st_loan_loan_info_wd WHERE data_date = "${hivevar:load_dat}" AND bill_status !="冲销" AND product_id NOT IN("1020010","1020020","1130020") AND product_type NOT IN("对私-个人经营性贷款","对公-经营性贷款","委托贷款","垫款","对私-个人消费性贷款","贸易融资","对公-固定资产贷款")' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '借据宽表产品类型product_type不符合对应的枚举集合' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'product_type' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part2_temp_0011 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_loan_info_wd担保方式准确性校验' AS rule_name          -- 规则名称
   ,'借据宽表产品类型grnt_mode是否符合对应的枚举集合' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.st_loan_loan_info_wd' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.st_loan_loan_info_wd WHERE data_date = "${hivevar:load_dat}" AND bill_status !="冲销" AND product_mark<>"zyxj" AND grnt_mode NOT IN("质押","抵押","保证","信用","组合","其它")' AS rule_content       --规则内容"
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '借据宽表产品类型grnt_mode不符合对应的枚举集合' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'grnt_mode' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part2_temp_0012 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_loan_info_wd在贷本金余额与应还实还交叉校验' AS rule_name          -- 规则名称
   ,'借据宽表在贷本金余额是否等于【还款计划】应还本金 - 【还款流水】实还本金' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'std' AS rule_db2           -- 规则库名2
   ,'std' AS rule_db3           -- 规则库名3
   ,'cdm.st_loan_loan_info_wd；cdm.st_loan_repay_detail_wd；std.st_loan_repay_detail' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'双sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(1) AS cnt FROM (SELECT  product_mark,bill_no,loan_cptl_bal FROM  cdm.st_loan_loan_info_wd t1 WHERE data_date = "${hivevar:load_dat}" AND bill_status <>"冲销" AND bill_no <> "2020010714053101020300000021")t1 JOIN (SELECT product_mark,bill_no,SUM(repay_should_cptl_amt) repay_should_cptl_amt FROM cdm.st_loan_repay_detail_wd t1 WHERE data_date = "${hivevar:load_dat}" GROUP BY product_mark,bill_no)t2 ON t1.bill_no=t2.bill_no AND t1.product_mark=t2.product_mark JOIN (SELECT product_mark,business_no,SUM(repay_cptl_amt) repay_cptl_amt FROM std.st_loan_repay_detail WHERE data_date = "${hivevar:load_dat}" GROUP BY product_mark,business_no) t3 ON t1.bill_no=t3.business_no AND t1.product_mark=t3.product_mark WHERE t1.loan_cptl_bal<>t2.repay_should_cptl_amt - t3.repay_cptl_amt' AS rule_content       --规则内容"
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '借据宽表在贷本金余额是否不等于【还款计划】应还本金 - 【还款流水】实还本金' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'loan_cptl_bal；repay_should_cptl_amt；repay_cptl_amt' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part2_temp_0013 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_loan_info_wd在贷本金余额异常值校验' AS rule_name          -- 规则名称
   ,'借据宽表在贷本金余额是否大于等于0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.st_loan_loan_info_wd' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM  cdm.st_loan_loan_info_wd t1 WHERE data_date = "${hivevar:load_dat}" AND bill_status !="冲销" AND loan_cptl_bal<0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '借据宽表在贷本金余额小于0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'loan_cptl_bal' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part2_temp_0014 t1
;


INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part2')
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
   ,'公共模型_st_loan_loan_info_wd借据状态枚举值准确性校验' AS rule_name          -- 规则名称
   ,'借据宽表借据状态是否符合对应的枚举集合' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.st_loan_loan_info_wd' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM  cdm.st_loan_loan_info_wd t1 WHERE data_date = "${hivevar:load_dat}" AND bill_status NOT IN("正常","逾期","结清","非应计","冲销")' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '借据宽表借据状态不符合对应的枚举集合' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'bill_status' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part2_temp_0015 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_loan_info_wd五级分类完整性校验' AS rule_name          -- 规则名称
   ,'借据宽表五级分类是否为空' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.st_loan_loan_info_wd' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.st_loan_loan_info_wd WHERE data_date = "${hivevar:load_dat}" AND bill_status !="冲销" AND product_mark NOT IN ("mt","sll","zl","xjwy","zs","xjsll","za") AND TRIM(NVL(bill_five_class,""))=""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '借据宽表五级分类为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'bill_five_class' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part2_temp_0016 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_loan_info_wd还款总额交叉校验' AS rule_name          -- 规则名称
   ,'贷款信息宽表中的[已还总额]≠还款计划宽表中的[已还总额]' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'cdm' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.st_loan_loan_info_wd；cdm.st_loan_repay_detail_wd' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'双sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM (SELECT product_mark,bill_no,repay_amt FROM cdm.st_loan_loan_info_wd WHERE data_date = "${hivevar:load_dat}" AND bill_status !="冲销") t1 JOIN (SELECT product_mark,bill_no,SUM(repay_all_amt) repay_all_amt FROM cdm.st_loan_repay_detail_wd WHERE data_date = "${hivevar:load_dat}" GROUP BY product_mark,bill_no) t2  ON t1.bill_no=t2.bill_no AND t1.product_mark=t2.product_mark WHERE repay_amt<>repay_all_amt' AS rule_content       --规则内容"
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '贷款信息宽表中的[已还总额]≠还款计划宽表中的[已还总额]' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'repay_amt；repay_all_amt' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part2_temp_0017 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_loan_info_wd借据状态与在贷余额勾稽校验（结清）' AS rule_name          -- 规则名称
   ,'借据宽表借据状态为结清，在贷本金余额或在贷利息余额是否>0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1                -- 规则库名1（主体）
   ,'' AS rule_db2                   -- 规则库名2
   ,'' AS rule_db3                   -- 规则库名3
   ,'cdm.st_loan_loan_info_wd' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt AS cnt FROM cdm.st_loan_loan_info_wd WHERE data_date = "${hivevar:load_dat}" AND bill_status="结清" AND (loan_cptl_bal>0 OR loan_intr_bal>0) AND repay_lately_time<="${hivevar:load_dat}"' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '借据宽表借据状态为结清，在贷本金余额或在贷利息余额>0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'loan_cptl_bal；loan_intr_bal' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part2_temp_0018 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_loan_info_wd借据状态与逾期天数勾稽校验' AS rule_name          -- 规则名称
   ,'借据宽表借据状态为逾期，当前逾期天数是否>0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.st_loan_loan_info_wd' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.st_loan_loan_info_wd WHERE data_date = "${hivevar:load_dat}" AND product_mark<>"jdbt" AND bill_status="逾期" AND ovrd_cur_days<=0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '借据宽表借据状态为逾期，当前逾期天数小于或者等于0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ovrd_cur_days' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part2_temp_0019 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_loan_info_wd借据状态与在贷余额勾稽校验（正常）' AS rule_name          -- 规则名称
   ,'借据宽表借据状态为正常，在贷本金余额或在贷利息余额是否=0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.st_loan_loan_info_wd' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.st_loan_loan_info_wd WHERE data_date = "${hivevar:load_dat}" AND bill_status="正常" AND loan_cptl_bal=0 AND loan_intr_bal=0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '借据宽表借据状态为正常，在贷本金余额或在贷利息余额等于0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'loan_cptl_bal；loan_intr_bal' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part2_temp_0020 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_loan_info_wd逾期天数准确性校验' AS rule_name          -- 规则名称
   ,'借据宽表当前逾期天数>0,逾期本金/利息/罚息/复利金额(至少一个)是否>0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.st_loan_loan_info_wd' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.st_loan_loan_info_wd WHERE data_date = "${hivevar:load_dat}" AND product_mark NOT IN("hb","hbxlh","hbxzd") AND bill_status <> "冲销" AND ovrd_cur_days>0 AND GREATEST(ovrd_cur_amt,ovrd_cur_intr_amt,ovrd_cur_dflt_intr_amt,ovrd_cur_cmpn_intr_amt)<=0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '借据宽表当前逾期天数>0,逾期本金/利息/罚息/复利金额都不大于0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ovrd_cur_amt；ovrd_cur_intr_amt；ovrd_cur_dflt_intr_amt；ovrd_cur_cmpn_intr_amt' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part2_temp_0021 t1
;

INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part2')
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
   ,'公共模型_st_loan_loan_info_wd当前逾期本金金额与本金逾期天数勾稽校验' AS rule_name          -- 规则名称
   ,'借据宽表当前逾期本金金额>0,本金逾期天数是否>0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.st_loan_loan_info_wd' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.st_loan_loan_info_wd WHERE data_date = "${hivevar:load_dat}" AND bill_status <> "冲销" AND ovrd_cur_amt>0 AND ovrd_ctpl_days<=0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '借据宽表当前逾期本金金额>0,本金逾期天数不大于0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ovrd_ctpl_days；ovrd_cur_amt' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part2_temp_0022 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_loan_info_wd当前逾期利息金额与利息逾期天数勾稽校验' AS rule_name          -- 规则名称
   ,'借据宽表当前逾期利息金额>0,利息逾期天数是否>0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1                -- 规则库名1（主体）
   ,'' AS rule_db2                   -- 规则库名2
   ,'' AS rule_db3                   -- 规则库名3
   ,'cdm.st_loan_loan_info_wd' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.st_loan_loan_info_wd WHERE data_date = "${hivevar:load_dat}" AND bill_status <> "冲销" AND ovrd_cur_intr_amt>0 AND ovrd_intr_days<=0' AS rule_content       --规则内容"
   ,'>' AS contrast_type         --对比关系
   ,'0' AS contrast_value        --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level           --规则等级
   ,'强2' AS strong_weak         --强弱规则
   , CASE WHEN cnt > 0 THEN '借据宽表当前逾期利息金额>0,利息逾期天数不大于0' ELSE '' END AS alarm_content          --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ovrd_intr_days；ovrd_cur_intr_amt' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part2_temp_0023 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_loan_info_wd下次还款时间准确性校验' AS rule_name          -- 规则名称
   ,'借据宽表下次还款时间是否为空' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.st_loan_loan_info_wd' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*)  AS cnt FROM cdm.st_loan_loan_info_wd WHERE data_date = "${hivevar:load_dat}" AND bill_status NOT IN ("结清","冲销") AND TRIM(NVL(repay_next_time,""))=""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '借据宽表下次还款时间为空' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'repay_next_time' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part2_temp_0024 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_loan_info_wd客户姓名完整性校验' AS rule_name          -- 规则名称
   ,'客户姓名cust_name是否为空' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.st_loan_loan_info_wd' AS rule_table         -- 规则表名
   ,'客户信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.st_loan_loan_info_wd WHERE data_date = "${hivevar:load_dat}" AND bill_status <> "冲销" AND TRIM(NVL(cust_name,""))=""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '借据宽表客户姓名为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'cust_name' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part2_temp_0025 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_loan_info_wd客户证件号码完整性校验' AS rule_name          -- 规则名称
   ,'客户证件号码cust_crtf_no是否为空' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.st_loan_loan_info_wd' AS rule_table         -- 规则表名
   ,'客户信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.st_loan_loan_info_wd WHERE data_date = "${hivevar:load_dat}" AND bill_status <> "冲销" AND TRIM(NVL(cust_crtf_no,""))=""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '借据宽表客户证件号码为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'cust_crtf_no' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part2_temp_0026 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_loan_info_wd客户联系电话完整性校验' AS rule_name          -- 规则名称
   ,'客户联系电话cust_telephone是否为空' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.st_loan_loan_info_wd' AS rule_table         -- 规则表名
   ,'客户信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.st_loan_loan_info_wd WHERE data_date = "${hivevar:load_dat}" AND bill_status <> "冲销" AND NOT(product_mark="credit" AND product_kind IN("普通流动资金贷款","商业承兑汇票贴现","银行承兑汇票贴现") OR product_mark="ft" AND product_id="1010010") AND bill_no<>"HHBP170919000010910" AND TRIM(NVL(cust_telephone,""))=""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '借据宽表客户联系电话为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'cust_telephone' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part2_temp_0027 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time                           -- 数据加载时间
   ,'公共模型_st_loan_loan_info_wd证件号码长度校验' AS rule_name           -- 规则名称
   ,'证件号码长度length(cust_crtf_no)是否等于15或18' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.st_loan_loan_info_wd' AS rule_table         -- 规则表名
   ,'客户信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.st_loan_loan_info_wd WHERE data_date = "${hivevar:load_dat}" AND cust_crtf_type="身份证" AND LENGTH(TRIM(cust_crtf_no))<>15 AND LENGTH(TRIM(cust_crtf_no))<>18' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '证件号码长度length(cust_crtf_no)不等于15或18' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'cust_crtf_no' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part2_temp_0028 t1
;
-- 输出加工完成事件
INSERT OVERWRITE DIRECTORY '/user/etl/ctl/smart/adm_opt/quality/OK/${hivevar:load_dat}/quality_monitor_report_dd_part2' SELECT '';



