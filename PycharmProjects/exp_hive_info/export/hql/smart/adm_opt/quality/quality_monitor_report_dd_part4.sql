-- 目 标 表:
--           [adm_opt.quality_monitor_report_dd][质量监控报表]
-- 源 表 名:
--           [std.st_loan_repay_plan_detail][还款计划]
--           [std.sp_pluton_athena_loan_write_off_record_a][贷款核销记录表]
--           [std.st_loan_debit][标准借据]
--           [edw.dwd_agt_loan_debit_detail_uncomp_dd][客户真实借据(不计代偿)]
--           [edw.dws_loan_debit_index_uncomp_dd][客户真实借据统计指标(不计代偿)]
-- 源表码值：
-- 加载策略: [01] (注,00:其他 01:覆盖,02:更新,03:追加,04:拉链)
-- 保留策略：30天 (1天,5天,10天,1月,3月,6月,12月,18月,24月)
-- 运行周期: [1] (注, 1:天,2:星期,3:旬,4:月,5:季,6:半年,7:年，00:其他)
-- 脚本功能: 源表数据抽数加工至目标表
-- 创建时间: 2023-11-07
-- 保障时间: [07:30][08:30][][]
-- 行内负责人: 李丹妮
-- 文 件 名: quality_monitor_report_dd_part4.sql
-- 作    者: linjilu
-- 需 求 方: 模型
-- 修改记录:
-- 20240620 sunliubo 新增表dwd_agt_loan_debit_detail_uncomp_dd、dws_loan_debit_index_uncomp_dd等两张表相关质量监控
-- 20240923 chenxiwang 公共模型_dwd_agt_loan_debit_detail_uncomp_dd_客户真实借据(不计代偿)表客户法人名称非空校验、公共模型_dwd_agt_loan_debit_detail_uncomp_dd_客户真实借据(不计代偿)表客户法人证件号非空校验 规则剔除 2016112800000003 借据
-- ----------------------------------------------------------------------------







-- 清空
ALTER TABLE adm_opt.quality_monitor_report_dd DROP IF EXISTS PARTITION(data_date = '${hivevar:load_dat}',partition_flag='part4');
ALTER TABLE adm_opt.quality_monitor_report_dd ADD IF NOT EXISTS PARTITION(data_date = '${hivevar:load_dat}',partition_flag='part4');


-- 公共模型_st_loan_debit表唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0001;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0001 AS
SELECT COUNT(*) AS cnt FROM (SELECT business_no,COUNT(*) FROM std.st_loan_debit WHERE data_date = '${hivevar:load_dat}' GROUP BY business_no HAVING COUNT(*)>1) t1
;

-- 公共模型_st_loan_debit表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0002;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0002 AS
SELECT COUNT(*) AS cnt  FROM std.st_loan_debit WHERE data_date = '${hivevar:load_dat}'
;

-- 公共模型_st_loan_debit表放款金额与应还本金交叉校验
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0003;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0003 AS
SELECT COUNT(*) AS cnt  FROM 
(SELECT product_mark,business_no,SUM(lending_amt) lending_amt FROM std.st_loan_debit WHERE data_date = '${hivevar:load_dat}' AND loan_state<>'冲销' group by product_mark,business_no)t1 
JOIN
(SELECT product_mark,business_no,SUM(repay_should_cptl_amt) repay_should_cptl_amt FROM std.st_loan_repay_plan_detail WHERE data_date = '${hivevar:load_dat}' GROUP BY product_mark,business_no)t2 
ON t1.product_mark=t2.product_mark AND t1.business_no=t2.business_no
WHERE lending_amt<>repay_should_cptl_amt
;

-- 公共模型_st_loan_debit表客户号非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0004;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0004 AS
SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = '${hivevar:load_dat}' AND TRIM(NVL(cust_no,''))=''
;

-- 公共模型_st_loan_debit表客户类型枚举值准确性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0005;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0005 AS
SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = '${hivevar:load_dat}' AND cust_type NOT IN('企业','个人');
;

-- 公共模型_st_loan_debit表贷款本金余额准确性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0006;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0006 AS
SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = '${hivevar:load_dat}' AND loan_state <>'冲销' AND business_no <> '2020010714053101020300000021' AND cptl_balance <> lending_amt - repay_cptl_amt
;

-- 公共模型_st_loan_debit表贷款本金余额异常值校验
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0007;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0007 AS
SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = '${hivevar:load_dat}' AND loan_state <>'冲销' AND cptl_balance<0
;

-- 公共模型_st_loan_debit表贷款利息余额异常值校验
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0008;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0008 AS
SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = '${hivevar:load_dat}' AND loan_state <>'冲销' AND intr_balance<0
;

-- 公共模型_st_loan_debit表贷款罚息余额异常值校验     --xjsll修数,包含借据表和还款计划表   
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0009;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0009 AS
SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = '${hivevar:load_dat}' AND loan_state <>'冲销'  AND dflt_intr_balance<0
;

-- 公共模型_st_loan_debit表贷款复利余额异常值校验   
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0010;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0010 AS
SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = '${hivevar:load_dat}' AND loan_state <>'冲销' AND cmpd_intr_balance_amt<0
;
-- 公共模型_st_loan_debit表借据状态枚举值准确性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0011;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0011 AS
SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = '${hivevar:load_dat}' AND loan_state NOT IN('正常','逾期','结清','非应计','冲销')
;

-- 公共模型_st_loan_debit表借据状态正常逾期天数勾稽校验  -- loan_state 含了宽限期,待前风上线
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0012;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0012 AS
SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = '${hivevar:load_dat}' AND loan_state='正常' AND (product_mark<>'ft' AND cur_ovd_days>0 OR product_mark='ft' AND cur_ovd_days>1)
;

-- 公共模型_st_loan_debit表借据状态结清逾期天数勾稽校验
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0013;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0013 AS
SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = '${hivevar:load_dat}' AND loan_state='结清' AND (product_mark<>'ft' AND cur_ovd_days>0 OR product_mark='ft' AND cur_ovd_days>1)
;

-- 公共模型_st_loan_debit表本金逾期天数与金额勾稽校验
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0014;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0014 AS
SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = '${hivevar:load_dat}' AND loan_state <>'冲销' AND cptl_ovd_days=0 AND cptl_ovd_amt>0
;

-- 公共模型_st_loan_debit表利息逾期天数与金额勾稽校验    -- ft存在账务表切到下一天,还款计划已变的情况,正常报出来
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0015;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0015 AS
SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = '${hivevar:load_dat}' AND loan_state <>'冲销' AND intr_ovd_days=0 AND intr_ovd_amt>0
;

-- 公共模型_st_loan_debit表罚息逾期天数与金额勾稽校验
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0016;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0016 AS
SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = '${hivevar:load_dat}' AND loan_state <>'冲销' AND cptl_ovd_days>0 AND cptl_ovd_amt<=0
;

-- 公共模型_st_loan_debit表复利逾期天数与金额勾稽校验
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0017;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0017 AS
SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = '${hivevar:load_dat}' AND loan_state <>'冲销' AND intr_ovd_days>0 AND intr_ovd_amt<=0
;

-- 公共模型_st_loan_debit表逾期天数与逾期日期勾稽校验
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0018;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0018 AS
SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = '${hivevar:load_dat}' AND loan_state <>'冲销' AND  cur_ovd_days <> datediff(business_date,overdue_date)+1
;

-- 公共模型_st_loan_debit表逾期日期与借据状态勾稽校验   -- loan_state 含了宽限期,待前风上线
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0019;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0019 AS
SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = '${hivevar:load_dat}' AND overdue_date IS NOT NULL AND loan_state NOT IN('逾期','非应计','冲销') AND (product_mark<>'ft' OR product_mark='ft' AND cur_ovd_days>1)
;
-- 公共模型_st_loan_debit表五级分类枚举值准确性校验   
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0020;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0020 AS
SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = '${hivevar:load_dat}' AND product_mark NOT IN ('mt','sll','zl','xjwy','zs','xjsll','za') AND five_classify NOT IN('正常','关注','次级','可疑','损失')
;
-- 公共模型_st_loan_debit表十级分类非空校验  
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0021;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0021 AS
SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = '${hivevar:load_dat}' AND product_mark NOT IN ('mt','sll','zl','xjwy','zs','xjsll','za') AND TRIM(NVL(ten_classify,''))=''
;

-- 公共模型_st_loan_debit表主担保方式枚举值准确性校验    
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0022;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0022 AS
SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = '${hivevar:load_dat}' AND product_mark NOT IN ('zyxj') AND main_guar_method NOT IN('质押','抵押','保证','信用','组合','其它')
;
-- 公共模型_st_loan_debit表核销标识枚举值准确性校验   
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0023;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0023 AS
SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = '${hivevar:load_dat}' AND write_off_flag NOT IN('Y','N')
;
-- 公共模型_st_loan_debit表核销借据数量交叉校验  --排除蚂蚁系列产品后OK  11405612 :wsd  11406170 :jbyq  11406171 :jbsq 11409050 :jiebei  11406013 :hb  11406180 :hbxzd  11406181 :hbxlh  11406182 :	jbxlh
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0024;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0024 AS
SELECT t1.write_off_cnt-t2.write_off_cnt AS diff_write_off_cnt
FROM
(SELECT COUNT(*) AS write_off_cnt FROM std.st_loan_debit WHERE data_date = '${hivevar:load_dat}' AND write_off_flag='Y' AND product_id NOT IN('11405612','11406170','11406171','11409050','11406013','11406180','11406181','11406182'))t1 LEFT JOIN
(SELECT COUNT(*) AS write_off_cnt FROM std.sp_pluton_athena_loan_write_off_record_a WHERE writeoff_flag='Y' AND busi_code NOT IN('11405612','11406170','11406171','11409050','11406013','11406180','11406181','11406182')) t2 ON 1=1
;

-- 公共模型_st_loan_debit表核销标识和核销日期勾稽校验  
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0025;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0025 AS
SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = '${hivevar:load_dat}' AND write_off_flag='Y' AND TRIM(NVL(write_off_date,''))='' 
;

--28.公共模型_st_loan_debit表结清日期准确性校验    --信贷的状态是算的，存在有罚息余额未生成通知单的情况
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0026;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0026 AS
SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = '${hivevar:load_dat}' AND product_mark<>'credit' AND loan_state='结清'   AND TRIM(NVL(settle_date,''))=''
;
--29.公共模型_st_loan_debit表借据结清业务交叉校验   --下线产品xjsll因罚息余额异常,待修数；ft因状态取自借据表实时表,余额取自账务切片表,每天都会有告警
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0027;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0027 AS
SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = '${hivevar:load_dat}'  AND loan_state='结清'  AND cptl_balance+intr_balance+dflt_intr_balance+cmpd_intr_balance_amt <> 0
;
--30.公共模型_st_loan_debit表客户证件号码完整性校验   -- 0 OK
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0028;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0028 AS
SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = '${hivevar:load_dat}' AND loan_state <>'冲销' AND TRIM(NVL(cert_id,''))=''
;

-- 20240620新增质量
-- 公共模型_dwd_agt_loan_debit_detail_uncomp_dd_客户真实借据(不计代偿)表非空检验
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0029;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0029 AS
SELECT COUNT(1) AS cnt FROM edw.dwd_agt_loan_debit_detail_uncomp_dd WHERE data_date = '${hivevar:load_dat}'
;

-- 公共模型_dwd_agt_loan_debit_detail_uncomp_dd_客户真实借据(不计代偿)表唯一性检验
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0030;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0030 AS
SELECT COUNT(1) AS cnt FROM(SELECT business_no,COUNT(business_no) AS cnt FROM edw.dwd_agt_loan_debit_detail_uncomp_dd WHERE data_date = '${hivevar:load_dat}' GROUP BY business_no HAVING COUNT(business_no) > 1) t1 
;

-- 公共模型_dwd_agt_loan_debit_detail_uncomp_dd_客户真实借据(不计代偿)表客户号非空检验
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0031;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0031 AS
SELECT COUNT(1) AS cnt FROM edw.dwd_agt_loan_debit_detail_uncomp_dd WHERE data_date = '${hivevar:load_dat}' AND TRIM(NVL(cust_no,'')) = ''
;

-- 公共模型_dwd_agt_loan_debit_detail_uncomp_dd_客户真实借据(不计代偿)表客户名称非空检验
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0032;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0032 AS
SELECT COUNT(1) AS cnt FROM edw.dwd_agt_loan_debit_detail_uncomp_dd WHERE data_date = '${hivevar:load_dat}' AND TRIM(NVL(cust_name,'')) = ''
;

-- 公共模型_dwd_agt_loan_debit_detail_uncomp_dd_客户真实借据(不计代偿)表客户证件号非空检验
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0033;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0033 AS
SELECT COUNT(1) AS cnt FROM edw.dwd_agt_loan_debit_detail_uncomp_dd WHERE data_date = '${hivevar:load_dat}' AND TRIM(NVL(cust_cert_no,'')) = ''
;

-- 公共模型_dwd_agt_loan_debit_detail_uncomp_dd_客户真实借据(不计代偿)表客户联系电话非空检验
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0034;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0034 AS
SELECT COUNT(1) AS cnt FROM edw.dwd_agt_loan_debit_detail_uncomp_dd WHERE data_date = '${hivevar:load_dat}' AND TRIM(NVL(cust_telephone,'')) = '' AND biz_product_no NOT IN ('1020010','1010010','1020020')
;

-- 公共模型_dwd_agt_loan_debit_detail_uncomp_dd_客户真实借据(不计代偿)表资产类型有效值检验
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0035;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0035 AS
SELECT COUNT(1) AS cnt FROM edw.dwd_agt_loan_debit_detail_uncomp_dd WHERE data_date = '${hivevar:load_dat}' AND TRIM(NVL(asset_type,'')) NOT IN ('无还本续贷','借新还旧','正常')
;

-- 公共模型_dwd_agt_loan_debit_detail_uncomp_dd_客户真实借据(不计代偿)表状态与余额勾稽校验(正常)
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0036;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0036 AS
SELECT COUNT(1) AS cnt FROM edw.dwd_agt_loan_debit_detail_uncomp_dd WHERE data_date = '${hivevar:load_dat}' AND bill_status ='正常' AND all_cptl_bal = 0 AND all_intr_bal=0 AND all_ovrd_odp_bal = 0 AND all_ovrd_odi_bal = 0
;

-- 公共模型_dwd_agt_loan_debit_detail_uncomp_dd_客户真实借据(不计代偿)表本金余额与正常逾期余额勾稽校验
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0037;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0037 AS
SELECT COUNT(1) AS cnt FROM edw.dwd_agt_loan_debit_detail_uncomp_dd WHERE data_date = '${hivevar:load_dat}' AND all_cptl_bal <> all_normal_cptl_bal + all_ovrd_cptl_bal
;

-- 公共模型_dwd_agt_loan_debit_detail_uncomp_dd_客户真实借据(不计代偿)表本金余额与结清日勾稽校验
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0038;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0038 AS
SELECT  COUNT(business_no) AS cnt FROM edw.dwd_agt_loan_debit_detail_uncomp_dd WHERE data_date = '${hivevar:load_dat}' AND NVL(all_cptl_bal ,0) >0 AND TRIM(NVL(settle_date,'')) <> ''
;

-- 公共模型_dwd_agt_loan_debit_detail_uncomp_dd_客户真实借据(不计代偿)表本金余额与状态勾稽校验
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0039;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0039 AS
SELECT  COUNT(business_no) AS cnt FROM edw.dwd_agt_loan_debit_detail_uncomp_dd WHERE data_date = '${hivevar:load_dat}' AND NVL(all_cptl_bal ,0) >0 AND  bill_status = '结清'
;

-- 公共模型_dwd_agt_loan_debit_detail_uncomp_dd_客户真实借据(不计代偿)表客户法人证件号非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0040;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0040 AS
SELECT  COUNT(business_no) AS cnt FROM edw.dwd_agt_loan_debit_detail_uncomp_dd WHERE data_date = '${hivevar:load_dat}' AND TRIM(NVL(legal_cert_no ,'')) = '' AND biz_product_no NOT IN ('1020010') AND business_no != '2016112800000003'  --银行承兑汇票贴现
;

-- 公共模型_dwd_agt_loan_debit_detail_uncomp_dd_客户真实借据(不计代偿)表客户法人名称非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0041;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0041 AS
SELECT  COUNT(business_no) AS cnt FROM edw.dwd_agt_loan_debit_detail_uncomp_dd WHERE data_date = '${hivevar:load_dat}' AND TRIM(NVL(legal_cert_name ,'')) = '' AND biz_product_no NOT IN ('1020010') AND business_no != '2016112800000003'  --银行承兑汇票贴现
;

-- 公共模型_dwd_agt_loan_debit_detail_uncomp_dd_客户真实借据(不计代偿)表借据状态码值校验
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0042;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0042 AS
SELECT COUNT(business_no) AS cnt FROM edw.dwd_agt_loan_debit_detail_uncomp_dd WHERE data_date = '${hivevar:load_dat}' AND TRIM(NVL(bill_status ,'')) NOT IN ('结清','逾期','冲销','正常','非应计')
;

-- 公共模型_dws_loan_debit_index_uncomp_dd_客户真实借据统计指标(不计代偿)表非空检验
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0043;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0043 AS
SELECT COUNT(1) AS cnt FROM edw.dws_loan_debit_index_uncomp_dd WHERE data_date = '${hivevar:load_dat}' 
;

-- 公共模型_dws_loan_debit_index_uncomp_dd_客户真实借据统计指标(不计代偿)表唯一性检验
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0044;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0044 AS
SELECT COUNT(1) AS cnt FROM(SELECT business_no,COUNT(business_no) AS cnt FROM edw.dws_loan_debit_index_uncomp_dd WHERE data_date = '${hivevar:load_dat}' GROUP BY business_no HAVING COUNT(business_no) > 1) t1 
;

-- 公共模型_客户真实借据及统计指标(不计代偿)表应还金额勾稽校验
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0045;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0045 AS
SELECT COUNT(1) AS cnt FROM(SELECT t1.business_no,COUNT(t1.business_no) AS cnt FROM edw.dws_loan_debit_index_uncomp_dd t1 LEFT JOIN edw.dwd_agt_loan_debit_detail_uncomp_dd t2 ON t1.business_no = t2.business_no AND t2.data_date = '${hivevar:load_dat}' WHERE t1.data_date = '${hivevar:load_dat}' AND t2.bill_status <> '冲销' AND NVL(t1.not_show_sum_shld_repay_cptl,0) + NVL(t1.show_sum_shld_repay_cptl,0) <> NVL(t2.all_debit_amt ,0) GROUP BY t1.business_no HAVING COUNT(t1.business_no) > 1) t1 
;

-- 公共模型_dws_loan_debit_index_uncomp_dd_客户真实借据统计指标(不计代偿)表首期逾期天数检验
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0046;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0046 AS
SELECT COUNT(t1.business_no) AS cnt FROM(SELECT business_no,COUNT(business_no) AS cnt FROM edw.dws_loan_debit_index_uncomp_dd t1 WHERE t1.data_date = '${hivevar:load_dat}' AND t1.fst_prd_ovrd_days >0 AND t1.fst_prd_shld_repay_date > '${hivevar:load_dat}' GROUP BY business_no HAVING COUNT(business_no) > 1) t1 
;

-- 公共模型_dws_loan_debit_index_uncomp_dd_客户真实借据统计指标(不计代偿)不含罚复历史最大逾期天数(不含当前)与历史逾期本金利息金额勾稽检验
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0047;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0047 AS
SELECT COUNT(business_no) AS cnt FROM edw.dws_loan_debit_index_uncomp_dd t1 WHERE t1.data_date = '${hivevar:load_dat}' AND nvl(t1.max_hist_ovrd_days_nfx,0) >0 AND nvl(t1.hist_ovrd_cptl,0) + nvl(t1.hist_ovrd_intr,0) <=0 
;

-- 公共模型_dws_loan_debit_index_uncomp_dd_客户真实借据统计指标(不计代偿)连续逾期次数与累计逾期次数勾稽检验
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0048;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0048 AS
SELECT COUNT(business_no) AS cnt FROM edw.dws_loan_debit_index_uncomp_dd WHERE data_date = '${hivevar:load_dat}' AND cont_ovrd_cnt > sum_ovrd_cnt 
;

-- 公共模型_dws_loan_debit_index_uncomp_dd_客户真实借据统计指标(不计代偿)中(含与不含罚复)到表现期的总期次的勾稽检验
DROP TABLE adm_opt.quality_monitor_report_dd_part4_temp_0049;
CREATE TABLE adm_opt.quality_monitor_report_dd_part4_temp_0049 AS
SELECT COUNT(business_no) AS cnt FROM edw.dws_loan_debit_index_uncomp_dd WHERE data_date = '${hivevar:load_dat}' AND show_periods < show_periods_nfx
;

INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part4')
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
   ,'公共模型_st_loan_debit表唯一性校验' AS rule_name          -- 规则名称
   ,'标准借据表business_no业务主键是否重复' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_debit' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM (SELECT business_no,COUNT(*) FROM std.st_loan_debit WHERE data_date = "${hivevar:load_dat}" GROUP BY business_no HAVING COUNT(*)>1) t1' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '标准借据表主键重复' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0001 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_debit表非空校验' AS rule_name          -- 规则名称
   ,'标准借据表表数量是否0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_debit' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt  FROM std.st_loan_debit WHERE data_date = "${hivevar:load_dat}"' AS rule_content       --规则内容
   ,'=' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt = 0 THEN '标准借据表数据为空'  ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0002 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_debit表放款金额与应还本金交叉校验' AS rule_name          -- 规则名称
   ,'标准借据表放款金额是否等于标准还款计划应还本金之和' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_debit；std.st_loan_repay_plan_detail' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'双sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt  FROM (SELECT product_mark,business_no,SUM(lending_amt) lending_amt FROM std.st_loan_debit WHERE data_date = "${hivevar:load_dat}" AND loan_state<>"冲销" group by product_mark,business_no)t1  JOIN (SELECT product_mark,business_no,SUM(repay_should_cptl_amt) repay_should_cptl_amt FROM std.st_loan_repay_plan_detail WHERE data_date = "${hivevar:load_dat}" GROUP BY product_mark,business_no)t2 ON t1.product_mark=t2.product_mark AND t1.business_no=t2.business_no WHERE lending_amt<>repay_should_cptl_amt' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '标准借据表放款金额不等于标准还款计划应还本金之和' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'lending_amt,repay_should_cptl_amt' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0003 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_debit表客户号非空校验' AS rule_name          -- 规则名称
   ,'标准借据表客户号是否为空' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_debit' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = "${hivevar:load_dat}" AND TRIM(NVL(cust_no,""))=""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '标准借据表客户号为空' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'cust_no' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0004 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_debit表客户类型枚举值准确性校验' AS rule_name          -- 规则名称
   ,'标准借据表客户类型cust_type是否符合对应的枚举集合' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_debit' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = "${hivevar:load_dat}" AND cust_type NOT IN("企业","个人")' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '标准借据表客户类型cust_type不符合对应的枚举集合' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'cust_type' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0005 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'公共模型_st_loan_debit表贷款本金余额准确性校验' AS rule_name          -- 规则名称
   ,'标准借据表贷款本金余额（cptl_balance）是否等于放款金额（lending_amt）-实还本金金额（repay_cptl_amt）' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_debit' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = "${hivevar:load_dat}" AND loan_state <>"冲销" AND business_no <> "2020010714053101020300000021" AND cptl_balance <> lending_amt - repay_cptl_amt' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '标准借据表贷款本金余额（cptl_balance）不等于放款金额（lending_amt）-实还本金金额（repay_cptl_amt）' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'cptl_balance,lending_amt,repay_cptl_amt' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0006 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_debit表贷款本金余额异常值校验' AS rule_name          -- 规则名称
   ,'标准借据表贷款本金余额是否大于等于0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_debit' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = "${hivevar:load_dat}" AND loan_state <>"冲销" AND cptl_balance<0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '标准借据表贷款本金余额小于0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'cptl_balance' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0007 t1
;

INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part4')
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
   ,'公共模型_st_loan_debit表贷款利息余额异常值校验' AS rule_name          -- 规则名称
   ,'标准借据表贷款利息余额是否大于等于0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_debit' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = "${hivevar:load_dat}" AND loan_state <>"冲销" AND intr_balance<0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '标准借据表贷款利息余额小于0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'intr_balance' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0008 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_debit表贷款罚息余额异常值校验' AS rule_name          -- 规则名称
   ,'标准借据表贷款罚息余额是否大于等于0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'/' AS rule_db2           -- 规则库名2
   ,'/' AS rule_db3           -- 规则库名3
   ,'std.st_loan_debit' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = "${hivevar:load_dat}" AND loan_state <>"冲销" AND dflt_intr_balance<0' AS rule_content       --规则内容 --下线产品xjsll异常,修下线产品脚本逻辑,包括借据表和还款计划表
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '标准借据表贷款罚息余额小于0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'dflt_intr_balance' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0009 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_debit表贷款复利余额异常值校验' AS rule_name          -- 规则名称
   ,'标准借据表贷款复利余额是否大于等于0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_debit' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = "${hivevar:load_dat}" AND loan_state <>"冲销" AND cmpd_intr_balance_amt<0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '标准借据表贷款复利余额小于0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'cmpd_intr_balance_amt' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0010 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_debit表借据状态枚举值准确性校验' AS rule_name          -- 规则名称
   ,'标准借据表借据状态（loan_state）是否符合对应的枚举集合（正常、逾期、结清、非应计、冲销）' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_debit' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = "${hivevar:load_dat}" AND loan_state NOT IN("正常","逾期","结清","非应计","冲销")' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '标准借据表借据状态（loan_state）不符合对应的枚举集合' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'loan_state' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0011 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_debit表借据状态正常逾期天数勾稽校验' AS rule_name          -- 规则名称
   ,'标准借据表借据状态为正常（不考虑宽限期），逾期天数是否等于0(非富条)/大于1(富条)' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_debit' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = "${hivevar:load_dat}" AND loan_state="正常" AND (product_mark<>"ft" AND cur_ovd_days>0 OR product_mark="ft" AND cur_ovd_days>1)' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '标准借据表借据状态为正常（不考虑宽限期），逾期天数>0(非富条)/大于1(富条)' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'loan_state,cur_ovd_days' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0012 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_debit表借据状态结清逾期天数勾稽校验' AS rule_name          -- 规则名称
   ,'标准借据表借据状态为结清，逾期天数是否大于0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_debit' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = "${hivevar:load_dat}" AND loan_state="结清" AND (product_mark<>"ft" AND cur_ovd_days>0 OR product_mark="ft" AND cur_ovd_days>1)' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '标准借据表借据状态为结清，逾期天数>0(非富条)/大于1(富条)' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'loan_state,cur_ovd_days' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0013 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_debit表本金逾期天数与金额勾稽校验' AS rule_name          -- 规则名称
   ,'标准借据表本金逾期天数=0，本金逾期金额是否等于0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_debit' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = "${hivevar:load_dat}" AND cptl_ovd_days=0 AND cptl_ovd_amt>0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '标准借据表[本金逾期天数]=0,[逾期本金]>0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'cptl_ovd_days,cptl_ovd_amt' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0014 t1
;


INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part4')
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
   ,'公共模型_st_loan_debit表利息逾期天数与金额勾稽校验' AS rule_name          -- 规则名称
   ,'标准借据表利息逾期天数=0，利息逾期金额是否等于0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_debit' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = "${hivevar:load_dat}" AND intr_ovd_days=0 AND intr_ovd_amt>0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '标准借据表[利息逾期天数]=0,[逾期利息]>0' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'intr_ovd_days,intr_ovd_amt' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0015 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_debit表本金逾期天数与金额勾稽校验' AS rule_name          -- 规则名称
   ,'标准借据表本金逾期天数>0，本金逾期金额是否大于0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_debit' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = "${hivevar:load_dat}" AND loan_state <>"冲销" AND cptl_ovd_days>0 AND cptl_ovd_amt<=0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '标准借据表[本金逾期天数]>0,[逾期本金]<=0' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'cptl_ovd_days,cptl_ovd_amt' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0016 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_debit表利息逾期天数与金额勾稽校验' AS rule_name          -- 规则名称
   ,'标准借据表利息逾期天数>0，利息逾期金额是否大于0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_debit' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = "${hivevar:load_dat}" AND loan_state <>"冲销" AND intr_ovd_days>0 AND intr_ovd_amt<=0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '标准借据表[利息逾期天数]>0,[逾期利息]<=0' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'intr_ovd_days,intr_ovd_amt' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0017 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_debit表逾期天数与逾期日期勾稽校验' AS rule_name          -- 规则名称
   ,'标准借据表逾期天数是否等于[所属业务时间]-[逾期日期]+1' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_debit' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = "${hivevar:load_dat}" AND loan_state <>"冲销" AND  cur_ovd_days <> datediff(business_date,overdue_date)+1' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '标准借据表[逾期天数]<>[所属业务时间]-[逾期日期]+1' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'cur_ovd_days,business_date,overdue_date' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0018 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_debit表逾期日期与借据状态勾稽校验' AS rule_name          -- 规则名称
   ,'标准借据表[逾期日期]不为空,[贷款借据状态]是否为"逾期"或者"非应计"' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_debit' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = "${hivevar:load_dat}" AND overdue_date IS NOT NULL AND loan_state NOT IN("逾期","非应计","冲销") AND (product_mark<>"ft" OR product_mark="ft" AND cur_ovd_days>1)' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '标准借据表[逾期日期]不为空,[贷款借据状态]不为"逾期"或者"非应计"' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'overdue_date，loan_state' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0019 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_debit表五级分类枚举值准确性校验' AS rule_name          -- 规则名称
   ,'标准借据表五级分类是否符合对应的枚举集合（正常、关注、次级、可疑、损失）' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_debit' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = "${hivevar:load_dat}" AND product_mark NOT IN ("mt","sll","zl","xjwy","zs","xjsll","za") AND five_classify NOT IN("正常","关注","次级","可疑","损失")' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '标准借据表五级分类不符合对应的枚举集合' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'five_classify' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0020 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_debit表十级分类非空校验' AS rule_name          -- 规则名称
   ,'标准借据表十级分类是否为空' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_debit' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = "${hivevar:load_dat}" AND product_mark NOT IN ("mt","sll","zl","xjwy","zs","xjsll","za") AND TRIM(NVL(ten_classify,""))=""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '标准借据表十级分类为空' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ten_classify' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0021 t1
;

INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part4')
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
   ,'公共模型_st_loan_debit表主担保方式枚举值准确性校验' AS rule_name          -- 规则名称
   ,'标准借据表主担保方式是否符合对应的枚举集合(质押、抵押、保证、信用、组合、其它)' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_debit' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = "${hivevar:load_dat}" AND product_mark NOT IN ("zyxj") AND main_guar_method NOT IN("质押","抵押","保证","信用","组合","其它")' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak         --强弱规则
   , CASE WHEN cnt > 0 THEN '标准借据表主担保方式不符合对应的枚举集合' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'main_guar_method' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0022 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_debit表核销标识枚举值准确性校验' AS rule_name          -- 规则名称
   ,'标准借据表核销标识是否符合对应的枚举集合（Y、N）' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_debit' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = "${hivevar:load_dat}" AND write_off_flag NOT IN("Y","N")' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '标准借据表核销标识不符合对应的枚举集合' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'write_off_flag' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0023 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_debit表核销借据数量交叉校验' AS rule_name          -- 规则名称
   ,'标准借据表的核销笔数是否与核销系统（sp_pluton_athena_loan_write_off_record_a）借据笔数一致' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_debit；std.sp_pluton_athena_loan_write_off_record_a' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'双sql校验' AS rule_type          --规则类型
   ,'SELECT t1.write_off_cnt-t2.write_off_cnt AS diff_write_off_cnt FROM (SELECT COUNT(*) AS write_off_cnt FROM std.st_loan_debit WHERE data_date = "${hivevar:load_dat}" AND write_off_flag="Y" AND product_id NOT IN("11405612","11406170","11406171","11409050","11406013","11406180","11406181","11406182"))t1 LEFT JOIN (SELECT COUNT(*) AS write_off_cnt FROM std.sp_pluton_athena_loan_write_off_record_a WHERE writeoff_flag="Y" AND busi_code NOT IN("11405612","11406170","11406171","11409050","11406013","11406180","11406181","11406182")) t2 ON 1=1' AS rule_content       --规则内容
   ,'<>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN diff_write_off_cnt <> 0 THEN '标准借据表的核销笔数与核销系统（sp_pluton_athena_loan_write_off_record_a）借据笔数不一致' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN diff_write_off_cnt <> 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'write_off_flag,writeoff_flag' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0024 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_debit表核销标识和核销日期勾稽校验' AS rule_name          -- 规则名称
   ,'标准借据表核销标识为‘是’，核销日期是否不为空' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_debit' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = "${hivevar:load_dat}" AND write_off_flag="Y" AND TRIM(NVL(write_off_date,""))=""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '标准借据表核销标识为‘是’,核销日期为空' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'write_off_flag,write_off_date' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0025 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_debit表结清日期准确性校验' AS rule_name          -- 规则名称
   ,'标准借据表借据状态为结清，结清日期是否为空' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_debit' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = "${hivevar:load_dat}" AND product_mark<>"credit" AND loan_state="结清"  AND TRIM(NVL(settle_date,""))=""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '标准借据表借据状态为结清，结清日期为空' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'loan_state,settle_date' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0026 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_debit表借据结清业务交叉校验' AS rule_name          -- 规则名称
   ,'标准借据表借据状态为结清，[本金余额]+[利息余额]+[罚息余额]+[复利余额]是否等于0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_debit' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = "${hivevar:load_dat}"  AND loan_state="结清"  AND cptl_balance+intr_balance+dflt_intr_balance+cmpd_intr_balance_amt <> 0' AS rule_content       --规则内容"
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '标准借据表借据状态为结清，[本金余额]+[利息余额]+[罚息余额]+[复利余额]不等于0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'loan_state' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0027 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_loan_debit表客户证件号码完整性校验' AS rule_name          -- 规则名称
   ,'标准借据表客户证件号码cert_id是否为空' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_loan_debit' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_loan_debit WHERE data_date = "${hivevar:load_dat}" AND loan_state <>"冲销" AND TRIM(NVL(cert_id,""))=""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '标准借据表客户证件号码cert_id为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'cert_id' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0028 t1
;

INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part4')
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
   ,'公共模型_dwd_agt_loan_debit_detail_uncomp_dd_客户真实借据(不计代偿)表非空检验' AS rule_name          -- 规则名称
   ,'客户真实借据(不计代偿)表数据是否为空' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'edw' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'edw.dwd_agt_loan_debit_detail_uncomp_dd' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(1) AS cnt FROM edw.dwd_agt_loan_debit_detail_uncomp_dd WHERE data_date = "${hivevar:load_dat}" ' AS rule_content       --规则内容
   ,'=' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak         --强弱规则
   , CASE WHEN cnt = 0 THEN '客户真实借据(不计代偿)表数据为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0029 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_dwd_agt_loan_debit_detail_uncomp_dd_客户真实借据(不计代偿)表唯一性检验' AS rule_name          -- 规则名称
   ,'客户真实借据(不计代偿)表借据号business_no主键是否重复' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'edw' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'edw.dwd_agt_loan_debit_detail_uncomp_dd' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(1) AS cnt FROM(SELECT business_no,COUNT(business_no) AS cnt FROM edw.dwd_agt_loan_debit_detail_uncomp_dd WHERE data_date = "${hivevar:load_dat}" GROUP BY business_no HAVING COUNT(business_no) > 1) t1 ' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak         --强弱规则
   , CASE WHEN cnt > 0 THEN '客户真实借据(不计代偿)表主键重复' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0030 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_dwd_agt_loan_debit_detail_uncomp_dd_客户真实借据(不计代偿)表客户号非空检验' AS rule_name          -- 规则名称
   ,'客户真实借据(不计代偿)表客户号是否有为空' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'edw' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'edw.dwd_agt_loan_debit_detail_uncomp_dd' AS rule_table         -- 规则表名
   ,'客户信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(1) AS cnt FROM edw.dwd_agt_loan_debit_detail_uncomp_dd WHERE data_date = "${hivevar:load_dat}" AND TRIM(NVL(cust_no,"")) = ""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak         --强弱规则
   , CASE WHEN cnt > 0 THEN '客户真实借据(不计代偿)表客户号为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'cust_no' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0031 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_dwd_agt_loan_debit_detail_uncomp_dd_客户真实借据(不计代偿)表客户名称非空检验' AS rule_name          -- 规则名称
   ,'客户真实借据(不计代偿)表客户名称是否有为空' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'edw' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'edw.dwd_agt_loan_debit_detail_uncomp_dd' AS rule_table         -- 规则表名
   ,'客户信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(1) AS cnt FROM edw.dwd_agt_loan_debit_detail_uncomp_dd WHERE data_date = "${hivevar:load_dat}" AND TRIM(NVL(cust_name,"")) =""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak         --强弱规则
   , CASE WHEN cnt > 0 THEN '客户真实借据(不计代偿)表客户名称为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'cust_name' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0032 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_dwd_agt_loan_debit_detail_uncomp_dd_客户真实借据(不计代偿)表客户证件号非空检验' AS rule_name          -- 规则名称
   ,'客户真实借据(不计代偿)表客户证件号是否有为空' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'edw' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'edw.dwd_agt_loan_debit_detail_uncomp_dd' AS rule_table         -- 规则表名
   ,'客户信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(1) AS cnt FROM edw.dwd_agt_loan_debit_detail_uncomp_dd WHERE data_date = "${hivevar:load_dat}" AND TRIM(NVL(cust_cert_no,"")) = ""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak         --强弱规则
   , CASE WHEN cnt > 0 THEN '客户真实借据(不计代偿)表客户证件号为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'cust_cert_no' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0033 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_dwd_agt_loan_debit_detail_uncomp_dd_客户真实借据(不计代偿)表客户联系电话非空检验' AS rule_name          -- 规则名称
   ,'客户真实借据(不计代偿)表客户联系电话是否有为空' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'edw' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'edw.dwd_agt_loan_debit_detail_uncomp_dd' AS rule_table         -- 规则表名
   ,'客户信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(1) AS cnt FROM edw.dwd_agt_loan_debit_detail_uncomp_dd WHERE data_date = "${hivevar:load_dat}" AND TRIM(NVL(cust_telephone,"")) = "" AND biz_product_no NOT IN ("1020010","1010010","1020020")' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak         --强弱规则
   , CASE WHEN cnt > 0 THEN '客户真实借据(不计代偿)表客户联系电话为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'cust_telephone' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0034 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_dwd_agt_loan_debit_detail_uncomp_dd_客户真实借据(不计代偿)表资产类型有效值检验' AS rule_name          -- 规则名称
   ,'客户真实借据(不计代偿)表客户资产类型是否有码值无映射' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'edw' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'edw.dwd_agt_loan_debit_detail_uncomp_dd' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(1) AS cnt FROM edw.dwd_agt_loan_debit_detail_uncomp_dd WHERE data_date = "${hivevar:load_dat}" AND TRIM(NVL(asset_type,"")) NOT IN ("无还本续贷","借新还旧","正常") ' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak         --强弱规则
   , CASE WHEN cnt > 0 THEN '客户真实借据(不计代偿)表客户资产类型有码值无映射' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'asset_type' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0035 t1
;

INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part4')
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
   ,'公共模型_dwd_agt_loan_debit_detail_uncomp_dd_客户真实借据(不计代偿)表状态与余额勾稽校验(正常)' AS rule_name          -- 规则名称
   ,'客户真实借据(不计代偿)表借据状态为正常时，余额是否为0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'edw' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'edw.dwd_agt_loan_debit_detail_uncomp_dd' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(1) AS cnt FROM edw.dwd_agt_loan_debit_detail_uncomp_dd WHERE data_date = "${hivevar:load_dat}" AND bill_status ="正常" AND all_cptl_bal = 0 AND all_intr_bal=0 AND all_ovrd_odp_bal = 0 AND all_ovrd_odi_bal = 0 ' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak         --强弱规则
   , CASE WHEN cnt > 0 THEN '客户真实借据(不计代偿)表借据状态为正常时，余额为0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,' bill_status,all_cptl_bal,all_intr_bal,all_ovrd_odp_bal ,all_ovrd_odi_bal ' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0036 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_dwd_agt_loan_debit_detail_uncomp_dd_客户真实借据(不计代偿)表本金余额与正常逾期余额勾稽校验' AS rule_name          -- 规则名称
   ,'客户真实借据(不计代偿)表借据本金余额是否等于正常本金余额+逾期本金余额' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'edw' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'edw.dwd_agt_loan_debit_detail_uncomp_dd' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(1) AS cnt FROM edw.dwd_agt_loan_debit_detail_uncomp_dd WHERE data_date = "${hivevar:load_dat}" AND all_cptl_bal <> all_normal_cptl_bal + all_ovrd_cptl_bal' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak         --强弱规则
   , CASE WHEN cnt > 0 THEN '客户真实借据(不计代偿)表借据本金余额<>正常本金余额+逾期本金余额' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'all_cptl_bal,all_normal_cptl_bal,all_ovrd_cptl_bal' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0037 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_dwd_agt_loan_debit_detail_uncomp_dd_客户真实借据(不计代偿)表本金余额与结清日勾稽校验 ' AS rule_name          -- 规则名称
   ,'客户真实借据(不计代偿)表本金余额大于0，结清日期不为空' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'edw' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'edw.dwd_agt_loan_debit_detail_uncomp_dd' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(business_no) AS cnt FROM edw.dwd_agt_loan_debit_detail_uncomp_dd WHERE data_date = "${hivevar:load_dat}" AND NVL(all_cptl_bal ,0) >0 AND TRIM(NVL(settle_date,"")) <> "" ' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak         --强弱规则
   , CASE WHEN cnt > 0 THEN '客户真实借据(不计代偿)表本金余额大于0，结清日期不为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'all_cptl_bal,settle_date' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0038 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_dwd_agt_loan_debit_detail_uncomp_dd_客户真实借据(不计代偿)表本金余额与状态勾稽校验  ' AS rule_name          -- 规则名称
   ,'客户真实借据(不计代偿)表本金余额大于0，状态为结清' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'edw' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'edw.dwd_agt_loan_debit_detail_uncomp_dd' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(business_no) AS cnt FROM edw.dwd_agt_loan_debit_detail_uncomp_dd WHERE data_date = "${hivevar:load_dat}" AND NVL(all_cptl_bal ,0) >0 AND bill_status = "结清" ' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak         --强弱规则
   , CASE WHEN cnt > 0 THEN '客户真实借据(不计代偿)表本金余额大于0，状态为结清' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'all_cptl_bal,bill_status' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0039 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_dwd_agt_loan_debit_detail_uncomp_dd_客户真实借据(不计代偿)表客户法人证件号非空校验' AS rule_name          -- 规则名称
   ,'客户真实借据(不计代偿)表客户法人证件号是否为空' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'edw' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'edw.dwd_agt_loan_debit_detail_uncomp_dd' AS rule_table         -- 规则表名
   ,'客户信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(business_no) AS cnt FROM edw.dwd_agt_loan_debit_detail_uncomp_dd WHERE data_date = "${hivevar:load_dat}" AND TRIM(NVL(legal_cert_no ,"")) = "" AND biz_product_no NOT IN ("1020010") AND business_no != "2016112800000003" --银行承兑汇票贴现 ' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak         --强弱规则
   , CASE WHEN cnt > 0 THEN '客户真实借据(不计代偿)表客户法人证件号为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'legal_cert_no' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0040 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_dwd_agt_loan_debit_detail_uncomp_dd_客户真实借据(不计代偿)表客户法人名称非空校验   ' AS rule_name          -- 规则名称
   ,'客户真实借据(不计代偿)表客户法人名称是否为空    ' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'edw' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'edw.dwd_agt_loan_debit_detail_uncomp_dd' AS rule_table         -- 规则表名
   ,'客户信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(business_no) AS cnt FROM edw.dwd_agt_loan_debit_detail_uncomp_dd WHERE data_date = "${hivevar:load_dat}" AND TRIM(NVL(legal_cert_name ,"")) = "" AND biz_product_no NOT IN ("1020010") AND business_no != "2016112800000003" --银行承兑汇票贴现 ' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak         --强弱规则
   , CASE WHEN cnt > 0 THEN '客户真实借据(不计代偿)表客户法人名称为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'legal_cert_name ' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0041 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_dwd_agt_loan_debit_detail_uncomp_dd_客户真实借据(不计代偿)表借据状态码值校验' AS rule_name          -- 规则名称
   ,'客户真实借据(不计代偿)表借据状态码值映射是否新增' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'edw' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'edw.dwd_agt_loan_debit_detail_uncomp_dd' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(business_no) AS cnt FROM edw.dwd_agt_loan_debit_detail_uncomp_dd WHERE data_date = "${hivevar:load_dat}" AND TRIM(NVL(bil_status ,"")) NOT IN ("结清","逾期","冲销","正常","非应计") ' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak         --强弱规则
   , CASE WHEN cnt > 0 THEN '客户真实借据(不计代偿)表借据状态码值映射有新增' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'bil_status' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0042 t1
;

INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part4')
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
   ,'公共模型_dws_loan_debit_index_uncomp_dd_客户真实借据统计指标(不计代偿)表非空检验' AS rule_name          -- 规则名称
   ,'客户真实借据统计指标(不计代偿)表数据是否为空' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'edw' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'edw.dws_loan_debit_index_uncomp_dd' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(1) AS cnt FROM edw.dws_loan_debit_index_uncomp_dd WHERE data_date = "${hivevar:load_dat}"' AS rule_content       --规则内容
   ,'=' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak         --强弱规则
   , CASE WHEN cnt = 0 THEN '客户真实借据统计指标(不计代偿)表数据为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0043 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_dws_loan_debit_index_uncomp_dd_客户真实借据统计指标(不计代偿)表唯一性检验' AS rule_name          -- 规则名称
   ,'客户真实借据统计指标(不计代偿)表借据号business_no主键是否重复' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'edw' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'edw.dws_loan_debit_index_uncomp_dd' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(1) AS cnt FROM(SELECT business_no,COUNT(business_no) AS cnt FROM edw.dws_loan_debit_index_uncomp_dd WHERE data_date = "${hivevar:load_dat}" GROUP BY business_no HAVING COUNT(business_no) > 1) t1 ' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak         --强弱规则
   , CASE WHEN cnt > 0 THEN '客户真实借据统计指标(不计代偿)表主键重复' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0044 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_客户真实借据及统计指标(不计代偿)表应还金额勾稽校验' AS rule_name          -- 规则名称
   ,'客户真实借据及统计指标(不计代偿)表到表限期累计应还本金+未到表现期累计应还本金<> 贷款金额' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'edw' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'edw.dws_loan_debit_index_uncomp_dd,edw.dwd_agt_loan_debit_detail_uncomp_dd' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(1) AS cnt FROM(SELECT business_no,COUNT(business_no) AS cnt FROM edw.dws_loan_debit_index_uncomp_dd t1 LEFT JOIN edw.dwd_agt_loan_debit_detail_uncomp_dd t2 ON t1.business_no = t2.business_no AND t2.data_date = "${hivevar:load_dat}" WHERE t1.data_date = "${hivevar:load_dat}" AND t2.bill_status <> "冲销" AND NVL(t1.not_show_sum_shld_repay_cptl,0) + NVL(t1.show_sum_shld_repay_cptl,0) <> NVL(t2.all_debit_amt ,0) GROUP BY business_no HAVING COUNT(business_no) > 1) t1 ' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak         --强弱规则
   , CASE WHEN cnt > 0 THEN '客户真实借据及统计指标(不计代偿)表到表限期累计应还本金+未到表现期累计应还本金<> 贷款金额' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'not_show_sum_shld_repay_cptl,show_sum_shld_repay_cptl, all_debit_amt' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0045 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_dws_loan_debit_index_uncomp_dd_客户真实借据统计指标(不计代偿)表首期逾期天数检验' AS rule_name          -- 规则名称
   ,'客户真实借据统计指标(不计代偿)表首期应还日期大于跑批日，首期逾期天数是否大于0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'edw' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'edw.dws_loan_debit_index_uncomp_dd' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(t1.business_no) AS cnt FROM(SELECT business_no,COUNT(business_no) AS cnt FROM edw.dws_loan_debit_index_uncomp_dd t1 WHERE t1.data_date = "${hivevar:load_dat}" AND t1.fst_prd_ovrd_days >0 AND t1.fst_prd_shld_repay_date > "${hivevar:load_dat}" GROUP BY business_no HAVING COUNT(business_no) > 1) t1 ' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak         --强弱规则
   , CASE WHEN cnt > 0 THEN '客户真实借据统计指标(不计代偿)表首期应还日期大于跑批日，首期逾期天数大于0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'fst_prd_ovrd_days,fst_prd_shld_repay_date' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0046 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_dws_loan_debit_index_uncomp_dd_客户真实借据统计指标(不计代偿)不含罚复历史最大逾期天数(不含当前)与历史逾期本金利息金额勾稽检验' AS rule_name          -- 规则名称
   ,'客户真实借据统计指标(不计代偿)不含罚复历史最大逾期天数(不含当前) 大于0，历史逾期本金+历史逾期利息<= 0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'edw' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'edw.dws_loan_debit_index_uncomp_dd' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(business_no) AS cnt FROM edw.dws_loan_debit_index_uncomp_dd t1 WHERE t1.data_date = "${hivevar:load_dat}" AND nvl(t1.max_hist_ovrd_days_nfx,0) >0 AND nvl(t1.hist_ovrd_cptl,0) + nvl(t1.hist_ovrd_intr,0) <=0 ' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak         --强弱规则
   , CASE WHEN cnt > 0 THEN '客户真实借据统计指标(不计代偿)不含罚复历史最大逾期天数(不含当前) 大于0，历史逾期本金(不含当前)+历史逾期利息(不含当前)<= 0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'max_hist_ovrd_days_nfx,hist_ovrd_cptl,hist_ovrd_intr' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0047 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_dws_loan_debit_index_uncomp_dd_客户真实借据统计指标(不计代偿)连续逾期次数与累计逾期次数勾稽检验' AS rule_name          -- 规则名称
   ,'客户真实借据统计指标(不计代偿)连续逾期次数是否大于累计逾期次数' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'edw' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'edw.dws_loan_debit_index_uncomp_dd' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(business_no) AS cnt FROM edw.dws_loan_debit_index_uncomp_dd WHERE data_date = "${hivevar:load_dat}" AND cont_ovrd_cnt > sum_ovrd_cnt ' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak         --强弱规则
   , CASE WHEN cnt > 0 THEN '客户真实借据统计指标(不计代偿)连续逾期次数>累计逾期次数' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'cont_ovrd_cnt,sum_ovrd_cnt' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0048 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_dws_loan_debit_index_uncomp_dd_客户真实借据统计指标(不计代偿)中(含与不含罚复)到表现期的总期次的勾稽检验' AS rule_name          -- 规则名称
   ,'客户真实借据统计指标(不计代偿)到表现期的总期次（含罚复) 是否小于 到表现期的总期次（不含罚复）' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'edw' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'edw.dws_loan_debit_index_uncomp_dd' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(business_no) AS cnt FROM edw.dws_loan_debit_index_uncomp_dd WHERE data_date = "${hivevar:load_dat}" AND show_periods < show_periods_nfx' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak         --强弱规则
   , CASE WHEN cnt > 0 THEN '客户真实借据统计指标(不计代偿)到表现期的总期次（含罚复) < 到表现期的总期次（不含罚复）' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'show_periods,show_periods_nfx' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part4_temp_0049 t1
;

-- 输出加工完成事件
INSERT OVERWRITE DIRECTORY '/user/etl/ctl/smart/adm_opt/quality/OK/${hivevar:load_dat}/quality_monitor_report_dd_part4' SELECT '';



