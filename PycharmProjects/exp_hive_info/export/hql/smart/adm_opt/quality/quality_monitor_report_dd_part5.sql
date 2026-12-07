-- 目 标 表:
--           [adm_opt.quality_monitor_report_dd][质量监控报表]
-- 源 表 名:
--           [cdm.t_ag_quota_apply_result_wd][授信宽表]
--           [cdm.t_ag_loan_apply_result_wd][用信宽表]
--           [cdm.t_ag_product_info_wd][产品表]
--           [cdm.t_parm_pd_info_mpg][参数_产品表]
--           [cdm.t_rb_cust_acct_info_wd][客户存款账户明细表]
--           [std.st_dis_buy_info][理财产品_买入信息]
--           [std.st_dis_sell_info][理财产品_卖出信息]
--           [std.sp_sym_gl_post_f][总帐流水表]
--           [edw.dwd_agt_rb_save_acct_dd][存款账户表]
--           [edw.dwd_agt_cd_card_info_dd][卡信息表]
-- 源表码值：
-- 加载策略: [01] (注,00:其他 01:覆盖,02:更新,03:追加,04:拉链)
-- 保留策略：30天 (1天,5天,10天,1月,3月,6月,12月,18月,24月)
-- 运行周期: [1] (注, 1:天,2:星期,3:旬,4:月,5:季,6:半年,7:年，00:其他)
-- 脚本功能: 源表数据抽数加工至目标表
-- 创建时间: 2023-11-15
-- 保障时间: [07:30][08:30][][]
-- 行内负责人: 李丹妮
-- 文 件 名: quality_monitor_report_dd_part5.sql
-- 作    者: linjilu
-- 需 求 方: 模型
-- 修改记录:
-- 20231123 规范校验类型,用信表验证手机号的规则排除e保函
-- 20231226 授信时间用信时间校验2022-01-1之后的数据
-- 20240304  删除授信用信对应的非空校验,改为强校验,添加两条唯一校验
-- 20240620 sunliubo 公共模型_t_parm_pd_info_mpg合作模式准确性校验 增加码值映射
-- 20240830 sunliubo 公共模型_t_ag_quota_apply_result_wd证件号非空校验，排除电子保函产品的场景070401
-- 20240923 chenxiwang 1、公共模型_t_ag_quota_apply_result_wd客户名称非空校验、公共模型_t_ag_quota_apply_result_wd手机号非空校验、公共模型_t_ag_quota_apply_result_wd证件号非空校验 规则剔除 金城银行-金企贷-经营 产品
-- 2、公共模型_t_ag_loan_apply_result_wd手机号非空校验、公共模型_t_ag_quota_apply_result_wd企业客户证件号准确性校验 规则剔除极速保产品
-- ----------------------------------------------------------------------------







-- 清空
ALTER TABLE adm_opt.quality_monitor_report_dd DROP IF EXISTS PARTITION(data_date = '${hivevar:load_dat}',partition_flag='part5');
ALTER TABLE adm_opt.quality_monitor_report_dd ADD IF NOT EXISTS PARTITION(data_date = '${hivevar:load_dat}',partition_flag='part5');


-- 公共模型_t_ag_quota_apply_result_wd表唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0001;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0001 AS
SELECT COUNT(*) AS cnt FROM (SELECT apply_no,scene,COUNT(*) AS cnt FROM cdm.t_ag_quota_apply_result_wd WHERE data_date = '${hivevar:load_dat}' GROUP BY apply_no,scene HAVING COUNT(*)>1)t1
;

-- 公共模型_edw.dwd_agt_rb_save_acct_dd 唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0002;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0002 AS
SELECT COUNT(*) AS cnt FROM (SELECT account_key,COUNT(1) AS cnt FROM edw.dwd_agt_rb_save_acct_dd WHERE data_date = '${hivevar:load_dat}' GROUP BY account_key HAVING COUNT(*)>1 )t1
;

-- 公共模型_t_ag_quota_apply_result_wd证件号非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0003;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0003 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_quota_apply_result_wd WHERE data_date = '${hivevar:load_dat}' AND rule_result = '通过' AND TRIM(NVL(cust_crtf_no,''))='' AND apply_chnl_no <> '2051' AND TRIM(NVL(scene,'')) <> '070401' AND product_no != '8010110259'
;

-- 公共模型_t_ag_quota_apply_result_wd企业客户证件号准确性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0004;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0004 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_quota_apply_result_wd WHERE data_date = '${hivevar:load_dat}'  AND cust_type='企业' AND rule_result = '通过' AND cust_crtf_no NOT LIKE '9%' AND product_no != '8010110239'
;

-- 公共模型_t_ag_quota_apply_result_wd个人客户证件号准确性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0005;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0005 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_quota_apply_result_wd WHERE data_date = '${hivevar:load_dat}'  AND cust_type='个人' AND rule_result = '通过' AND NOT(LENGTH(cust_crtf_no)=15 OR LENGTH(cust_crtf_no)=18) 
;

-- 公共模型_t_ag_quota_apply_result_wd手机号非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0006;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0006 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_quota_apply_result_wd 
WHERE data_date = '${hivevar:load_dat}' AND product_no NOT IN('8010110229','8010110083','8010110259') AND rule_result = '通过' AND  scene<>'070401' AND TRIM(NVL(mobile,''))=''
;

-- 公共模型_t_ag_quota_apply_result_wd客户名称非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0007;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0007 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_quota_apply_result_wd WHERE data_date = '${hivevar:load_dat}'  AND rule_result = '通过' AND  scene<>'070401'  AND TRIM(NVL(user_name,''))='' AND product_no != "8010110259"
;

-- 公共模型_t_ag_quota_apply_result_wd授信结果枚举值准确性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0008;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0008 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_quota_apply_result_wd WHERE data_date = '${hivevar:load_dat}'  AND rule_result NOT IN ('通过','拒绝','审核中','取消','废弃') 
;

-- 公共模型_t_ag_quota_apply_result_wd授信申请时间与用信申请时间勾稽校验   
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0009;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0009 AS
SELECT COUNT(*) AS cnt FROM 
(SELECT apply_no,SUBSTR(apply_dt,1,10) apply_dt FROM cdm.t_ag_quota_apply_result_wd WHERE data_date = '${hivevar:load_dat}' AND  rule_result = '通过' AND  scene<>'070401' AND apply_dt>='2022-01-01')t1
JOIN 
(SELECT credit_apply_id,SUBSTR(apply_dt,1,10) apply_dt FROM cdm.t_ag_loan_apply_result_wd WHERE data_date = '${hivevar:load_dat}')t2 ON t1.apply_no=credit_apply_id
WHERE t1.apply_dt>t2.apply_dt
;

-- 公共模型_t_ag_loan_apply_result_wd表唯一性校验  
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0010;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0010 AS
SELECT COUNT(*) AS cnt FROM (SELECT loan_serial_no,scene,COUNT(*) FROM cdm.t_ag_loan_apply_result_wd WHERE data_date = '${hivevar:load_dat}' GROUP BY loan_serial_no,scene HAVING COUNT(*)>1)t1
;
-- 公共模型_edw.dwd_agt_cd_card_info_dd 唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0011;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0011 AS
SELECT COUNT(*) AS cnt FROM (SELECT card_no,COUNT(1) AS cnt FROM edw.dwd_agt_cd_card_info_dd WHERE data_date = '${hivevar:load_dat}' GROUP BY card_no HAVING COUNT(1)>1)t1  
;

-- 公共模型_t_ag_loan_apply_result_wd用信结果枚举值准确性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0012;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0012 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_loan_apply_result_wd WHERE data_date = '${hivevar:load_dat}'  AND rule_result NOT IN ('通过','拒绝','审核中','取消','废弃') 
;

-- 公共模型_t_ag_loan_apply_result_wd证件号非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0013;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0013 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_loan_apply_result_wd WHERE data_date = '${hivevar:load_dat}'  AND TRIM(NVL(cust_crtf_no,''))='' AND rule_result = '通过'
;

-- 公共模型_t_ag_loan_apply_result_wd企业客户证件号准确性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0014;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0014 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_loan_apply_result_wd WHERE data_date = '${hivevar:load_dat}'  AND cust_type='企业' AND rule_result = '通过' AND cust_crtf_no NOT LIKE '9%' 
;

-- 公共模型_t_ag_loan_apply_result_wd个人客户证件号准确性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0015;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0015 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_loan_apply_result_wd WHERE data_date = '${hivevar:load_dat}'  AND cust_type='个人' AND rule_result = '通过' AND NOT(LENGTH(cust_crtf_no)=15 OR LENGTH(cust_crtf_no)=18) 
;

-- 公共模型_t_ag_loan_apply_result_wd手机号非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0016;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0016 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_loan_apply_result_wd WHERE data_date = '${hivevar:load_dat}' AND product_no NOT IN('8010110229','8010110239')  AND rule_result = '通过'  AND TRIM(NVL(mobile,''))=''
;

-- 公共模型_t_ag_loan_apply_result_wd客户名称非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0017;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0017 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_loan_apply_result_wd WHERE data_date = '${hivevar:load_dat}'  AND rule_result = '通过' AND   product_no NOT IN('8010110025') AND TRIM(NVL(user_name,''))=''
;

-- 公共模型_t_ag_loan_apply_result_wd用信申请金额准确性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0018;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0018 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_loan_apply_result_wd WHERE data_date = '${hivevar:load_dat}'  AND rule_result = '通过' AND  scene<>'070501' AND loan_amount=0
;

-- 公共模型_t_ag_product_info_wd唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0019;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0019 AS
SELECT COUNT(*) AS cnt FROM (SELECT product_no,COUNT(*) FROM cdm.t_ag_product_info_wd  WHERE data_date = '${hivevar:load_dat}'  GROUP BY product_no HAVING COUNT(*)>1)t1
;

-- 公共模型_t_ag_product_info_wd表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0020;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0020 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_product_info_wd  WHERE data_date = '${hivevar:load_dat}' 
;

-- 公共模型_t_ag_product_info_wd产品名称非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0021;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0021 AS
SELECT COUNT(*) AS cnt FROM cdm.t_ag_product_info_wd  WHERE data_date = '${hivevar:load_dat}'  AND TRIM(NVL(product_name,''))=''
;

-- 公共模型_t_parm_pd_info_mpg唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0022;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0022 AS
SELECT COUNT(*) AS cnt FROM (SELECT product_no,COUNT(*) FROM cdm.t_parm_pd_info_mpg   GROUP BY product_no HAVING COUNT(*)>1)t1
;

-- 公共模型_t_parm_pd_info_mpg非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0023;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0023 AS
SELECT COUNT(*) AS cnt FROM cdm.t_parm_pd_info_mpg  
;

-- 公共模型_t_parm_pd_info_mpg产品名称非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0024;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0024 AS
SELECT COUNT(*) AS cnt FROM cdm.t_parm_pd_info_mpg  WHERE TRIM(NVL(product_name,''))=''
;

-- 公共模型_t_parm_pd_info_mpg产品类型准确性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0025;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0025 AS
SELECT COUNT(*) AS cnt FROM cdm.t_parm_pd_info_mpg  WHERE loan_type NOT IN('B端贷款','C端贷款','票据贴现','贸易融资','其他')
;

-- 公共模型_t_parm_pd_info_mpg合作模式准确性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0026;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0026 AS
SELECT COUNT(*) AS cnt FROM cdm.t_parm_pd_info_mpg  WHERE coop_mode NOT IN('自营','助贷','联合贷款','联合贷款/助贷','其他','自营/联合贷款')
;

-- 公共模型_t_rb_cust_acct_info_wd非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0027;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0027 AS
SELECT COUNT(*) AS cnt FROM cdm.t_rb_cust_acct_info_wd WHERE data_date='${hivevar:load_dat}' 
;

-- 公共模型_t_rb_cust_acct_info_wd核心客户号非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0028;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0028 AS
SELECT COUNT(*) AS cnt FROM cdm.t_rb_cust_acct_info_wd  WHERE data_date = '${hivevar:load_dat}'  AND TRIM(NVL(core_client_no,''))=''
;

-- 公共模型_t_rb_cust_acct_info_wd账户号非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0029;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0029 AS
SELECT COUNT(*) AS cnt FROM cdm.t_rb_cust_acct_info_wd  WHERE data_date = '${hivevar:load_dat}'  AND TRIM(NVL(cust_no,''))=''
;

-- 公共模型_t_rb_cust_acct_info_wd账户时点余额总分校验
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0030;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0030 AS
SELECT t1.actural_bal-t2.actural_bal AS diff_bal
FROM (
 SELECT SUM(prev_acct_bal) AS actural_bal
    FROM cdm.t_rb_cust_acct_info_wd
    WHERE data_date = '${hivevar:load_dat}'
        AND sub_acct_flag = 'N'
        AND (
            gl_code LIKE '201010%' --对公定期
         OR gl_code LIKE '204010%' --对公定期
         OR gl_code LIKE '201005%' --单位活期存款
         OR gl_code LIKE '211007%' --单位活期存款
         OR gl_code LIKE '204005%' --单位活期存款
         OR gl_code LIKE '205010%' --个人定期
         OR gl_code LIKE '201015%' --个人活期
         OR gl_code LIKE '205005%' --个人活期
         )
)t1 LEFT JOIN 
 (SELECT ABS(SUM(amount)) AS actural_bal
    FROM std.sp_sym_gl_post_f
    WHERE sp_load_dts <= '${hivevar:load_dat}'
         AND (
            gl_code LIKE '201010%' --对公定期
         OR gl_code LIKE '204010%' --对公定期
         OR gl_code LIKE '201005%' --单位活期存款
         OR gl_code LIKE '211007%' --单位活期存款
         OR gl_code LIKE '204005%' --单位活期存款
         OR gl_code LIKE '205010%' --个人定期
         OR gl_code LIKE '201015%' --个人活期
         OR gl_code LIKE '205005%' --个人活期
         )
)t2 ON 1=1
;

-- 公共模型_st_dis_buy_info唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0031;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0031 AS
SELECT COUNT(*) AS cnt FROM (SELECT trans_code,COUNT(*) FROM std.st_dis_buy_info WHERE data_date = '${hivevar:load_dat}' GROUP BY trans_code HAVING COUNT(*)>1)t1
;

-- 公共模型_st_dis_buy_info表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0032;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0032 AS
SELECT COUNT(*) AS cnt FROM std.st_dis_buy_info WHERE data_date = '${hivevar:load_dat}'
;

-- 公共模型_st_dis_buy_info表交易本金异值校验
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0033;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0033 AS
SELECT COUNT(*) AS cnt FROM std.st_dis_buy_info WHERE data_date = '${hivevar:load_dat}' AND money<0
;

-- 公共模型_st_dis_buy_info表交易时年利率异值校验
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0034;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0034 AS
SELECT COUNT(*) AS cnt FROM std.st_dis_buy_info WHERE data_date = '${hivevar:load_dat}' AND CAST(trans_rate AS DECIMAL)<0
;

-- 公共模型_st_dis_sell_info唯一性校验
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0035;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0035 AS
SELECT COUNT(*) AS cnt FROM (SELECT trans_code,start_time,COUNT(*) FROM std.st_dis_sell_info WHERE data_date = '${hivevar:load_dat}' GROUP BY trans_code,start_time HAVING COUNT(*)>1)t1
;

-- 公共模型_st_dis_sell_info表非空校验
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0036;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0036 AS
SELECT COUNT(*) AS cnt FROM std.st_dis_sell_info WHERE data_date = '${hivevar:load_dat}'
;

-- 公共模型_st_dis_sell_info表交易本金异常值校验
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0037;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0037 AS
SELECT COUNT(*) AS cnt FROM std.st_dis_sell_info WHERE data_date = '${hivevar:load_dat}' AND money<0
;

-- 公共模型_st_dis_sell_info表交易时年利率异常值校验
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0038;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0038 AS
SELECT COUNT(*) AS cnt FROM std.st_dis_sell_info WHERE data_date = '${hivevar:load_dat}' AND trans_rate<0
;

-- 公共模型_st_dis_sell_info表结算金额异常值校验
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0039;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0039 AS
SELECT COUNT(*) AS cnt FROM std.st_dis_sell_info WHERE data_date = '${hivevar:load_dat}' AND real_money<0
;

-- 公共模型_st_dis_sell_info表利息异常值校验
DROP TABLE adm_opt.quality_monitor_report_dd_part5_temp_0040;
CREATE TABLE adm_opt.quality_monitor_report_dd_part5_temp_0040 AS
SELECT COUNT(*) AS cnt FROM std.st_dis_sell_info WHERE data_date = '${hivevar:load_dat}' AND interest<0
;

INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part5')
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
   ,'公共模型_t_ag_quota_apply_result_wd表唯一性校验' AS rule_name          -- 规则名称
   ,'授信申请模型apply_no,scene 业务主键是否重复' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_quota_apply_result_wd' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
  ,'SELECT COUNT(*) AS cnt FROM (SELECT apply_no,scene,COUNT(*) AS cnt FROM cdm.t_ag_quota_apply_result_wd WHERE data_date = "${hivevar:load_dat}" GROUP BY apply_no,scene HAVING COUNT(*)>1)t1' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '授信申请模型主键重复' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0001 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time                      -- 数据加载时间
   ,'公共模型_edw.dwd_agt_rb_save_acct_dd 唯一性校验' AS rule_name          -- 规则名称
   ,'存款账户表主键是否重复' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'edw' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'edw.dwd_agt_rb_save_acct_dd' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT account_key,COUNT(1) AS cnt FROM edw.dwd_agt_rb_save_acct_dd WHERE data_date = "${hivevar:load_dat}" GROUP BY account_key HAVING COUNT(*)>1' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   ,'存款账户表主键重复' AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0002 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_quota_apply_result_wd证件号非空校验' AS rule_name          -- 规则名称
   ,'授信申请模型rule_result = ‘通过’,证件号码cust_crtf_no是否为空' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_quota_apply_result_wd' AS rule_table         -- 规则表名
   ,'客户信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_quota_apply_result_wd WHERE data_date = "${hivevar:load_dat}" AND rule_result = "通过" AND TRIM(NVL(cust_crtf_no,""))="" AND apply_chnl_no <> "2051" AND TRIM(NVL(scene,"")) <> "070401" AND product_no != "8010110259"' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '授信申请模型rule_result = ‘通过’,证件号码cust_crtf_no为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'cust_crtf_no' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0003 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_quota_apply_result_wd企业客户证件号准确性校验' AS rule_name          -- 规则名称
   ,'授信申请模型cust_type="企业" 且 rule_result = ‘通过’cust_crtf_no 是否为9开头（统一社会信用码)' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_quota_apply_result_wd' AS rule_table         -- 规则表名
   ,'客户信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
  ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_quota_apply_result_wd WHERE data_date = "${hivevar:load_dat}"  AND cust_type="企业" AND rule_result = "通过" AND cust_crtf_no NOT LIKE "9%" AND product_no != "8010110239"' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '授信申请模型cust_type="企业" 且 rule_result = ‘通过’cust_crtf_no 不以9开头（统一社会信用码)' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'cust_crtf_no' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0004 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_quota_apply_result_wd个人客户证件号准确性校验' AS rule_name          -- 规则名称
   ,'授信申请模型cust_type="个人" 且 rule_result = ‘通过’cust_crtf_no 长度是否等于15或18（身份证号)' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_quota_apply_result_wd' AS rule_table         -- 规则表名
   ,'客户信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_quota_apply_result_wd WHERE data_date = "${hivevar:load_dat}"  AND cust_type="个人" AND rule_result = "通过" AND NOT(LENGTH(cust_crtf_no)=15 OR LENGTH(cust_crtf_no)=18) ' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '授信申请模型cust_type="个人" 且 rule_result = ‘通过’cust_crtf_no 长度不对' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'cust_crtf_no' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0005 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- '数据加载时间'
   ,'公共模型_t_ag_quota_apply_result_wd手机号非空校验' AS rule_name          -- 规则名称
   ,'授信申请模型rule_result="通过" 且 scene <> "070401" 手机号mobile是否不为空' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_quota_apply_result_wd' AS rule_table         -- 规则表名
   ,'客户信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_quota_apply_result_wd WHERE data_date = "${hivevar:load_dat}" AND product_no NOT IN("8010110229","8010110083","8010110259") AND rule_result = "通过" AND  scene<>"070401" AND TRIM(NVL(mobile,""))=""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '授信申请模型rule_result="通过" 且 scene <> "070401" 手机号mobile为空' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'mobile' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0006 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_quota_apply_result_wd客户名称非空校验' AS rule_name          -- 规则名称
   ,'授信申请模型rule_result="通过" 且 scene <> "070401" 客户名user_name是否不为空' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_quota_apply_result_wd' AS rule_table         -- 规则表名
   ,'客户信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_quota_apply_result_wd WHERE data_date = "${hivevar:load_dat}"  AND rule_result = "通过" AND  scene<>"070401"  AND TRIM(NVL(user_name,""))=""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '授信申请模型rule_result="通过" 且 scene <> "070401" 客户名user_name为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'user_name' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0007 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_quota_apply_result_wd授信结果枚举值准确性校验' AS rule_name          -- 规则名称
   ,'授信申请模型rule_result是否符合对应的枚举集合（通过，拒绝，审核中，取消，废弃）' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_quota_apply_result_wd' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_quota_apply_result_wd WHERE data_date = "${hivevar:load_dat}"  AND rule_result NOT IN ("通过","拒绝","审核中","取消","废弃")' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '授信申请模型rule_result不符合对应的枚举集合' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'rule_result' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0008 t1;


INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part5')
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
   ,'公共模型_t_ag_quota_apply_result_wd授信申请时间与用信申请时间勾稽校验' AS rule_name          -- 规则名称
   ,'授信申请模型rule_result="通过" 且 scene <> "070401" 授信申请时间 是否大于 用信申请时间' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_quota_apply_result_wd；cdm.t_ag_loan_apply_result_wd' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'双sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) FROM (SELECT apply_no,SUBSTR(apply_dt,1,10) apply_dt FROM cdm.t_ag_quota_apply_result_wd WHERE data_date = "${hivevar:load_dat}" AND rule_result = "通过" AND  scene<>"070401" AND apply_dt>="2022-01-01")t1 JOIN (SELECT credit_apply_id,SUBSTR(apply_dt,1,10) apply_dt FROM cdm.t_ag_loan_apply_result_wd WHERE data_date = "${hivevar:load_dat}")t2 ON t1.apply_no=credit_apply_id WHERE t1.apply_dt>t2.apply_dt' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '授信申请模型rule_result="通过" 且 scene <> "070401" 授信申请时间大于用信申请时间' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'apply_dt；apply_dt' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0009 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_loan_apply_result_wd表唯一性校验' AS rule_name          -- 规则名称
   ,'用信申请模型loan_serial_no,scene 业务主键是否重复' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_loan_apply_result_wd' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) FROM (SELECT loan_serial_no,scene,COUNT(*) FROM cdm.t_ag_loan_apply_result_wd WHERE data_date = "${hivevar:load_dat}" GROUP BY loan_serial_no,scene HAVING COUNT(*)>1)t1' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '用信申请模型主键重复' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0010 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_edw.dwd_agt_cd_card_info_dd 唯一性校验' AS rule_name          -- 规则名称
   ,'卡信息表主键是否重复' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'edw' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'edw.dwd_agt_cd_card_info_dd' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT card_no,COUNT(1) AS cnt FROM edw.dwd_agt_cd_card_info_dd WHERE data_date = "${hivevar:load_dat}" GROUP BY card_no HAVING COUNT(1)>1' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   ,'卡信息表主键重复' AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0011 t1	
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_loan_apply_result_wd用信结果枚举值准确性校验' AS rule_name          -- 规则名称
   ,'用信申请模型rule_result是否符合对应的枚举集合（通过，拒绝，审核中，取消，废弃）' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_loan_apply_result_wd' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_loan_apply_result_wd WHERE data_date = "${hivevar:load_dat}"  AND rule_result NOT IN ("通过","拒绝","审核中","取消","废弃")' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '用信申请模型rule_result不符合对应的枚举集合' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'rule_result' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0012 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_loan_apply_result_wd证件号非空校验' AS rule_name          -- 规则名称
   ,'用信申请模型rule_result = ‘通过’,cust_crtf_no是否为空' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_loan_apply_result_wd' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_loan_apply_result_wd WHERE data_date = "${hivevar:load_dat}"  AND TRIM(NVL(cust_crtf_no,""))="" AND rule_result = "通过"' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '用信申请模型rule_result = ‘通过’,cust_crtf_no为空' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'cust_crtf_no' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0013 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time                      -- 数据加载时间
   ,'公共模型_t_ag_loan_apply_result_wd企业客户证件号准确性校验' AS rule_name          -- 规则名称
   ,'用信申请模型cust_type="企业" 且 rule_result = ‘通过’cust_crtf_no 是否为9开头（统一社会信用码)' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_loan_apply_result_wd' AS rule_table         -- 规则表名
   ,'客户信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_loan_apply_result_wd WHERE data_date = "${hivevar:load_dat}"  AND cust_type="企业" AND rule_result = "通过" AND cust_crtf_no NOT LIKE "9%"' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '用信申请模型cust_type="企业" 且 rule_result = ‘通过’cust_crtf_no 不以9开头（统一社会信用码)' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'cust_crtf_no' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0014 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_loan_apply_result_wd个人客户证件号准确性校验' AS rule_name          -- 规则名称
   ,'用信申请模型cust_type="个人" 且 rule_result = ‘通过’cust_crtf_no 长度是否等于15或18（身份证号)' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_loan_apply_result_wd' AS rule_table         -- 规则表名
   ,'客户信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_loan_apply_result_wd WHERE data_date = "${hivevar:load_dat}"  AND cust_type="个人" AND rule_result = "通过" AND NOT(LENGTH(cust_crtf_no)=15 OR LENGTH(cust_crtf_no)=18)' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '用信申请模型cust_type="个人" 且 rule_result = ‘通过’cust_crtf_no 长度不对' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'cust_crtf_no' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0015 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_loan_apply_result_wd手机号非空校验' AS rule_name          -- 规则名称
   ,'用信申请模型rule_result="通过" 手机号mobile是否不为空' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_loan_apply_result_wd' AS rule_table         -- 规则表名
   ,'客户信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_loan_apply_result_wd WHERE data_date = "${hivevar:load_dat}" AND product_no NOT IN("8010110229","8010110239")  AND rule_result = "通过"  AND TRIM(NVL(mobile,""))=""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '用信申请模型rule_result="通过" 手机号mobile为空' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'mobile' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0016 t1;


INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part5')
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
   ,'公共模型_t_ag_loan_apply_result_wd客户名称非空校验' AS rule_name          -- 规则名称
   ,'用信申请模型rule_result="通过" 客户名user_name是否不为空' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_loan_apply_result_wd' AS rule_table         -- 规则表名
   ,'客户信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_loan_apply_result_wd WHERE data_date = "${hivevar:load_dat}"  AND rule_result = "通过"  product_no NOT IN("8010110025") AND TRIM(NVL(user_name,""))=""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '用信申请模型rule_result="通过" 客户名user_name为空' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'user_name' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0017 t1
UNION ALL 
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_loan_apply_result_wd用信申请金额准确性校验' AS rule_name          -- 规则名称
   ,'用信申请模型rule_result="通过" 且 scene <> "070501" loan_amount 是否不等于0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_loan_apply_result_wd' AS rule_table         -- 规则表名
   ,'信贷核算校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_loan_apply_result_wd WHERE data_date = "${hivevar:load_dat}"  AND rule_result = "通过" AND  scene<>"070501" AND loan_amount=0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '用信申请模型rule_result="通过" 且 scene <> "070501" loan_amount 等于0' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'loan_amount' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0018 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_product_info_wd唯一性校验' AS rule_name          -- 规则名称
   ,'产品信息表 product_no 业务主键是否重复' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_product_info_wd' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM (SELECT product_no,COUNT(*) FROM cdm.t_ag_product_info_wd  WHERE data_date = "${hivevar:load_dat}"  GROUP BY product_no HAVING COUNT(*)>1)t1' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '产品信息表 product_no 业务主键重复' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'loan_amount' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0019 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_product_info_wd表非空校验' AS rule_name          -- 规则名称
   ,'产品信息表 数量是否0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_product_info_wd' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_product_info_wd  WHERE data_date = "${hivevar:load_dat}"' AS rule_content       --规则内容
   ,'=' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt = 0 THEN '产品信息表数据为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0020 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_ag_product_info_wd产品名称非空校验' AS rule_name          -- 规则名称
   ,'产品信息表 product_name是否为空' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_ag_product_info_wd' AS rule_table         -- 规则表名
   ,'产品信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_ag_product_info_wd  WHERE data_date = "${hivevar:load_dat}"  AND TRIM(NVL(product_name,""))=""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '产品信息表 product_name为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'product_name' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0021 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_parm_pd_info_mpg唯一性校验' AS rule_name          -- 规则名称
   ,'产品参数表 product_no 业务主键是否重复' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_parm_pd_info_mpg' AS rule_table         -- 规则表名
   ,'产品信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM (SELECT product_no,COUNT(*) FROM cdm.t_parm_pd_info_mpg   GROUP BY product_no HAVING COUNT(*)>1)t1' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '产品参数表主键重复' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0022 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_parm_pd_info_mpg非空校验' AS rule_name          -- 规则名称
   ,'产品参数表 数量是否0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_parm_pd_info_mpg' AS rule_table         -- 规则表名
   ,'产品信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_parm_pd_info_mpg' AS rule_content       --规则内容
   ,'=' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt = 0 THEN  '产品参数表数据为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0023 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_parm_pd_info_mpg产品名称非空校验' AS rule_name          -- 规则名称
   ,'产品参数表 product_name是否为空' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
  ,'cdm.t_parm_pd_info_mpg' AS rule_table         -- 规则表名
   ,'产品信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_parm_pd_info_mpg  WHERE TRIM(NVL(product_name,""))=""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '产品参数表 product_name为空' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'product_name' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0024 t1
;


INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part5')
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
   ,'公共模型_t_parm_pd_info_mpg产品类型准确性校验' AS rule_name          -- 规则名称
   ,'产品参数表产品类型loan_type是否符合对应的枚举集合' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_parm_pd_info_mpg' AS rule_table         -- 规则表名
   ,'产品信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_parm_pd_info_mpg  WHERE loan_type NOT IN("B端贷款","C端贷款","票据贴现","贸易融资","其他")' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '产品参数表产品类型loan_type不符合对应的枚举集合' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'loan_type' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0025 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_parm_pd_info_mpg合作模式准确性校验' AS rule_name          -- 规则名称
   ,'产品参数表合作模式coop_mode是否符合对应的枚举集合' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_parm_pd_info_mpg' AS rule_table         -- 规则表名
   ,'产品信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_parm_pd_info_mpg  WHERE coop_mode NOT IN("自营","助贷","联合贷款","联合贷款/助贷","其他","自营/联合贷款")' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '产品参数表合作模式coop_mode不符合对应的枚举集合' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'coop_mode' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0026 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_rb_cust_acct_info_wd非空校验' AS rule_name          -- 规则名称
   ,'客户存款账户明细表  数量是否0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_rb_cust_acct_info_wd' AS rule_table         -- 规则表名
   ,'表级基础校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_rb_cust_acct_info_wd WHERE data_date="${hivevar:load_dat}"' AS rule_content       --规则内容
   ,'=' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt = 0 THEN  '客户存款账户明细表数据为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0027 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_rb_cust_acct_info_wd核心客户号非空校验' AS rule_name          -- 规则名称
   ,'客户存款账户明细表 core_client_no是否为空' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_rb_cust_acct_info_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_rb_cust_acct_info_wd  WHERE data_date = "${hivevar:load_dat}"  AND TRIM(NVL(core_client_no,""))=""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '客户存款账户明细表核心客户号为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'core_client_no' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0028 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_rb_cust_acct_info_wd账户号非空校验' AS rule_name          -- 规则名称
   ,'客户存款账户明细表 acct_no是否为空' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_rb_cust_acct_info_wd' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM cdm.t_rb_cust_acct_info_wd  WHERE data_date = "${hivevar:load_dat}"  AND TRIM(NVL(cust_no,""))=""' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '客户存款账户明细表 acct_no为空'  ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'cust_no' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0029 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_t_rb_cust_acct_info_wd账户时点余额总分校验' AS rule_name          -- 规则名称
   ,'客户存款账户明细表 actual_bal账户时点余额之和与总账是否相等' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'cdm' AS rule_db1           -- 规则库名1（主体）
   ,'std' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'cdm.t_rb_cust_acct_info_wd；std.sp_sym_gl_post_f' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'双sql校验' AS rule_type          --规则类型
   ,'SELECT t1.actural_bal-t2.actural_bal AS diff_bal FROM (  SELECT SUM(prev_acct_bal) AS actural_bal     FROM cdm.t_rb_cust_acct_info_wd     WHERE data_date = ${hivevar:load_dat}"         AND sub_acct_flag = "N"         AND (            gl_code LIKE "201010%"       OR gl_code LIKE "204010%"         OR gl_code LIKE "201005%"  OR gl_code LIKE "211007%"          OR gl_code LIKE "204005%"          OR gl_code LIKE "205010%"          OR gl_code LIKE "201015%"          OR gl_code LIKE "205005%"  ))t1 LEFT JOIN  (SELECT ABS(SUM(amount)) AS actural_bal    FROM std.sp_sym_gl_post_f    WHERE sp_load_dts <= "${hivevar:load_dat}"         AND (            gl_code LIKE "201010%"          OR gl_code LIKE "204010%"          OR gl_code LIKE "201005%"          OR gl_code LIKE "211007%"          OR gl_code LIKE "204005%"  OR gl_code LIKE "205010%"         OR gl_code LIKE "201015%"          OR gl_code LIKE "205005%"          ))t2 ON 1=1' AS rule_content       --规则内容
   ,'<>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN diff_bal > 0 THEN '客户存款账户明细表 actual_bal账户时点余额之和与总账不等' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN diff_bal <> 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'prev_acct_bal；amount' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0030 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_dis_buy_info唯一性校验' AS rule_name          -- 规则名称
   ,'智能存款买入信息表 trans_code 业务主键是否重复' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_dis_buy_info' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM (SELECT trans_code,COUNT(*) FROM std.st_dis_buy_info WHERE data_date = "${hivevar:load_dat}" GROUP BY trans_code HAVING COUNT(*)>1)t1' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '智能存款买入信息表 trans_code 主键重复' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0031 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_dis_buy_info表非空校验' AS rule_name          -- 规则名称
   ,'智能存款买入信息表数量是否0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_dis_buy_info' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_dis_buy_info WHERE data_date = "${hivevar:load_dat}"' AS rule_content       --规则内容
   ,'=' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt = 0 THEN '智能存款买入信息表数据为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0032 t1;

INSERT INTO adm_opt.quality_monitor_report_dd  PARTITION(data_date='${hivevar:load_dat}',partition_flag='part5')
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
   ,'公共模型_st_dis_buy_info表交易本金异值校验' AS rule_name          -- 规则名称
   ,'智能存款买入信息表 money 是否小于0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_dis_buy_info' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_dis_buy_info WHERE data_date = "${hivevar:load_dat}" AND money<0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '公共模型_st_dis_buy_info表交易本金小于0' ELSE '' END  AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'money' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0033 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_dis_buy_info表交易时年利率异值校验' AS rule_name          -- 规则名称
   ,'智能存款买入信息表trans_rate是否小于0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_dis_buy_info' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_dis_buy_info WHERE data_date = "${hivevar:load_dat}" AND CAST(trans_rate AS DECIMAL)<0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '公共模型_st_dis_buy_info表交易时年利率小于0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'trans_rate' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0034 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_dis_sell_info唯一性校验' AS rule_name          -- 规则名称
   ,'智能存款卖出信息表 trans_code，start_time 业务主键是否重复' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_dis_sell_info' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM (SELECT trans_code,start_time,COUNT(*) FROM std.st_dis_sell_info WHERE data_date = "${hivevar:load_dat}" GROUP BY trans_code,start_time HAVING COUNT(*)>1)t1' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '智能存款卖出信息表主键重复' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0035 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_dis_sell_info表非空校验' AS rule_name          -- 规则名称
   ,'智能存款卖出信息表数量是否0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_dis_sell_info' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_dis_sell_info WHERE data_date = "${hivevar:load_dat}"' AS rule_content       --规则内容
   ,'=' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt = 0 THEN '智能存款卖出信息表数据为空' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt = 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'ALL' AS related_fields     --涉及字段
   ,'表级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0036 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_dis_sell_info表交易本金异常值校验' AS rule_name          -- 规则名称
   ,'智能存款卖出信息表 交易本金 money 是否小于0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_dis_sell_info' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_dis_sell_info WHERE data_date = "${hivevar:load_dat}" AND money<0' AS rule_content       --规则内容
   ,'' AS contrast_type      --对比关系
   ,'' AS contrast_value     --对比值
   ,'' AS rule_status        --规则状态
   ,'' AS rule_level         --规则等级
   ,'' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '智能存款卖出信息表交易本金 money小于0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'money' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0037 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_dis_sell_info表交易时年利率异常值校验' AS rule_name          -- 规则名称
   ,'智能存款卖出信息表交易时年利率 trans_rate是否小于0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_dis_sell_info' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_dis_sell_info WHERE data_date = "${hivevar:load_dat}" AND trans_rate<0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '智能存款卖出信息表交易时年利率 trans_rate小于0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'trans_rate' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0038 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_dis_sell_info表结算金额异常值校验' AS rule_name          -- 规则名称
   ,'智能存款卖出信息表结算金额 real_money是否小于0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_dis_sell_info' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_dis_sell_info WHERE data_date = "${hivevar:load_dat}" AND real_money<0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '智能存款卖出信息表结算金额 real_money小于0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'real_money' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0039 t1
UNION ALL
SELECT
    from_unixtime(unix_timestamp()) AS load_time          -- 数据加载时间
   ,'公共模型_st_dis_sell_info表利息异常值校验' AS rule_name          -- 规则名称
   ,'智能存款卖出信息表利息interest是否小于0' AS rule_dscr          -- 规则描述
   ,'公共模型' AS rule_belong        -- 规则归属
   ,'std' AS rule_db1           -- 规则库名1（主体）
   ,'' AS rule_db2           -- 规则库名2
   ,'' AS rule_db3           -- 规则库名3
   ,'std.st_dis_sell_info' AS rule_table         -- 规则表名
   ,'存款信息校验' AS check_type         --校验类型
   ,'单sql校验' AS rule_type          --规则类型
   ,'SELECT COUNT(*) AS cnt FROM std.st_dis_sell_info WHERE data_date = "${hivevar:load_dat}" AND interest<0' AS rule_content       --规则内容
   ,'>' AS contrast_type      --对比关系
   ,'0' AS contrast_value     --对比值
   ,'启动' AS rule_status        --规则状态
   ,'高' AS rule_level         --规则等级
   ,'强2' AS strong_weak        --强弱规则
   , CASE WHEN cnt > 0 THEN '智能存款卖出信息表利息interest小于0' ELSE '' END AS alarm_content      --告警内容
   ,(CASE WHEN cnt > 0 THEN '1' ELSE '0' END) AS alarm_falg         --告警标识（1-命中，0-未命中）
   ,'' AS notice_type        --通知类型
   ,'interest' AS related_fields     --涉及字段
   ,'字段级' AS monitor_objects    --监控对象
   ,'李丹妮' AS director           --负责人
FROM adm_opt.quality_monitor_report_dd_part5_temp_0040 t1;

-- 输出加工完成事件
INSERT OVERWRITE DIRECTORY '/user/etl/ctl/smart/adm_opt/quality/OK/${hivevar:load_dat}/quality_monitor_report_dd_part5' SELECT '';



