
--创建数据表
CREATE TABLE IF NOT EXISTS cdp.cr_302549061873213440_20230627_1(`cust_id_no` STRING COMMENT '身份证号明文') COMMENT '签约未还款人群' PARTITIONED BY (data_date STRING) stored AS parquet;
--删除分区数据
ALTER TABLE cdp.cr_302549061873213440_20230627_1 DROP IF EXISTS PARTITION(data_date = '${hivevar:load_dat}');
--插入数据到数据表
 INSERT OVERWRITE TABLE cdp.cr_302549061873213440_20230627_1 PARTITION(data_date = '${hivevar:load_dat}') 
SELECT DISTINCT app_customer_stickiness.cust_id_no AS cust_id_no FROM tdm.app_customer_stickiness app_customer_stickiness WHERE app_customer_stickiness.data_date = '${hivevar:load_dat}' AND (app_customer_stickiness.is_pay_credit = 0 OR COALESCE(app_customer_stickiness.is_pay_credit, 99999)  =  99999)  AND app_customer_stickiness.is_sign_lqgj = 1;
--输出加工完成事件
INSERT OVERWRITE DIRECTORY '/user/etl/ctl/cdp/crowd/OK/${hivevar:load_dat}/cr_302549061873213440_20230627_1' SELECT '';