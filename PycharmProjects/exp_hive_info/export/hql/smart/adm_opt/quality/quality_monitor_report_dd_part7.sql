-- 目 标 表:
--           [adm_opt.quality_monitor_report_dd][质量监控报表]
-- 源 表 名:
--           [cdm.t_rb_whl_bnk_pernl_cust_lblt_stts_ws][全行个人客户财富统计表]
--           [std.sp_ft_fmbn_deal_info_a][白条二期_交易流水]
--           [std.sp_ft_fmbn_inpercl_ledger_a][白条二期_个人信贷分户账]
--           [std.sp_sym_gl_post_f][总帐流水表]
--           [iel.fmbn_cl_loan_acct][贷款账户表]
--           [std.sp_ft_fmbn_cl_loan_acct_a][贷款账户表]
--           [dp.icr_duebill][征信二代_借据信息]
--           [dp.icr_credit][征信二代_授信协议]
--           [dp.icr_credit_lhdk][二代征信上游系统个人数据列表-联合贷款额度]
--           [dp.icr_backlist][征信二代_还款流水信息]
--           [dp.icr_backlist_special][征信二代_特殊代偿还款流水]
--           [dp.icr_indinfo][征信二代_客户信息]
--           [dp.icr_payplan][征信二代_还款计划]
--           [dp.ecr_duebill][企业借据信息表]
--           [dp.ecr_credit][企业授信协议信息表]
--           [dp.ecr_backlist][企业还款流水表]
--           [dp.ecr_entinfo][企业基本信息]
--           [dp.ecr_entrelative][企业关联信息]
--           [dp.ecr_mortgapledge][二代征信_抵质押]
--           [dp.ecr_responsible][相关还款责任人]
--           [dp.ecr_payplan][企业还款计划表]
--           [iel.icr_payplan_xfx_baihang][征信_还款计划信息]
--           [iel.icr_backlist_xfx_baihang][征信_还款流水信息_百行]
--           [iel.icr_duebill_xfx_baihang][征信_借据信息_百行]
--           [iel.icr_indinfo_xfx_baihang][借据_客户信息]
--           [iel.icr_spec_xfx_baihang][借据_特殊表信息]
--           [std.sp_ft_fmbn_client_corp_a][富条监管上报-对公客户表]
--           [std.sp_pluton_zeus_acct_offset_reverse_bill_f][冲销表]
--           [std.sp_pluton_zeus_acct_repay_bill_4_l_f][还款明细]
--           [cdm.t_ag_bt_acct_loan_bill][贷款单据]
-- 源表码值：
-- 加载策略: [01] (注,00:其他 01:覆盖,02:更新,03:追加,04:拉链)
-- 保留策略：30天 (1天,5天,10天,1月,3月,6月,12月,18月,24月)
-- 运行周期: [1] (注, 1:天,2:星期,3:旬,4:月,5:季,6:半年,7:年，00:其他)
-- 脚本功能: 源表数据抽数加工至目标表
-- 创建时间: 2023-11-29
-- 保障时间: [07:30][08:30][][]
-- 行内负责人: 李丹妮
-- 文 件 名: quality_monitor_report_dd_part7.sql
-- 作    者: linjilu
-- 需 求 方: 模型
-- 修改记录:
-- 20231226 linjilu 调整二代征信_icr_indinfo表证件号非空校验规则
-- 20240227 linjilu 新增3条规则
-- 20240620 sunliubo 排除部分规则极速宝产品校验，修正部分质量漏洞
-- 20240830 sunliubo ecr_duebill还款方式、合同号、还款频率产品排除极速保和e保函，
--					 ecr_entrelative表关联人员证件类型新增码值
--					 新增二代征信_icr_credit_lhdk_授信用户名称校验
--					 修改二代征信_ecr_payplan表实还本金金额校验排除极速保和e保函
-- 20240923 chenxiwang 1.修改 二代征信_ecr_entrelative表唯一性校验 规则增加 invratio
-- ----------------------------------------------------------------------------







-- 清空
ALTER TABLE adm_opt.quality_monitor_report_dd DROP IF EXISTS PARTITION(data_date = '${hivevar:load_dat}',partition_flag='part7');
ALTER TABLE adm_opt.quality_monitor_report_dd ADD IF NOT EXISTS PARTITION(data_date = '${hivevar:load_dat}',partition_flag='part7');


-- 公共模型_t_rb_whl_bnk_pernl_cust_lblt_stts_ws表唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0001;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0001 AS
SELECT COUNT(*) AS cnt FROM (SELECT cust_no,product_no,product_name,COUNT(*) FROM cdm.t_rb_whl_bnk_pernl_cust_lblt_stts_ws WHERE data_date = '${hivevar:load_dat}' GROUP BY cust_no,product_no,product_name HAVING COUNT(*)>1)t1
;

-- 公共模型_t_rb_whl_bnk_pernl_cust_lblt_stts_ws表当前持仓金额异值校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0002;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0002 AS
SELECT COUNT(*) AS cnt FROM cdm.t_rb_whl_bnk_pernl_cust_lblt_stts_ws WHERE data_date = '${hivevar:load_dat}' AND cur_hold_amt<0
;

-- 公共模型_t_rb_whl_bnk_pernl_cust_lblt_stts_ws表首次交易时间和最近一次交易时间勾稽校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0003;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0003 AS
SELECT COUNT(*) AS cnt FROM cdm.t_rb_whl_bnk_pernl_cust_lblt_stts_ws WHERE data_date = '${hivevar:load_dat}' AND frst_trans_time IS NULL AND lst_trans_time IS NOT NULL
;

-- 监管模型_sp_ft_fmbn_deal_info_a_客户类型非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0004;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0004 AS
SELECT COUNT(1) AS cnt FROM std.sp_ft_fmbn_deal_info_a WHERE NVL(client_type, '') = ''
;

-- 监管模型_sp_ft_fmbn_inpercl_ledger_a_每日利息收入准确性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0005;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0005 AS
SELECT t1.accrue_interest_d-amount AS diff_int
FROM(
SELECT SUM(CAST(t01.accrue_interest_d AS DECIMAL(38, 8))) AS accrue_interest_d FROM std.sp_ft_fmbn_inpercl_ledger_a t01 WHERE lxkmbh IN ('50102011','50101521','50102098','80501005','50103015'))t1
LEFT JOIN(
SELECT SUM(CASE WHEN t02.source_type NOT IN ('MT', 'NT') THEN t02.amount * - 1 ELSE 0 END) AS amount FROM std.sp_sym_gl_post_f t02 WHERE post_date = REGEXP_REPLACE('${hivevar:load_dat}','-','') AND t02.gl_code IN ('50102011','50101521','50102098','50103015')
)t2 ON 1=1
;

-- 监管模型_fmbn_cl_loan_acct_贷款入账账号历史当前一致性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0006;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0006 AS
SELECT COUNT(1) AS cnt FROM (SELECT t1.business_no,t1.dkrzzh FROM iel.fmbn_cl_loan_acct t1 WHERE data_date= '${hivevar:load_dat}') t1 INNER JOIN (SELECT t1.business_no ,t1.dkrzzh FROM iel.fmbn_cl_loan_acct t1 WHERE data_date = DATE_SUB('${hivevar:load_dat}',1)) t2 ON t1.business_no = t2.business_no WHERE NVL(t1.dkrzzh,'') <> NVL(t2.dkrzzh,'')
;

-- 监管模型_sp_ft_fmbn_cl_loan_acct_a_贷款入账账号统一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0007;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0007 AS
SELECT COUNT(1) AS cnt  FROM (SELECT business_no,dkrzzh FROM std.sp_ft_fmbn_cl_loan_acct_a) t1 INNER JOIN (SELECT xdjjh,dkrzzh FROM std.sp_ft_fmbn_inpercl_ledger_a) t2 ON t1.business_no = t2.xdjjh INNER JOIN (SELECT xdjjh,dfzh FROM std.sp_ft_fmbn_inpercl_ledger_dtl_a WHERE jylx='借款') t3 ON t1.business_no = t3.xdjjh WHERE (NVL(t1.dkrzzh,'') <> NVL(t2.dkrzzh,'') OR NVL(t1.dkrzzh,'') <> NVL(t3.dfzh,''))
;

-- 监管模型_sp_ft_fmbn_cl_loan_acct_a_还款账号统一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0008;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0008 AS
SELECT COUNT(1) AS cnt FROM (SELECT business_no,hkzh FROM std.sp_ft_fmbn_cl_loan_acct_a) t1 INNER JOIN (SELECT xdjjh,hkzh FROM std.sp_ft_fmbn_inpercl_ledger_a) t2 ON t1.business_no = t2.xdjjh WHERE NVL(t1.hkzh,'') <> NVL(t2.hkzh,'') 
;

-- 二代征信_icr_duebill表还款方式非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0009;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0009 AS
SELECT COUNT(duebillno) AS cnt FROM dp.icr_duebill  WHERE data_date = '${hivevar:load_dat}' AND TRIM(NVL(paymenttype,'')) = '' AND duebillno!='2022070715512801050400001181'
;
-- 二代征信_icr_duebill表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0010;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0010 AS
SELECT COUNT(*) AS cnt FROM dp.icr_duebill WHERE data_date = '${hivevar:load_dat}'
;

-- 二代征信_icr_duebill表唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0011;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0011 AS
SELECT COUNT(*) AS cnt FROM (SELECT duebillno FROM dp.icr_duebill WHERE data_date ='${hivevar:load_dat}' AND duebillno NOT IN ('130320181108040156000200005876','130320181129020759004400000297','130320190612023114031200008729','130320190703060538037000010656') GROUP BY duebillno HAVING COUNT(duebillno)>1 )t
;

-- 二代征信_icr_duebill表异常值校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0012;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0012 AS
SELECT COUNT(*) AS cnt FROM dp.icr_duebill WHERE data_date ='${hivevar:load_dat}' AND businesssum < 0
;

-- 二代征信_icr_duebill表合同号非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0013;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0013 AS
SELECT COUNT(*) AS cnt FROM dp.icr_duebill WHERE data_date ='${hivevar:load_dat}' AND TRIM(NVL(contractno,'')) ='' AND REGEXP_REPLACE(releasedate ,'/','-') >= '2021-01-01'
;

-- 二代征信_icr_duebill表证件号非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0014;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0014 AS
SELECT COUNT(*) AS cnt FROM dp.icr_duebill WHERE data_date ='${hivevar:load_dat}' AND TRIM(NVL(certno,'')) =''
;

-- 二代征信_icr_duebill表借贷业务种类细分非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0015;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0015 AS
SELECT COUNT(*) AS cnt FROM dp.icr_duebill WHERE data_date ='${hivevar:load_dat}' AND TRIM(NVL(businesstype,'')) =''
;

-- 二代征信_icr_duebill表还款频率非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0016;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0016 AS
SELECT COUNT(*) AS cnt FROM dp.icr_duebill WHERE data_date ='${hivevar:load_dat}' AND TRIM(NVL(paymentfreq,'')) =''
;

-- 二代征信_icr_credit表唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0017;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0017 AS
SELECT COUNT(*) AS cnt FROM (SELECT contractno FROM dp.icr_credit WHERE data_date ='${hivevar:load_dat}' GROUP BY contractno HAVING COUNT(contractno)>1 )t
;

-- 二代征信_icr_credit表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0018;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0018 AS
SELECT COUNT(*) AS cnt FROM dp.icr_credit WHERE data_date = '${hivevar:load_dat}'
;

-- 二代征信_icr_credit表客户号非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0019;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0019 AS
SELECT COUNT(*) AS cnt FROM dp.icr_credit WHERE data_date ='${hivevar:load_dat}' AND TRIM(NVL(customerid,'')) =''
;

-- 二代征信_icr_credit表额度状态与授信额度勾稽校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0020;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0020 AS
SELECT COUNT(*) AS cnt FROM dp.icr_credit WHERE data_date ='${hivevar:load_dat}' AND status = '1' AND creditsum <= 0
;

-- 二代征信_icr_credit表证件号非空校验  NONONO  此条规则先不上
-- DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0021 ;
-- CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0021 AS
-- SELECT COUNT(*) AS cnt FROM dp.icr_credit WHERE data_date ='${hivevar:load_dat}' AND TRIM(NVL(certid,'')) =''
-- ;

-- 二代征信_icr_credit_lhdk表唯一性校验  NONONO
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0022;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0022 AS
SELECT COUNT(*) AS cnt FROM (SELECT contractno,COUNT(1) FROM dp.icr_credit_lhdk WHERE data_date='${hivevar:load_dat}' AND contractno NOT IN('000CN201811300000151356','000CN201811300000083186','000CN201811300000134187','000CN201811300000189187','80101101640704022021112212400300874308')  
GROUP BY contractno HAVING COUNT(1)>1 )t1 
;

-- 二代征信_icr_credit_lhdk表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0023;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0023 AS
SELECT COUNT(*) AS cnt FROM dp.icr_credit_lhdk WHERE data_date = '${hivevar:load_dat}'
;

-- 二代征信_icr_credit_lhdk表证件号非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0024;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0024 AS
SELECT COUNT(1) AS cnt FROM dp.icr_credit_lhdk WHERE data_date='${hivevar:load_dat}' AND TRIM(NVL(certid,''))='' 
;

-- 二代征信_icr_credit_lhdk表产品号非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0025;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0025 AS
SELECT COUNT(1) AS cnt FROM dp.icr_credit_lhdk WHERE data_date='${hivevar:load_dat}' AND TRIM(NVL(productno,'')) = ''
;

-- 二代征信_icr_credit_lhdk表授信额度准确性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0026;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0026 AS
SELECT COUNT(*) AS cnt FROM dp.icr_credit_lhdk WHERE data_date ='${hivevar:load_dat}' AND status = '1' AND creditsum <= 0
;

-- 二代征信_icr_backlist表唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0027;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0027 AS
SELECT COUNT(*) AS cnt FROM (SELECT backno FROM dp.icr_backlist WHERE data_date ='${hivevar:load_dat}' GROUP BY backno HAVING COUNT(backno)>1 )t
;

-- 二代征信_icr_backlist表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0028;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0028 AS
SELECT COUNT(*) AS cnt FROM dp.icr_backlist WHERE data_date = '${hivevar:load_dat}'
;

-- 二代征信_icr_backlist_special表唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0029;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0029 AS
SELECT COUNT(*) AS cnt FROM (SELECT backno FROM dp.icr_backlist_special WHERE data_date='${hivevar:load_dat}' GROUP BY backno HAVING COUNT(backno)>1 )t
;

-- 二代征信_icr_indinfo表唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0030;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0030 AS
SELECT COUNT(*) AS cnt FROM (SELECT customerid FROM dp.icr_indinfo WHERE data_date ='${hivevar:load_dat}' GROUP BY customerid HAVING COUNT(customerid)>1 )t
;

-- 二代征信_icr_indinfo表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0031;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0031 AS
SELECT COUNT(*) AS cnt FROM dp.icr_indinfo WHERE data_date = '${hivevar:load_dat}'
;

-- 二代征信_icr_indinfo表证件号非空校验  
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0032;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0032 AS
SELECT COUNT(1) AS cnt FROM dp.icr_indinfo t1 WHERE t1.data_date='${hivevar:load_dat}' AND TRIM(NVL(t1.certno,'')) = ''
AND EXISTS(SELECT 1 FROM  dp.icr_duebill t2 WHERE t2.data_date ='${hivevar:load_dat}' AND t1.customerid=t2.customerid);

-- 二代征信_icr_payplan表唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0033;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0033 AS
SELECT COUNT(*) AS cnt FROM (SELECT duebillno,curterm FROM dp.icr_payplan WHERE data_date ='${hivevar:load_dat}' GROUP BY duebillno,curterm HAVING COUNT(duebillno)>1 )t
;

-- 二代征信_icr_payplan表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0034;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0034 AS
SELECT COUNT(*) AS cnt FROM dp.icr_payplan WHERE data_date = '${hivevar:load_dat}'
;

-- 二代征信_icr_payplan表实还本金金额校验   NONONO ft借据与还款计划数据不同步
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0035;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0035 AS
SELECT COUNT(t1.duebillno) AS cnt FROM dp.icr_duebill t1  LEFT JOIN ( SELECT duebillno,SUM(actualpaycorp) actualpaycorp, SUM(paycorp) paycorp   FROM dp.icr_payplan  WHERE data_date= '${hivevar:load_dat}' GROUP BY duebillno ) t2  ON t1.duebillno = t2.duebillno WHERE t1.data_date ='${hivevar:load_dat}'  AND t1.businesssum<> t1.normalbalance + t1.overduebalance + NVL(t2.actualpaycorp,0)
;

-- 二代征信_ecr_duebill表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0036;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0036 AS
SELECT COUNT(*) AS cnt FROM dp.ecr_duebill WHERE data_date = '${hivevar:load_dat}'
;

-- 二代征信_ecr_duebill表唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0037;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0037 AS
SELECT COUNT(*) AS cnt FROM (SELECT duebillno FROM dp.ecr_duebill WHERE data_date='${hivevar:load_dat}' GROUP BY duebillno HAVING COUNT(duebillno)>1 )t
;

-- 二代征信_ecr_duebill表还款方式非空校验      20240517 add  排除极速宝2052 20240830 add 排除极速保和e保函
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0038;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0038 AS
SELECT COUNT(duebillno)  AS cnt FROM dp.ecr_duebill  WHERE data_date = '${hivevar:load_dat}' AND productno NOT IN ('2052', '2051') AND TRIM(NVL(paymenttype,'')) = ''  
;

-- 二代征信_ecr_duebill表异常值校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0039;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0039 AS
SELECT COUNT(*) AS cnt FROM dp.ecr_duebill WHERE data_date ='${hivevar:load_dat}' AND businesssum < 0
;

-- 二代征信_ecr_duebill表合同号非空校验      20240517 add  排除极速宝2052 20240830 add 排除极速保和e保函
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0040;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0040 AS
SELECT COUNT(*) AS cnt FROM dp.ecr_duebill WHERE data_date ='${hivevar:load_dat}' AND productno NOT IN ('2052', '2051') AND TRIM(NVL(contractno,'')) ='' AND REGEXP_REPLACE(releasedate ,'/','-') >= '2021-01-01'
;

-- 二代征信_ecr_duebill表证件号非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0041;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0041 AS
SELECT COUNT(*) AS cnt FROM dp.ecr_duebill WHERE data_date ='${hivevar:load_dat}' AND TRIM(NVL(certno,'')) =''
;

-- 二代征信_ecr_duebill表借贷业务种类细分非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0042;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0042 AS
SELECT COUNT(*) AS cnt FROM dp.ecr_duebill WHERE data_date ='${hivevar:load_dat}' AND TRIM(NVL(businesstype,'')) =''
;

-- 二代征信_ecr_duebill表还款频率非空校验      20240517 add  排除极速宝2052 20240830 add 排除极速保和e保函
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0043;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0043 AS
SELECT COUNT(*) AS cnt FROM dp.ecr_duebill WHERE data_date ='${hivevar:load_dat}' AND productno NOT IN ('2052', '2051') AND TRIM(NVL(paymentfreq,'')) =''
;

-- 二代征信_ecr_credit表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0044;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0044 AS
SELECT COUNT(*) AS cnt FROM dp.ecr_credit WHERE data_date = '${hivevar:load_dat}'
;

-- 二代征信_ecr_credit表唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0045;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0045 AS
SELECT COUNT(*) AS cnt FROM (SELECT contractno FROM dp.ecr_credit WHERE data_date ='${hivevar:load_dat}' GROUP BY contractno HAVING COUNT(contractno)>1 )t
;

-- 二代征信_ecr_credit表客户号非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0046;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0046 AS
SELECT COUNT(*) AS cnt FROM dp.ecr_credit WHERE data_date ='${hivevar:load_dat}' AND TRIM(NVL(customerid,'')) =''
;

-- 二代征信_ecr_credit表授信额度准确性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0047;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0047 AS
SELECT COUNT(*) AS cnt FROM dp.ecr_credit WHERE data_date ='${hivevar:load_dat}' AND status = '1' AND creditsum <= 0
;

-- 二代征信_ecr_credit表证件号非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0048;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0048 AS
SELECT COUNT(*) AS cnt FROM dp.ecr_credit WHERE data_date ='${hivevar:load_dat}' AND TRIM(NVL(certno,'')) =''
;

-- 二代征信_ecr_backlist表唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0049;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0049 AS
SELECT COUNT(*) AS cnt FROM (SELECT backno FROM dp.ecr_backlist WHERE data_date ='${hivevar:load_dat}' GROUP BY backno HAVING COUNT(backno)>1 )t
;

-- 二代征信_ecr_backlist表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0050;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0050 AS
SELECT COUNT(*) AS cnt FROM dp.ecr_backlist WHERE data_date = '${hivevar:load_dat}'
;

-- 二代征信_ecr_entinfo表唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0051;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0051 AS
SELECT COUNT(*) AS cnt FROM (SELECT customerid FROM dp.ecr_entinfo WHERE data_date ='${hivevar:load_dat}' GROUP BY customerid HAVING COUNT(customerid)>1 )t
;

-- 二代征信_ecr_entinfo表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0052;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0052 AS
SELECT COUNT(*) AS cnt FROM dp.ecr_entinfo WHERE data_date = '${hivevar:load_dat}'
;

-- 二代征信_ecr_entinfo表证件号非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0053;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0053 AS
SELECT COUNT(1) AS cnt FROM dp.ecr_entinfo WHERE data_date='${hivevar:load_dat}' AND TRIM(NVL(certno,'')) = ''
;

-- 二代征信_ecr_entrelative表唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0054;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0054 AS
SELECT COUNT(*) AS cnt FROM (SELECT customerid,relationtype,mmbidnum,invratio FROM dp.ecr_entrelative WHERE data_date='${hivevar:load_dat}' AND customerid NOT IN ('3008001066340856' ,'3008001120291749','3008001129932672','3008002107103261') GROUP BY customerid,relationtype,mmbidnum,invratio HAVING COUNT(customerid)>1 )t
;

-- 二代征信_ecr_entrelative表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0055;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0055 AS
SELECT COUNT(*) AS cnt FROM dp.ecr_entrelative WHERE data_date = '${hivevar:load_dat}'
;

-- 二代征信_ecr_entrelative表关联人员证件类型异常值校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0056;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0056 AS
SELECT COUNT(*) AS cnt FROM dp.ecr_entrelative WHERE data_date ='${hivevar:load_dat}' AND mmbidtype NOT IN ('1','2','5','6','8','9','10','20','30','A','B','C','X')
;

-- 二代征信_ecr_mortgapledge表唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0057;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0057 AS
SELECT COUNT(*) AS cnt FROM (SELECT guarantycontractno,guarantyid,objectno, COUNT(guarantycontractno)  FROM dp.ecr_mortgapledge WHERE data_date = '${hivevar:load_dat}' GROUP BY guarantycontractno,guarantyid,objectno HAVING COUNT(guarantycontractno) > 1 )t

;

-- 二代征信_ecr_mortgapledge表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0058;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0058 AS
SELECT COUNT(*) AS cnt FROM dp.ecr_mortgapledge WHERE data_date = '${hivevar:load_dat}'
;

-- 二代征信_ecr_mortgapledge表评估机构类型非空校验 
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0059;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0059 AS
SELECT   COUNT(guarantycontractno) AS cnt  FROM dp.ecr_mortgapledge  WHERE data_date = '${hivevar:load_dat}'  AND TRIM(NVL(assessorgtype,'')) = '' AND TRIM(NVL(guarantyid,"")) <> ""
;

-- 二代征信_ecr_mortgapledge表业务关联类型非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0060;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0060 AS
SELECT   COUNT(guarantycontractno) AS cnt FROM dp.ecr_mortgapledge  WHERE data_date = '${hivevar:load_dat}'  AND TRIM(NVL(objecttype,'')) = ''
;

-- 二代征信_ecr_responsible表唯一性校验  20240627修正校验规则
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0061;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0061 AS
SELECT COUNT(*) AS cnt FROM (SELECT guarantyno,objectno,objecttype FROM dp.ecr_responsible WHERE data_date='${hivevar:load_dat}' GROUP BY guarantyno,objectno,objecttype HAVING COUNT(1)>1 )t
;

-- 二代征信_ecr_responsible表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0062;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0062 AS
SELECT COUNT(*) AS cnt FROM dp.ecr_responsible WHERE data_date = '${hivevar:load_dat}'
;

-- 二代征信_ecr_responsible表担保责任人身份标识号码非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0063;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0063 AS
SELECT   COUNT(guarantyno) AS cnt  FROM dp.ecr_responsible  WHERE data_date = '${hivevar:load_dat}'  AND TRIM(NVL(certno,'')) = ''
;

-- 二代征信_ecr_payplan表唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0064;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0064 AS
SELECT COUNT(*) AS cnt FROM (SELECT duebillno,curterm FROM dp.ecr_payplan WHERE data_date ='${hivevar:load_dat}' GROUP BY duebillno,curterm HAVING COUNT(duebillno)>1 )t
;

-- 二代征信_ecr_payplan表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0065;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0065 AS
SELECT COUNT(*) AS cnt FROM dp.ecr_payplan WHERE data_date = '${hivevar:load_dat}'
;

-- 二代征信_ecr_payplan表实还本金金额校验 NONONO 1  ft账务与还款计划明细数据不同步
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0066;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0066 AS
SELECT COUNT(t1.duebillno) AS cnt FROM dp.ecr_duebill t1  LEFT JOIN ( SELECT duebillno,SUM(actualpaycorp) actualpaycorp, SUM(paycorp) paycorp   FROM dp.ecr_payplan  WHERE data_date= '${hivevar:load_dat}' GROUP BY duebillno ) t2  ON t1.duebillno = t2.duebillno WHERE t1.data_date ='${hivevar:load_dat}' AND t1.productno NOT IN ('2051','2052') AND t1.businesssum<> t1.normalbalance + t1.overduebalance + NVL(t2.actualpaycorp,0)
;

-- 百行征信_icr_payplan_xfx_baihang表唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0067;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0067 AS
SELECT COUNT(*) AS cnt FROM (SELECT accountno,paydate,COUNT(accountno) AS cnt FROM iel.icr_payplan_xfx_baihang WHERE data_date = '${hivevar:load_dat}' GROUP BY accountno,paydate HAVING COUNT(accountno) > 1)t1
;

-- 百行征信_icr_payplan_xfx_baihang表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0068;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0068 AS
SELECT COUNT(*) AS cnt FROM iel.icr_payplan_xfx_baihang WHERE data_date = '${hivevar:load_dat}'
;

-- 百行征信_icr_backlist_xfx_baihang表唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0069;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0069 AS
SELECT COUNT(*) AS cnt FROM (SELECT accountno,serialcontractno,COUNT(accountno) AS cnt FROM iel.icr_backlist_xfx_baihang WHERE data_date = '${hivevar:load_dat}' GROUP BY accountno,serialcontractno HAVING COUNT(accountno) > 1)t1
;

-- 百行征信_icr_backlist_xfx_baihang表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0070;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0070 AS
SELECT COUNT(*) AS cnt FROM iel.icr_backlist_xfx_baihang WHERE data_date = '${hivevar:load_dat}'
;

-- 百行征信_icr_duebill_xfx_baihang表唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0071;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0071 AS
SELECT COUNT(*) AS cnt FROM (SELECT accountno,COUNT(accountno) AS cnt FROM iel.icr_duebill_xfx_baihang WHERE data_date = '${hivevar:load_dat}' GROUP BY accountno  HAVING COUNT(accountno) > 1)t1
;

-- 百行征信_icr_duebill_xfx_baihang表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0072;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0072 AS
SELECT COUNT(*) AS cnt FROM iel.icr_duebill_xfx_baihang WHERE data_date = '${hivevar:load_dat}'
;

-- 百行征信_icr_indinfo_xfx_baihang表唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0073;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0073 AS
SELECT COUNT(*) AS cnt FROM (SELECT  customerid,COUNT(customerid) AS cnt FROM iel.icr_indinfo_xfx_baihang WHERE data_date = '${hivevar:load_dat}' GROUP BY customerid  HAVING COUNT(customerid) > 1)t1
;

-- 百行征信_icr_indinfo_xfx_baihang表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0074;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0074 AS
SELECT COUNT(*) AS cnt FROM iel.icr_indinfo_xfx_baihang WHERE data_date = '${hivevar:load_dat}'
;

-- 百行征信_icr_indinfo_xfx_baihang表证件号非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0075;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0075 AS
SELECT COUNT(customerid) AS cnt FROM iel.icr_indinfo_xfx_baihang WHERE data_date = '${hivevar:load_dat}' AND TRIM(NVL(certid,'')) = ''
;
-- 百行征信_icr_spec_xfx_baihang表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0076;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0076 AS
SELECT COUNT(*) AS cnt FROM iel.icr_spec_xfx_baihang WHERE data_date = '${hivevar:load_dat}'
;

-- 百行征信_icr_spec_xfx_baihang表唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0077;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0077 AS
SELECT COUNT(*) AS cnt FROM (SELECT accountno,COUNT(accountno)  FROM iel.icr_spec_xfx_baihang WHERE data_date = '${hivevar:load_dat}' GROUP BY accountno HAVING COUNT(accountno) > 1)t1
;

-- 企业借据信息表_dp_ecr_duebill状态与余额勾稽校验(结清)
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0078;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0078 AS
SELECT COUNT(*) AS cnt FROM  dp.ecr_duebill   WHERE data_date ='${hivevar:load_dat}' AND status='21' AND (normalbalance>0 OR overduebalance>0)
;

-- 二代征信_icr_duebill表状态与余额勾稽校验(结清)
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0079;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0079 AS
SELECT COUNT(*) AS cnt FROM  dp.icr_duebill   WHERE data_date ='${hivevar:load_dat}' AND status='01' AND (normalbalance>0 OR overduebalance>0)
;

-- 监管模型_sp_ft_fmbn_cl_loan_acct_a_贷款投向行业校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0080;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0080 AS
SELECT COUNT(*) AS cnt FROM std.sp_ft_fmbn_cl_loan_acct_a WHERE NVL(industry_code,'')=''
;

-- 监管模型_sp_ft_fmbn_client_corp_a_企业规模校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0081;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0081 AS
SELECT COUNT(*) AS cnt FROM std.sp_ft_fmbn_client_corp_a tt WHERE NVL(tt.corp_size,'')='' AND tt.client_no NOT IN(SELECT t1.core_no FROM std.sp_pluton_coeus_wd_cust_enterprise_f t1 LEFT JOIN std.sp_pluton_zeus_member_info_cache_f t2 ON t1.cust_no=t2.borrower_id WHERE t2.borrower_id IS NULL)
;
-- 重庆民政局查询名单请求表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0082;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0082 AS
SELECT COUNT(tb_name) AS cnt FROM dataops.external_hbase_record WHERE load_date = '${hivevar:load_dat}' AND tb_name = 'cqmzj'
;

-- 20240620 新增质量
-- 二代征信_icr_credit_授信额度失效缺失校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0083;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0083 AS
SELECT COUNT(contractno) AS cnt FROM dp.icr_credit WHERE data_date = '${hivevar:load_dat}' AND TRIM(NVL(expiredate ,'')) = '' --到期为空 
AND status = '1' --有效 
;

-- 二代征信_ecr_credit_授信额度失效缺失校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0084;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0084 AS
SELECT COUNT(contractno) AS cnt FROM dp.ecr_credit WHERE data_date = '${hivevar:load_dat}' AND TRIM(NVL(expiredate ,'')) = '' --到期为空 
AND status = '1' --有效 
;

-- 二代征信_icr_credit_lhdk_授信用户名称校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0085;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0085 AS
SELECT COUNT(contractno) AS cnt FROM dp.icr_credit_lhdk WHERE data_date = '${hivevar:load_dat}' AND releasedate >='2024/01/01' AND TRIM(NVL(name ,'')) = ''
;

-- 二代征信_icr_backlist_当日还款当日冲销校验
DROP TABLE adm_opt.quality_monitor_report_dd_part7_temp_0086;
CREATE TABLE adm_opt.quality_monitor_report_dd_part7_temp_0086 AS
SELECT COUNT(t2.duebillno) AS cnt
FROM (
 SELECT t1.reverse_date , t2.repay_date,t3.ious_id , t1.loan_bill_id,t2.repay_amt
   FROM std.sp_pluton_zeus_acct_offset_reverse_bill_f t1 --冲销表
   JOIN std.sp_pluton_zeus_acct_repay_bill_4_l_f t2 --还款明细
     ON t1.offset_bill_id = t2.repay_bill_id
   JOIN cdm.t_ag_bt_acct_loan_bill t3
     ON t2.loan_bill_id = t3.loan_bill_id
  WHERE t1.data_date = '${hivevar:load_dat}'
    AND t1.reverse_date = '${hivevar:load_dat}' --t-1 日冲销数据
    AND t1.reverse_date = t2.repay_date -- 当日还款当日冲销数据
) t1
JOIN dp.icr_backlist t2
  ON t1.ious_id = t2.duebillno
 AND t2.data_date = '${hivevar:load_dat}'
WHERE t2.actualpaydate = REGEXP_REPLACE('${hivevar:load_dat}' ,'-','/')
;

INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part7')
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
   ,'公共模型_t_rb_whl_bnk_pernl_cust_lblt_stts_ws表唯一性校验' AS rule_name          -- 规则名称
   ,'全行个人客户财富统计表 主键cust_no,product_no,product_name是否重复' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_rb_whl_bnk_pernl_cust_lblt_stts_ws' AS rule_table         -- 规则表名
   ,'财富信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM (SELECT cust_no,product_no,product_name,COUNT(*) FROM cdm.t_rb_whl_bnk_pernl_cust_lblt_stts_ws WHERE data_date = "${hivevar:load_dat}" GROUP BY cust_no,product_no,product_name HAVING COUNT(*)>1)t1' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '全行个人客户财富统计表主键重复'  ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0001 t1
UNION ALL 
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'公共模型_t_rb_whl_bnk_pernl_cust_lblt_stts_ws表当前持仓金额异值校验' AS rule_name          -- 规则名称
   ,'全行个人客户财富统计表 当前持仓金额是否<0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_rb_whl_bnk_pernl_cust_lblt_stts_ws' AS rule_table         -- 规则表名
   ,'财富信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_rb_whl_bnk_pernl_cust_lblt_stts_ws WHERE data_date = "${hivevar:load_dat}" AND cur_hold_amt<0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '全行个人客户财富统计表 当前持仓金额<0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'cur_hold_amt' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0002 t1
UNION ALL 
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'公共模型_t_rb_whl_bnk_pernl_cust_lblt_stts_ws表首次交易时间和最近一次交易时间勾稽校验' AS rule_name          -- 规则名称
   ,'首次交易时间为空，最近一次交易时间是否为空' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_rb_whl_bnk_pernl_cust_lblt_stts_ws' AS rule_table         -- 规则表名
   ,'财富信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_rb_whl_bnk_pernl_cust_lblt_stts_ws WHERE data_date = "${hivevar:load_dat}" AND frst_trans_time IS NULL AND lst_trans_time IS NOT NULL"' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '首次交易时间为空，最近一次交易时间不为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'frst_trans_time,lst_trans_time' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0003 t1
UNION ALL 
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'监管模型_sp_ft_fmbn_deal_info_a_客户类型非空校验' AS rule_name          -- 规则名称
   ,'富条监管交易流水表客户类型是否为空' AS rule_dscr          -- 规则描述
   ,'监管模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.sp_ft_fmbn_deal_info_a' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(1) AS cnt FROM std.sp_ft_fmbn_deal_info_a WHERE NVL(client_type, "") = ""' AS rule_content       --规则内容
   ,'<>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt <> 0 THEN '富条监管交易流水表客户类型为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt <> 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'client_type' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0004 t1
UNION ALL 
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'监管模型_sp_ft_fmbn_inpercl_ledger_a_每日利息收入准确性校验' AS rule_name          -- 规则名称
   ,'富条监管分户账表每日利息收入是否等于核心总账利息收入' AS rule_dscr          -- 规则描述
   ,'监管模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.sp_ft_fmbn_inpercl_ledger_a' AS rule_table         -- 规则表名
   ,'财务总分校验' AS check_type         --校验类型
   ,'双sql校验' AS rule_type          --规则类型
   ,'SELECT t1.accrue_interest_d-amount AS diff_int FROM( SELECT SUM(CAST(t01.accrue_interest_d AS DECIMAL(38, 8))) AS accrue_interest_d FROM std.sp_ft_fmbn_inpercl_ledger_a t01 WHERE lxkmbh IN ("50102011","50101521","50102098","80501005","50103015"))t1 LEFT JOIN( SELECT SUM(CASE WHEN t02.source_type NOT IN ("MT", "NT") THEN t02.amount * - 1 ELSE 0 END) AS amount FROM std.sp_sym_gl_post_f t02 WHERE post_date = REGEXP_REPLACE("${hivevar:load_dat}","-","") AND t02.gl_code IN ("50102011","50101521","50102098","50103015"))t2 ON 1=1' AS rule_content       --规则内容
   ,'<>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN diff_int<>0 THEN '富条监管分户账表每日利息收入不等于核心总账利息收入' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN diff_int<>0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'accrue_interest_d' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0005 t1
UNION ALL 
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'监管模型_fmbn_cl_loan_acct_贷款入账账号历史当前一致性校验' AS rule_name          -- 规则名称
   ,'富条监管贷款账户表贷款入账账号是否发生变更' AS rule_dscr          -- 规则描述
   ,'监管模型' AS rule_belong        -- 规则归属
   ,'iel' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'iel.fmbn_cl_loan_acct' AS rule_table         -- 规则表名
   ,'信贷核算信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(1) AS cnt FROM (SELECT t1.business_no,t1.dkrzzh FROM iel.fmbn_cl_loan_acct t1 WHERE data_date= "${hivevar:load_dat}") t1 INNER JOIN (SELECT t1.business_no ,t1.dkrzzh FROM iel.fmbn_cl_loan_acct t1 WHERE data_date = DATE_SUB("${hivevar:load_dat}",1)) t2 ON t1.business_no = t2.business_no WHERE NVL(t1.dkrzzh,"") <> NVL(t2.dkrzzh,"")' AS rule_content       --规则内容
   ,'<>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt <> 0 THEN '富条监管贷款账户表贷款入账账号发生变更' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt <> 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'dkrzzh' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0006 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'监管模型_sp_ft_fmbn_cl_loan_acct_a_贷款入账账号统一性校验' AS rule_name          -- 规则名称
   ,'富条监管贷款账户表分户账表分户账明细表贷款入账账号是否统一' AS rule_dscr          -- 规则描述
   ,'监管模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.sp_ft_fmbn_cl_loan_acct_a；std.sp_ft_fmbn_inpercl_ledger_a；std.sp_ft_fmbn_inpercl_ledger_dtl_a' AS rule_table         -- 规则表名
   ,'信贷核算信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(1) AS cnt  FROM (SELECT business_no,dkrzzh FROM std.sp_ft_fmbn_cl_loan_acct_a) t1 INNER JOIN (SELECT xdjjh,dkrzzh FROM std.sp_ft_fmbn_inpercl_ledger_a) t2 ON t1.business_no = t2.xdjjh INNER JOIN (SELECT xdjjh,dfzh FROM std.sp_ft_fmbn_inpercl_ledger_dtl_a WHERE jylx="借款") t3 ON t1.business_no = t3.xdjjh WHERE (NVL(t1.dkrzzh,"") <> NVL(t2.dkrzzh,"") OR NVL(t1.dkrzzh,"") <> NVL(t3.dfzh,""))' AS rule_content       --规则内容
   ,'<>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt <> 0 THEN '富条监管贷款账户表分户账表分户账明细表贷款入账账号不统一' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt <> 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'dkrzzh' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0007 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'监管模型_sp_ft_fmbn_cl_loan_acct_a_还款账号统一性校验' AS rule_name          -- 规则名称
   ,'富条监管贷款账户表分户账表还款账号是否统一' AS rule_dscr          -- 规则描述
   ,'监管模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.sp_ft_fmbn_cl_loan_acct_a；std.sp_ft_fmbn_inpercl_ledger_a' AS rule_table         -- 规则表名
   ,'信贷核算信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(1) AS cnt FROM (SELECT business_no,hkzh FROM std.sp_ft_fmbn_cl_loan_acct_a) t1 INNER JOIN (SELECT xdjjh,hkzh FROM std.sp_ft_fmbn_inpercl_ledger_a) t2 ON t1.business_no = t2.xdjjh WHERE NVL(t1.hkzh,"") <> NVL(t2.hkzh,"")' AS rule_content       --规则内容
   ,'<>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt <> 0 THEN '富条监管贷款账户表分户账表还款账号不统一' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt <> 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'hkzh' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0008 t1;


INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part7')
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
   ,'二代征信_icr_duebill表还款方式非空校验' AS rule_name          -- 规则名称
   ,'个人征信借据表还款方式paymenttype是否为空' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.icr_duebill' AS rule_table         -- 规则表名
   ,'信贷核算信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(duebillno) AS cnt FROM dp.icr_duebill  WHERE data_date = "${hivevar:load_dat}" AND TRIM(NVL(paymenttype,"")) = "" AND duebillno!="2022070715512801050400001181"' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '个人征信借据表还款方式paymenttype为空 ' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'paymenttype' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0009 t1
UNION ALL 
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_icr_duebill表非空校验' AS rule_name          -- 规则名称
   ,'个人征信借据表数量是否0' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.icr_duebill' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM dp.icr_duebill WHERE data_date = "${hivevar:load_dat}"' AS rule_content       --规则内容
   ,'=' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt = 0 THEN '个人征信借据表数量是0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0010 t1
UNION ALL 
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_icr_duebill表唯一性校验' AS rule_name          -- 规则名称
   ,'个人征信借据表duebillno业务主键是否重复' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.icr_duebill' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM (SELECT duebillno FROM dp.icr_duebill WHERE data_date ="${hivevar:load_dat}" AND duebillno NOT IN ("130320181108040156000200005876","130320181129020759004400000297","130320190612023114031200008729","130320190703060538037000010656") GROUP BY duebillno HAVING COUNT(duebillno)>1 )t' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '个人征信借据表主键重复' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0011 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_icr_duebill表异常值校验' AS rule_name          -- 规则名称
   ,'个人征信借据表businesssum是否小于0' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.icr_duebill' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM dp.icr_duebill WHERE data_date ="${hivevar:load_dat}" AND businesssum < 0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '个人征信借据表发生额businesssum小于0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'businesssum' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0012 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_icr_duebill表合同号非空校验' AS rule_name          -- 规则名称
   ,'个人征信借据表合同号contractno是否为空' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.icr_duebill' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM dp.icr_duebill WHERE data_date ="${hivevar:load_dat}" AND TRIM(NVL(contractno,"")) ="" AND REGEXP_REPLACE(releasedate ,"/","-") >= "2021-01-01"' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '个人征信借据表合同号contractno为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'contractno' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0013 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time                      -- 数据加载时间
   ,'二代征信_icr_duebill表证件号非空校验' AS rule_name          -- 规则名称
   ,'个人征信借据表证件号certno是否为空' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.icr_duebill' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM dp.icr_duebill WHERE data_date ="${hivevar:load_dat}" AND TRIM(NVL(certno,"")) =""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '个人征信借据表证件号certno为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'certno' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0014 t1
UNION ALL 
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_icr_duebill表借贷业务种类细分非空校验' AS rule_name          -- 规则名称
   ,'个人征信借据借贷业务种类细分businesstype是否为空' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.icr_duebill' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM dp.icr_duebill WHERE data_date ="${hivevar:load_dat}" AND TRIM(NVL(businesstype,"")) =""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '个人征信借据借贷业务种类细分businesstype为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'businesstype' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0015 t1
UNION ALL 
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_icr_duebill表还款频率非空校验' AS rule_name          -- 规则名称
   ,'个人征信还款频率paymentfreq是否为空' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.icr_duebill' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM dp.icr_duebill WHERE data_date ="${hivevar:load_dat}" AND TRIM(NVL(paymentfreq,"")) =""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '个人征信还款频率paymentfreq为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'paymentfreq' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0016 t1;


INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part7')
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
   ,'二代征信_icr_credit表唯一性校验' AS rule_name          -- 规则名称
   ,'个人征信授信信息表contractno业务主键是否重复' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.icr_credit' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM (SELECT contractno FROM dp.icr_credit WHERE data_date ="${hivevar:load_dat}" GROUP BY contractno HAVING COUNT(contractno)>1 )t' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '个人征信授信信息表contractno业务主键重复' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0017 t1
UNION ALL 
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_icr_credit表非空校验' AS rule_name          -- 规则名称
   ,'个人征信授信信息表数量是否0' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.icr_credit' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM dp.icr_credit WHERE data_date = "${hivevar:load_dat}"' AS rule_content       --规则内容
   ,'=' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt = 0 THEN '个人征信授信信息表数量是0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0018 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_icr_credit表客户号非空校验' AS rule_name          -- 规则名称
   ,'个人征信授信信息表客户号customerid是否为空' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.icr_credit' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM dp.icr_credit WHERE data_date ="${hivevar:load_dat}" AND TRIM(NVL(customerid,"")) =""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '个人征信授信信息表客户号customerid为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'customerid' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0019 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_icr_credit表额度状态与授信额度勾稽校验' AS rule_name          -- 规则名称
   ,'个人征信授信信息表当额度状态status有效时，授信额度creditsum是否为0' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.icr_credit' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM dp.icr_credit WHERE data_date ="${hivevar:load_dat}" AND status = "1" AND creditsum <= 0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '个人征信授信信息表当额度状态status有效时，授信额度creditsum为0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'creditsum' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0020 t1
-- UNION ALL
-- SELECT
--     from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
--    ,'二代征信_icr_credit表证件号非空校验' AS rule_name          -- 规则名称
--    ,'个人征信授信信息表证件号certid是否为空' AS rule_dscr          -- 规则描述
--    ,'征信模型' AS rule_belong        -- 规则归属
--    ,'dp' AS rule_db1           -- 规则库名1（主体）
--    ,'' AS rule_db2           -- 规则库名2
--    ,'' AS rule_db3           -- 规则库名3
--    ,'dp.icr_credit' AS rule_table         -- 规则表名
--    ,'征信信息校验' AS check_type         --校验类型
--    ,'单sql校验' AS rule_type          --规则类型
--    ,'SELECT COUNT(*) AS cnt FROM dp.icr_credit WHERE data_date ="${hivevar:load_dat}" AND TRIM(NVL(certid,"")) =""' AS rule_content       --规则内容
--    ,'>' AS contrast_type      --对比关系
--    ,'0' AS contrast_value     --对比值
--    ,'启动' AS rule_status        --规则状态
--    ,'高' AS rule_level         --规则等级
--    ,'强2' AS strong_weak        --强弱规则
--    , CASE WHEN cnt > 0 THEN '个人征信授信信息表证件号certid为空' ELSE '' END  AS alarm_content      --告警内容
--    ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
--    ,'' AS notice_type        --通知类型
--    ,'certid' AS related_fields     --涉及字段
--    ,'字段级' AS monitor_objects    --监控对象
--    ,'李丹妮' AS director           --负责人
-- FROM adm_opt.quality_monitor_report_dd_part7_temp_0021 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_icr_credit_lhdk表唯一性校验' AS rule_name          -- 规则名称
   ,'个人征信联合贷款授信信息表contractno业务主键是否重复' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.icr_credit_lhdk' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM (SELECT contractno,COUNT(1) FROM dp.icr_credit_lhdk WHERE data_date="${hivevar:load_dat}" AND contractno NOT IN("000CN201811300000151356","000CN201811300000083186","000CN201811300000134187","000CN201811300000189187","80101101640704022021112212400300874308")  GROUP BY contractno HAVING COUNT(1)>1 )t1 ' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '个人征信联合贷款授信信息表contractno业务主键重复' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0022 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_icr_credit_lhdk表非空校验' AS rule_name          -- 规则名称
   ,'个人征信联合贷款授信信息表数量是否0' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.icr_credit_lhdk' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM dp.icr_credit_lhdk WHERE data_date = "${hivevar:load_dat}"' AS rule_content       --规则内容
   ,'=' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt = 0 THEN '个人征信联合贷款授信信息表数量是0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0023 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_icr_credit_lhdk表证件号非空校验' AS rule_name          -- 规则名称
   ,'个人征信联合贷款授信息表证件号certid是否为空' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.icr_credit_lhdk' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(1) AS cnt FROM dp.icr_credit_lhdk WHERE data_date="${hivevar:load_dat}" AND TRIM(NVL(certid,""))=""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '个人征信联合贷款授信息表证件号certid为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'certid' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0024 t1
;


INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part7')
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
   ,'二代征信_icr_credit_lhdk表产品号非空校验' AS rule_name          -- 规则名称
   ,'个人征信联合贷款授信信息表产品号productno是否为空' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.icr_credit_lhdk' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(1) AS cnt from dp.icr_credit_lhdk where data_date="${hivevar:load_dat}" AND trim(nvl(productno,"")) = ""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '个人征信联合贷款授信信息表产品号productno为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'productno' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0025 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_icr_credit_lhdk表授信额度准确性校验' AS rule_name          -- 规则名称
   ,'个人征信联合贷款授信信息表当额度状态status有效时，授信额度creditsum是否为0' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.icr_credit_lhdk' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM dp.icr_credit_lhdk WHERE data_date ="${hivevar:load_dat}" AND status = "1" AND creditsum <= 0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '个人征信联合贷款授信信息表当额度状态status有效时，授信额度creditsum为0' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'creditsum' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0026 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_icr_backlist表唯一性校验' AS rule_name          -- 规则名称
   ,'个人征信还款流水信息表backno业务主键是否重复' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.icr_backlist' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM (SELECT backno FROM dp.icr_backlist WHERE data_date ="${hivevar:load_dat}" GROUP BY backno HAVING COUNT(backno)>1 )t' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '个人征信还款流水信息表backno业务主键重复' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0027 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_icr_backlist表非空校验' AS rule_name          -- 规则名称
   ,'个人征信还款流水信息表数量是否0' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.icr_backlist' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM dp.icr_backlist WHERE data_date = "${hivevar:load_dat}"' AS rule_content       --规则内容
   ,'=' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt = 0 THEN '个人征信还款流水信息表数量是0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0028 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_icr_backlist_special表唯一性校验' AS rule_name          -- 规则名称
   ,'个人征信特殊代偿还款流水信息表backno业务主键是否重复' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.icr_backlist_special' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt from (SELECT backno FROM dp.icr_backlist_special where data_date="${hivevar:load_dat}" group by backno having COUNT(backno)>1 )t' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '个人征信特殊代偿还款流水信息表backno业务主键重复' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0029 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_icr_indinfo表唯一性校验' AS rule_name          -- 规则名称
   ,'个人征信客户信息表customerid业务主键是否重复' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.icr_indinfo' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM (SELECT customerid FROM dp.icr_indinfo WHERE data_date ="${hivevar:load_dat}" GROUP BY customerid HAVING COUNT(customerid)>1 )t' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '个人征信客户信息表customerid业务主键重复' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0030 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_icr_indinfo表非空校验' AS rule_name          -- 规则名称
   ,'个人征信客户信息表表数量是否0' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.icr_indinfo' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM dp.icr_indinfo WHERE data_date = "${hivevar:load_dat}"' AS rule_content       --规则内容
   ,'=' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt = 0 THEN '个人征信客户信息表表数量是0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0031 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_icr_indinfo表证件号非空校验' AS rule_name          -- 规则名称
   ,'个人征信客户信息表证件号certno是否为空' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.icr_indinfo' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(1) AS cnt from dp.icr_indinfo t1 where t1.data_date="${hivevar:load_dat}" AND trim(nvl(t1.certno,"")) = "" AND EXISTS(SELECT 1 FROM  dp.icr_duebill t2 WHERE t2.data_date ="${hivevar:load_dat}" AND t1.customerid=t2.customerid) ' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '个人征信客户信息表证件号certno为空' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'certno' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0032 t1;

INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part7')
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
   ,'二代征信_icr_payplan表唯一性校验' AS rule_name          -- 规则名称
   ,'个人征信还款计划表借据号duebillno,期次号curterm业务主键是否重复' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.icr_payplan' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM (SELECT duebillno,curterm FROM dp.icr_payplan WHERE data_date ="${hivevar:load_dat}" GROUP BY duebillno,curterm HAVING COUNT(duebillno)>1 )t' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '个人征信还款计划表借据号duebillno,期次号curterm业务主键重复' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0033 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_icr_payplan表非空校验' AS rule_name          -- 规则名称
   ,'个人征信还款计划表表数量是否0' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.icr_payplan' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM dp.icr_payplan WHERE data_date = "${hivevar:load_dat}"' AS rule_content       --规则内容
   ,'=' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt = 0 THEN '个人征信还款计划表表数量是0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0034 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_icr_payplan表实还本金金额校验' AS rule_name          -- 规则名称
   ,'个人征信借据表(借据金额 -正常本金余额 - 逾期本金余额) 是否等于 还款计划实还本金余额' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.icr_payplan' AS rule_table         -- 规则表名
   ,'信贷核算信息校验' AS check_type         --校验类型
   ,'双sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(t1.duebillno) AS cnt FROM dp.icr_duebill t1  LEFT JOIN ( SELECT duebillno,SUM(actualpaycorp) actualpaycorp, SUM(paycorp) paycorp   FROM dp.icr_payplan  WHERE data_date= "${hivevar:load_dat}" GROUP BY duebillno ) t2  ON t1.duebillno = t2.duebillno WHERE t1.data_date ="${hivevar:load_dat}"  AND t1.businesssum<> t1.normalbalance + t1.overduebalance + NVL(t2.actualpaycorp,0)' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '个人征信借据表(借据金额 -正常本金余额 - 逾期本金余额) <> 还款计划实还本金余额'  ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'actualpaycorp' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0035 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_ecr_duebill表非空校验' AS rule_name          -- 规则名称
   ,'企业征信借据表数量是否0' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.ecr_duebill' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM dp.ecr_duebill WHERE data_date = "${hivevar:load_dat}"' AS rule_content       --规则内容
   ,'=' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt = 0 THEN '企业征信借据表数量是0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0036 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_ecr_duebill表唯一性校验' AS rule_name          -- 规则名称
   ,'企业征信借据表duebillno业务主键是否重复' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.ecr_duebill' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt from (SELECT duebillno FROM dp.ecr_duebill where data_date="${hivevar:load_dat}" group by duebillno having COUNT(duebillno)>1 )t' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '企业征信借据表duebillno业务主键重复' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0037 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_ecr_duebill表还款方式非空校验' AS rule_name          -- 规则名称
   ,'企业征信借据表还款方式paymenttype是否为空 ' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.ecr_duebill' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(duebillno)  AS cnt FROM dp.ecr_duebill  WHERE data_date = "${hivevar:load_dat}" AND productno NOT IN ("2052", "2051") AND trim(nvl(paymenttype,"")) = ""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '企业征信借据表还款方式paymenttype为空 ' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'paymenttype' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0038 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_ecr_duebill表异常值校验' AS rule_name          -- 规则名称
   ,'企业征信借据表businesssum是否小于0' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.ecr_duebill' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM dp.ecr_duebill WHERE data_date ="${hivevar:load_dat}" AND businesssum < 0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '企业征信借据表businesssum小于0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'businesssum' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0039 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_ecr_duebill表合同号非空校验' AS rule_name          -- 规则名称
   ,'企业征信借据表合同号contractno是否为空' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.ecr_duebill' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM dp.ecr_duebill WHERE data_date ="${hivevar:load_dat}" AND productno NOT IN ("2052", "2051") AND TRIM(NVL(contractno,"")) ="" AND REGEXP_REPLACE(releasedate ,"/","-") >= "2021-01-01"' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '企业征信借据表合同号contractno为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'contractno' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0040 t1
;

INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part7')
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
   ,'二代征信_ecr_duebill表证件号非空校验' AS rule_name          -- 规则名称
   ,'企业征信借据表证件号certno是否为空' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.ecr_duebill' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM dp.ecr_duebill WHERE data_date ="${hivevar:load_dat}" AND TRIM(NVL(certno,"")) =""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '企业征信借据表证件号certno为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'certno' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0041 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_ecr_duebill表借贷业务种类细分非空校验' AS rule_name          -- 规则名称
   ,'企业征信借据借贷业务种类细分businesstype是否为空' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.ecr_duebill' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM dp.ecr_duebill WHERE data_date ="${hivevar:load_dat}" AND TRIM(NVL(businesstype,"")) =""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '企业征信借据借贷业务种类细分businesstype为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'businesstype' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0042 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_ecr_duebill表还款频率非空校验' AS rule_name          -- 规则名称
   ,'企业征信还款频率paymentfreq是否为空' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.ecr_duebill' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM dp.ecr_duebill WHERE data_date ="${hivevar:load_dat}" AND productno NOT IN ("2052", "2051") AND TRIM(NVL(paymentfreq,"")) =""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '企业征信还款频率paymentfreq为空' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'paymentfreq' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0043 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_ecr_credit表非空校验' AS rule_name          -- 规则名称
   ,'企业征信授信信息表数量是否0' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.ecr_credit' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM dp.ecr_credit WHERE data_date = "${hivevar:load_dat}"' AS rule_content       --规则内容
   ,'=' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt = 0 THEN '企业征信授信信息表数量是0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0044 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_ecr_credit表唯一性校验' AS rule_name          -- 规则名称
   ,'企业征信授信信息表contractno业务主键是否重复' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.ecr_credit' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM (SELECT contractno FROM dp.ecr_credit WHERE data_date ="${hivevar:load_dat}" GROUP BY contractno HAVING COUNT(contractno)>1 )t' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '企业征信授信信息表contractno业务主键重复' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'contractno' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0045 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_ecr_credit表客户号非空校验' AS rule_name          -- 规则名称
   ,'企业征信授信信息表客户号customerid是否为空' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.ecr_credit' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM dp.ecr_credit WHERE data_date ="${hivevar:load_dat}" AND TRIM(NVL(customerid,"")) =""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '企业征信授信信息表客户号customerid为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'customerid' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0046 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_ecr_credit表授信额度准确性校验' AS rule_name          -- 规则名称
   ,'企业征信授信信息表当额度状态status有效时，授信额度creditsum是否为0' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.ecr_credit' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM dp.ecr_credit WHERE data_date ="${hivevar:load_dat}" AND status = "1" AND creditsum <= 0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '企业征信授信信息表当额度状态status有效时，授信额度creditsum为0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'creditsum' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0047 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_ecr_credit表证件号非空校验' AS rule_name          -- 规则名称
   ,'企业征信授信信息表证件号certno是否为空' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.ecr_credit' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM dp.ecr_credit WHERE data_date ="${hivevar:load_dat}" AND TRIM(NVL(certno,"")) =""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '企业征信授信信息表证件号certid为空' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'certid' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0048 t1
;

INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part7')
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
   ,'二代征信_ecr_backlist表唯一性校验' AS rule_name          -- 规则名称
   ,'企业征信还款流水信息表backno业务主键是否重复' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.ecr_backlist' AS rule_table         -- 规则表名
   ,'' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM (SELECT backno FROM dp.ecr_backlist WHERE data_date ="${hivevar:load_dat}" GROUP BY backno HAVING COUNT(backno)>1 )t' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '企业征信还款流水信息表backno业务主键重复' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0049 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_ecr_backlist表非空校验' AS rule_name          -- 规则名称
   ,'企业征信还款流水信息表数量是否0' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.ecr_backlist' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM dp.ecr_backlist WHERE data_date = "${hivevar:load_dat}"' AS rule_content       --规则内容
   ,'=' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt = 0 THEN '企业征信还款流水信息表数量是0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0050 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_ecr_entinfo表唯一性校验' AS rule_name          -- 规则名称
   ,'企业征信客户信息表customerid业务主键是否重复' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.ecr_entinfo' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM (SELECT customerid FROM dp.ecr_entinfo WHERE data_date ="${hivevar:load_dat}" GROUP BY customerid HAVING COUNT(customerid)>1 )t' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '企业征信客户信息表customerid业务主键重复' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0051 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_ecr_entinfo表非空校验' AS rule_name          -- 规则名称
   ,'企业征信客户信息表数量是否0' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.ecr_entinfo' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM dp.ecr_entinfo WHERE data_date = "${hivevar:load_dat}"' AS rule_content       --规则内容
   ,'=' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt = 0 THEN '企业征信客户信息表数量是0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0052 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_ecr_entinfo表证件号非空校验' AS rule_name          -- 规则名称
   ,'企业征信客户信息表证件号certno是否为空' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.ecr_entinfo' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(1) AS cnt from dp.ecr_entinfo where data_date="${hivevar:load_dat}" AND trim(nvl(certno,"")) = ""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '企业征信客户信息表证件号certno为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'certno' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0053 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_ecr_entrelative表唯一性校验' AS rule_name          -- 规则名称
   ,'企业征信企业关联信息表客户号customerid,关联类型relationtype,关联人员证件号mmbidnum联合业务主键是否为空' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.ecr_entrelative' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt from (SELECT customerid,relationtype,mmbidnum,invratio FROM dp.ecr_entrelative where data_date="${hivevar:load_dat}" AND customerid not in ("3008001066340856" ,"3008001120291749","3008001129932672","3008002107103261") group by customerid,relationtype,mmbidnum,invratio having COUNT(customerid)>1 )t' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '企业征信企业关联信息表客户号customerid,关联类型relationtype,关联人员证件号mmbidnum联合业务主键为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0054 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_ecr_entrelative表非空校验' AS rule_name          -- 规则名称
   ,'企业征信企业关联信息表数量是否0' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.ecr_entrelative' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM dp.ecr_entrelative WHERE data_date = "${hivevar:load_dat}"' AS rule_content       --规则内容
   ,'=' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt = 0 THEN '企业征信企业关联信息表数量是0' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0055 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_ecr_entrelative表关联人员证件类型异常值校验' AS rule_name          -- 规则名称
   ,'企业征信企业关联信息表关联人员证件类型mmbidtype是否存在新增码值' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'ecr_entrelative' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM dp.ecr_entrelative WHERE data_date ="${hivevar:load_dat}" AND mmbidtype NOT IN ("1","2","5","6","8","9","10","20","30","A","B","C","X")' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '企业征信企业关联信息表关联人员证件类型mmbidtype存在新增码值' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'mmbidtype' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0056 t1
;

INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part7')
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
   ,'二代征信_ecr_mortgapledge表唯一性校验' AS rule_name          -- 规则名称
   ,'企业征信抵质押信息表抵质押合同流水号guarantycontractno,抵押物唯一识别号guarantyid,业务流水号objectno联合业务主键是否为空' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.ecr_mortgapledge' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt from (SELECT guarantycontractno,guarantyid,objectno, COUNT(guarantycontractno)  FROM dp.ecr_mortgapledge WHERE data_date = "${hivevar:load_dat}" GROUP BY guarantycontractno,guarantyid,objectno HAVING COUNT(guarantycontractno) > 1 )t' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '企业征信抵质押信息表抵质押合同流水号guarantycontractno,抵押物唯一识别号guarantyid,业务流水号objectno联合业务主键为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0057 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_ecr_mortgapledge表非空校验' AS rule_name          -- 规则名称
   ,'企业征信抵质押信息表表数量是否0' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.ecr_mortgapledge' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM dp.ecr_mortgapledge WHERE data_date = "${hivevar:load_dat}"' AS rule_content       --规则内容
   ,'=' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt = 0 THEN '企业征信抵质押信息表表数量是0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0058 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_ecr_mortgapledge表评估机构类型非空校验' AS rule_name          -- 规则名称
   ,'企业征信抵质押信息表评估机构类型assessorgtype是否为空' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.ecr_mortgapledge' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT   COUNT(guarantycontractno) AS cnt  FROM dp.ecr_mortgapledge  WHERE data_date = "${hivevar:load_dat}"  AND TRIM(NVL(assessorgtype,"")) = "" AND TRIM(NVL(guarantyid,"")) <> ""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '企业征信抵质押信息表评估机构类型assessorgtype为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'assessorgtype' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0059 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_ecr_mortgapledge表业务关联类型非空校验' AS rule_name          -- 规则名称
   ,'企业征信抵质押信息表业务关联类型objecttype是否为空' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.ecr_mortgapledge' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT   COUNT(guarantycontractno) AS cnt FROM dp.ecr_mortgapledge  WHERE data_date = "${hivevar:load_dat}"  AND TRIM(NVL(objecttype,"")) = ""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '企业征信抵质押信息表业务关联类型objecttype为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'objecttype' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0060 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_ecr_responsible表唯一性校验' AS rule_name          -- 规则名称
   ,'企业征信相关还款责任人表保证合同编号guarantyno主键是否重复' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.ecr_responsible' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt from (SELECT guarantyno FROM dp.ecr_responsible where data_date="${hivevar:load_dat}" group by guarantyno having COUNT(guarantyno)>1 )t' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '企业征信相关还款责任人表保证合同编号guarantyno主键重复' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0061 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_ecr_responsible表非空校验' AS rule_name          -- 规则名称
   ,'企业征信相关还款责任人表表数量是否0' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.ecr_responsible' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM dp.ecr_responsible WHERE data_date = "${hivevar:load_dat}"' AS rule_content       --规则内容
   ,'=' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt = 0 THEN '企业征信相关还款责任人表表数量是0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0062 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_ecr_responsible表担保责任人身份标识号码非空校验' AS rule_name          -- 规则名称
   ,'企业征信相关还款责任人表担保责任人身份标识号码certno是否为空' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.ecr_responsible' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT   COUNT(guarantyno) AS cnt  FROM dp.ecr_responsible  WHERE data_date = "${hivevar:load_dat}"  AND TRIM(NVL(certno,"")) = ""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '企业征信相关还款责任人表担保责任人身份标识号码certno为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'certno' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0063 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_ecr_payplan表唯一性校验' AS rule_name          -- 规则名称
   ,'企业征信还款计划表借据号duebillno，当前期次curterm联合主键是否重复' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.ecr_payplan' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM (SELECT duebillno,curterm FROM dp.ecr_payplan WHERE data_date ="${hivevar:load_dat}" GROUP BY duebillno,curterm HAVING COUNT(duebillno)>1 )t' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '企业征信还款计划表借据号duebillno，当前期次curterm联合主键重复' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0064 t1
;

INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part7')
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
   ,'二代征信_ecr_payplan表非空校验' AS rule_name          -- 规则名称
   ,'企业征信还款计划表表数量是否0' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.ecr_payplan' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM dp.ecr_payplan WHERE data_date = "${hivevar:load_dat}"' AS rule_content       --规则内容
   ,'=' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt = 0 THEN '企业征信还款计划表表数量是0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0065 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_ecr_payplan表实还本金金额校验' AS rule_name          -- 规则名称
   ,'企业征信借据表(借据金额 -正常本金余额 - 逾期本金余额) 是否等于 还款计划实还本金余额' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.ecr_payplan' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'双sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(t1.duebillno) AS cnt FROM dp.ecr_duebill t1  LEFT JOIN ( SELECT duebillno,SUM(actualpaycorp) actualpaycorp, SUM(paycorp) paycorp   FROM dp.ecr_payplan  WHERE data_date= "${hivevar:load_dat}" GROUP BY duebillno ) t2  ON t1.duebillno = t2.duebillno WHERE t1.data_date ="${hivevar:load_dat}" AND t1.productno NOT IN ("2051","2052") AND t1.businesssum<> t1.normalbalance + t1.overduebalance + NVL(t2.actualpaycorp,0)' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '企业征信借据表(借据金额 -正常本金余额 - 逾期本金余额) <> 还款计划实还本金余额' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'actualpaycorp' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0066 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time                      -- 数据加载时间
   ,'百行征信_icr_payplan_xfx_baihang表唯一性校验' AS rule_name          -- 规则名称
   ,'百行征信还款计划表贷款业务号accountno,应还日期paydate联合主键是否重复' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'iel' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'iel.icr_payplan_xfx_baihang' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(accountno) AS cnt FROM iel.icr_payplan_xfx_baihang WHERE data_date = "${hivevar:load_dat}" GROUP BY accountno,paydate HAVING COUNT(accountno) > 1' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '百行征信还款计划表贷款业务号accountno,应还日期paydate联合主键重复' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0067 t1
UNION ALL 
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'百行征信_icr_payplan_xfx_baihang表非空校验' AS rule_name          -- 规则名称
   ,'百行征信还款计划表数量是否0' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'iel' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'iel.icr_payplan_xfx_baihang' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM iel.icr_payplan_xfx_baihang WHERE data_date = "${hivevar:load_dat}"' AS rule_content       --规则内容
   ,'=' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt = 0 THEN '百行征信还款计划表数量为0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0068 t1
UNION ALL 
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'百行征信_icr_backlist_xfx_baihang表唯一性校验' AS rule_name          -- 规则名称
   ,'百行征信还款流水表贷款业务号accountno,还款流水号serialcontractno联合主键是否重复' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'iel' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'iel.icr_backlist_xfx_baihang' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(accountno) AS cnt FROM iel.icr_backlist_xfx_baihang WHERE data_date = "${hivevar:load_dat}" GROUP BY accountno,serialcontractno HAVING COUNT(accountno) > 1' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '百行征信还款流水表贷款业务号accountno,还款流水号serialcontractno联合主键重复' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0069 t1
UNION ALL 
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'百行征信_icr_backlist_xfx_baihang表非空校验' AS rule_name          -- 规则名称
   ,'百行征信还款流水表数量是否0' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'iel' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'iel.icr_backlist_xfx_baihang' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM iel.icr_backlist_xfx_baihang WHERE data_date = "${hivevar:load_dat}"' AS rule_content       --规则内容"
   ,'=' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt = 0 THEN '百行征信还款流水表数量是0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0070 t1
UNION ALL 
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'百行征信_icr_duebill_xfx_baihang表唯一性校验' AS rule_name          -- 规则名称
   ,'百行征信借据表贷款业务号accountno主键是否重复' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'iel' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'iel.icr_duebill_xfx_baihang' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(accountno) AS cnt FROM iel.icr_duebill_xfx_baihang WHERE data_date = "${hivevar:load_dat}" GROUP BY accountno  HAVING COUNT(accountno) > 1' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '百行征信借据表贷款业务号accountno主键 重复' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0071 t1
UNION ALL 
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'百行征信_icr_duebill_xfx_baihang表非空校验' AS rule_name          -- 规则名称
   ,'百行征信借据表数量是否0' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'iel' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'iel.icr_duebill_xfx_baihang' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM iel.icr_duebill_xfx_baihang WHERE data_date = "${hivevar:load_dat}"' AS rule_content       --规则内容"
   ,'=' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt = 0 THEN '百行征信借据表数量是0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0072 t1
;

INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part7')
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
   ,'百行征信_icr_indinfo_xfx_baihang表唯一性校验' AS rule_name          -- 规则名称
   ,'百行征信客户信息表客户号customerid主键是否重复' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'iel' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'iel.icr_indinfo_xfx_baihang' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(customerid) AS cnt FROM iel.icr_indinfo_xfx_baihang WHERE data_date = "${hivevar:load_dat}" GROUP BY customerid  HAVING COUNT(customerid) > 1' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '百行征信客户信息表客户号customerid主键 重复' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0073 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'百行征信_icr_indinfo_xfx_baihang表非空校验' AS rule_name          -- 规则名称
   ,'百行征信客户信息表数量是否0' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'iel' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'iel.icr_indinfo_xfx_baihang' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM iel.icr_indinfo_xfx_baihang WHERE data_date = "${hivevar:load_dat}"' AS rule_content       --规则内容"
   ,'=' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt = 0 THEN '百行征信客户信息表数量是0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0074 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'百行征信_icr_indinfo_xfx_baihang表证件号非空校验' AS rule_name          -- 规则名称
   ,'百行征信客户信息表证件号certid是否为空' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'iel' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'iel.icr_indinfo_xfx_baihang' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(customerid) AS cnt FROM iel.icr_indinfo_xfx_baihang WHERE data_date = "${hivevar:load_dat}" AND trim(nvl(certid,"")) = ""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '百行征信客户信息表证件号certid为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'certid' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0075 t1
UNION ALL 
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'百行征信_icr_spec_xfx_baihang表非空校验' AS rule_name          -- 规则名称
   ,'百行征信借据特殊信息表数量是否0' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'iel' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'iel.icr_spec_xfx_baihang' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM iel.icr_spec_xfx_baihang WHERE data_date = "${hivevar:load_dat}"' AS rule_content       --规则内容"
   ,'=' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt = 0 THEN '百行征信借据特殊信息表数量是0'  ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0076 t1
UNION ALL 
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'百行征信_icr_spec_xfx_baihang表唯一性校验' AS rule_name          -- 规则名称
   ,'百行征信借据特殊信息表贷款业务号accountno主键是否重复' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'iel' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'iel.icr_spec_xfx_baihang' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM (SELECT accountno,COUNT(accountno)  FROM iel.icr_spec_xfx_baihang WHERE data_date = "${hivevar:load_dat}" GROUP BY accountno HAVING COUNT(accountno) > 1)t1' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '百行征信借据特殊信息表贷款业务号accountno主键重复' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0077 t1
UNION ALL 
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'企业借据信息表_dp_ecr_duebill状态与余额勾稽校验(结清)' AS rule_name          -- 规则名称
   ,'企业借据信息表状态为结清，本金正常余额或本金逾期余额是否>0' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.ecr_duebill' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM  dp.ecr_duebill   WHERE data_date ="${hivevar:load_dat}" AND status="21" AND (normalbalance>0 OR overduebalance>0)' AS rule_content       --规则内容"
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '企业借据信息表状态为结清，本金正常余额或本金逾期余额大于0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'normalbalance,overduebalance' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0078 t1
UNION ALL 
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_icr_duebill表状态与余额勾稽校验(结清)' AS rule_name          -- 规则名称
   ,'二代征信借据表状态为结清，正常余额或逾期余额是否>0' AS rule_dscr          -- 规则描述
   ,'征信模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.icr_duebill' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM  dp.icr_duebill   WHERE data_date ="${hivevar:load_dat}" AND status="01" AND (normalbalance>0 OR overduebalance>0)' AS rule_content       --规则内容"
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '二代征信借据表状态为结清，正常余额或逾期余额大于0' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'normalbalance,overduebalance' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0079 t1
UNION ALL
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'监管模型_sp_ft_fmbn_cl_loan_acct_a_贷款投向行业校验' AS rule_name          -- 规则名称
   ,'富条监管贷款账户表贷款所投向行业是否为空' AS rule_dscr          -- 规则描述
   ,'监管模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.sp_ft_fmbn_cl_loan_acct_a' AS rule_table         -- 规则表名
   ,'信贷核算信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.sp_ft_fmbn_cl_loan_acct_a WHERE NVL(industry_code,"")=""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '富条监管贷款账户表贷款所投向行业为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'industry_code' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0080 t1
;

INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part7')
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
   ,'监管模型_sp_ft_fmbn_client_corp_a_企业规模校验' AS rule_name          -- 规则名称
   ,'富条监管企业客户表企业规模是否为空' AS rule_dscr          -- 规则描述
   ,'监管模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.sp_ft_fmbn_client_corp_a' AS rule_table         -- 规则表名
   ,'信贷核算信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.sp_ft_fmbn_client_corp_a tt WHERE NVL(tt.corp_size,"")="" AND tt.client_no NOT IN(SELECT t1.core_no FROM std.sp_pluton_coeus_wd_cust_enterprise_f t1 LEFT JOIN std.sp_pluton_zeus_member_info_cache_f t2 ON t1.cust_no=t2.borrower_id WHERE t2.borrower_id IS NULL)' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   ,(CASE WHEN cnt > 0 THEN '富条监管企业客户表企业规模为空' ELSE '' END) AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'corp_size' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0081 t1
UNION ALL 
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'重庆民政局查询名单请求表非空校验' AS rule_name          -- 规则名称
   ,'重庆民政局查询名单请求表是否为空' AS rule_dscr          -- 规则描述
   ,'贴源' AS rule_belong        -- 规则归属
   ,'dataops' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dataops.external_hbase_record' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(tb_name) FROM dataops.external_hbase_record WHERE load_date = "${hivevar:load_dat}" AND tb_name = "cqmzj"' AS rule_content       --规则内容
   ,'=' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   ,(CASE WHEN cnt = 0 THEN '重庆民政局查询名单请求表数据为空' ELSE '' END) AS alarm_content      --告警内容
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0082 t1
UNION ALL 
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_icr_credit_授信额度失效缺失校验' AS rule_name          -- 规则名称
   ,'个人授信额度到期日是否为空' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'dp' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.icr_credit' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(contracto) AS cnt FROM dp.icr_credit WHERE data_date = "${hivevar:load_dat}" AND TRIM(NVL(expiredate ,"")) = "" --到期为空 AND status = "1" --有效 ' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   ,(CASE WHEN cnt > 0 THEN '个人征信授信到期日等额度信息为空，但状态为有效' ELSE '' END) AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'status,expiredate' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0083 t1
UNION ALL 
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_ecr_credit_授信额度失效缺失校验' AS rule_name          -- 规则名称
   ,'企业授信额度到期日是否为空	' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'ecr' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.ecr_credit' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(contracto) AS cnt FROM dp.ecr_credit WHERE data_date = "${hivevar:load_dat}" AND TRIM(NVL(expiredate ,"")) = "" --到期为空 AND status = "1" --有效 ' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   ,(CASE WHEN cnt > 0 THEN '企业征信授信到期日等额度信息为空，但状态为有效' ELSE '' END) AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'status,expiredate' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0084 t1
UNION ALL 
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_icr_credit_lhdk_授信用户名称校验' AS rule_name          -- 规则名称
   ,'个人征信联合贷款授信信息用户名名称是否为空		' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'icr' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.icr_credit_lhdk' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(contractno) AS cnt FROM dp.icr_credit_lhdk WHERE data_date = "${hivevar:load_dat}" AND releasedate >="2024/01/01" AND TRIM(NVL(name ,"")) = ""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   ,(CASE WHEN cnt > 0 THEN '个人征信联合贷款授信信息用户名称为空' ELSE '' END) AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'name' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0085 t1
UNION ALL 
SELECT
    FROM_UNIXTIME(UNIX_TIMESTAMP()) AS load_time          -- 数据加载时间
   ,'二代征信_icr_backlist_当日还款当日冲销校验' AS rule_name          -- 规则名称
   ,'个人征信还款流水是否入数当日还款当日冲销流水		' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'icr' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'dp.icr_backlist' AS rule_table         -- 规则表名
   ,'征信信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(t2.duebillno) AS cnt FROM (SELECT t1.reverse_date , t2.repay_date,t3.ious_id , t1.loan_bill_id,t2.repay_amt FROM std.sp_pluton_zeus_acct_offset_reverse_bill_f t1 JOIN std.sp_pluton_zeus_acct_repay_bill_4_l_f t2 ON t1.offset_bill_id = t2.repay_bill_id JOIN cdm.t_ag_bt_acct_loan_bill t3 ON t2.loan_bill_id = t3.loan_bill_id WHERE t1.data_date = "${hivevar:load_dat}" AND t1.reverse_date = "${hivevar:load_dat}" AND t1.reverse_date = t2.repay_date	) t1 JOIN dp.icr_backlist t2 ON t1.ious_id = t2.duebillno AND t2.data_date = "${hivevar:load_dat}" WHERE t2.actualpaydate = REGEXP_REPLACE("${hivevar:load_dat}" ,"-","/")' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   ,(CASE WHEN cnt > 0 THEN '个人征信还款流水出现当日还款当日冲销数据' ELSE '' END) AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part7_temp_0086 t1
;
-- 输出加工完成事件
INSERT OVERWRITE DIRECTORY '/user/etl/ctl/smart/adm_opt/quality/OK/${hivevar:load_dat}/quality_monitor_report_dd_part7' SELECT '';



