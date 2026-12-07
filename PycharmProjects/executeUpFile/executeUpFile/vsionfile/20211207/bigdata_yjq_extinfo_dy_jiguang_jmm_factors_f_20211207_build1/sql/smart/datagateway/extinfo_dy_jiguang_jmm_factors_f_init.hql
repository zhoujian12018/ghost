-- 目 标 表: [datagateway.extinfo_dy_jiguang_jmm_factors_f] [极光_风控JM因子]
-- 源 表 名: [std.sp_hbase_dy_jiguang_jmm_factors_f][]
-- 源表码值：
-- 加载策略: [03] (注,00:其他 01:覆盖,02:更新,03:追加,04:拉链)
-- 运行周期: [1] (注, 1:天,2:星期,3:旬,4:月,5:季,6:半年,7:年，00:其他)
-- 脚本功能: 极光_风控JM因子
-- 创建时间: 2021-03-31
-- 文 件 名: extinfo_dy_jiguang_jmm_factors_f.hql
-- 跑批方式: 每天增量
-- 作    者: chenxiwang
-- 修改记录：
-- chenxiwang 20210803 1、新增 phone_md5 字段。
-- yangjianqun 20211203 1、修改表字段。

set mapreduce.job.running.map.limit=30;
set mapreduce.job.running.reduce.limit=30;

--日志记录
INSERT INTO pdm.job_log_detail (data_date,tab_title,tab_name,job_step,job_time,job_info)
SELECT '${hivevar:load_dat}','datagateway','extinfo_dy_jiguang_jmm_factors_f','00',current_timestamp(),'start';

--删除分区数据
ALTER TABLE  datagateway.extinfo_dy_jiguang_jmm_factors_f  DROP IF EXISTS PARTITION(sp_load_dts = '${hivevar:load_dat}' );


INSERT INTO datagateway.extinfo_dy_jiguang_jmm_factors_f PARTITION(sp_load_dts = '${hivevar:load_dat}')(
rowkey --主键
,createdate --创建时间
,modifydate --修改时间
,value --电话
,phone_md5 --电话脱敏
,app_smallloan_uninstall_6m                  --近六个月小额贷款类app卸载个数           
,app_smallloan_uninstall_3m                  --近三个月小额贷款类app卸载个数           
,app_smallloan_uninstall_24m                 --近二十四个月小额贷款类app卸载个数       
,app_smallloan_uninstall_1m                  --近一个月小额贷款类app卸载个数           
,app_smallloan_uninstall_12m                 --近十二个月小额贷款类app卸载个数         
,app_smallloan_installed_6m                  --近六个月小额贷款类app安装过个数         
,app_smallloan_installed_3m                  --近三个月小额贷款类app安装过个数         
,app_smallloan_installed_24m                 --近二十四个月小额贷款类app安装过个数     
,app_smallloan_installed_1m                  --近一个月小额贷款类app安装过个数         
,app_smallloan_installed_12m                 --近十二个月小额贷款类app安装过个数       
,app_futures_installed_6m                    --近六个月期货类app安装过个数             
,app_futures_installed_12m                   --近十二个月期货类app安装过个数           
,app_blackmarket_uninstall_14d               --近14天黑产类app卸载个数                 
,app_blackmarket_uninstall_7d                --近7天黑产类app卸载个数                  
,app_blackmarket_uninstall_1m                --近一个月黑产类app卸载个数               
,app_stock_installed_12m                     --近十二个月股票类app安装过个数           
,app_loansupermarket_installed_6m            --近六个月贷超类app安装过个数             
,app_loansupermarket_installed_24m           --近二十四个月贷超类app安装过个数         
,app_loansupermarket_installed_12m           --近十二个月贷超类app安装过个数           
,app_compensation_installed_3m               --近三个月代偿类app安装过个数             
,app_compensation_installed_12m              --近十二个月代偿类app安装过个数           
,app_p2p_installed_6m                        --近六个月p2p类app安装过个数              
,app_p2p_installed_24m                       --近二十四个月p2p类app安装过个数          
,app_p2p_installed_12m                       --近十二个月p2p类app安装过个数            
,app_714_uninstall_6m                        --近六个月714类app卸载个数                
,app_714_uninstall_3m                        --近三个月714类app卸载个数                
,app_714_uninstall_24m                       --近二十四个月714类app卸载个数            
,app_714_uninstall_12m                       --近十二个月714类app卸载个数              
,app_714_installed_6m                        --近六个月714类app安装过个数              
,app_714_installed_3m                        --近三个月714类app安装过个数              
,app_714_installed_24m                       --近二十四个月714类app安装过个数          
,app_714_installed_12m                       --近十二个月714类app安装过个数            
,active_smallloan_totaltime_6m               --近六个月小额贷款类app总使用时长（秒）   
,active_smallloan_totaltime_3m               --近三个月小额贷款类app总使用时长（秒）   
,active_smallloan_totaltime_14d              --近14天小额贷款类app总使用时长（秒）     
,active_smallloan_totaltime_24m              --近二十四个月小额贷款类app总使用时长（秒）
,active_smallloan_totaltime_1m               --近一个月小额贷款类app总使用时长（秒）   
,active_smallloan_totaltime_12m              --近十二个月小额贷款类app总使用时长（秒） 
,active_smallloan_totalopen_6m               --近六个月小额贷款类app总打开次数         
,active_smallloan_totalopen_3m               --近三个月小额贷款类app总打开次数         
,active_smallloan_totalopen_14d              --近14天小额贷款类app总打开次数           
,active_smallloan_totalopen_24m              --近二十四个月小额贷款类app总打开次数     
,active_smallloan_totalopen_1m               --近一个月小额贷款类app总打开次数         
,active_smallloan_totalopen_12m              --近十二个月小额贷款类app总打开次数       
,active_blackmarket_totaltime_6m             --近六个月黑产类app总使用时长（秒）       
,active_blackmarket_totaltime_7d             --近7天黑产类app总使用时长（秒）          
,active_blackmarket_totaltime_1m             --近一个月黑产类app总使用时长（秒）       
,active_stock_totaltime_12m                  --近十二个月股票类app总使用时长（秒）     
,active_stock_totalopen_12m                  --近十二个月股票类app总打开次数           
,active_loansupermarket_totaltime_6m         --近六个月贷超类app总使用时长（秒）       
,active_loansupermarket_totaltime_3m         --近三个月贷超类app总使用时长（秒）       
,active_loansupermarket_totaltime_24m        --近二十四个月贷超类app总使用时长（秒）   
,active_loansupermarket_totaltime_1m         --近一个月贷超类app总使用时长（秒）       
,active_loansupermarket_totaltime_12m        --近十二个月贷超类app总使用时长（秒）     
,active_gambling_totaltime_6m                --近六个月博彩类app总使用时长（秒）       
,active_gambling_totaltime_3m                --近三个月博彩类app总使用时长（秒）       
,active_gambling_totaltime_24m               --近二十四个月博彩类app总使用时长（秒）   
,active_gambling_totaltime_12m               --近十二个月博彩类app总使用时长（秒）     
,active_gambling_totalopen_6m                --近六个月博彩类app总打开次数             
,active_gambling_totalopen_3m                --近三个月博彩类app总打开次数             
,active_gambling_totalopen_24m               --近二十四个月博彩类app总打开次数         
,active_gambling_totalopen_12m               --近十二个月博彩类app总打开次数           
,active_p2p_totaltime_6m                     --近六个月p2p类app总使用时长（秒）        
,active_p2p_totaltime_3m                     --近三个月p2p类app总使用时长（秒）        
,active_p2p_totaltime_24m                    --近二十四个月p2p类app总使用时长（秒）    
,active_p2p_totaltime_12m                    --近十二个月p2p类app总使用时长（秒）      
,active_714_totaltime_6m                     --近六个月714类app总使用时长（秒）        
,active_714_totaltime_3m                     --近三个月714类app总使用时长（秒）        
,active_714_totaltime_14d                    --近14天714类app总使用时长（秒）          
,active_714_totaltime_24m                    --近二十四个月714类app总使用时长（秒）    
,active_714_totaltime_1m                     --近一个月714类app总使用时长（秒）        
,active_714_totaltime_12m                    --近十二个月714类app总使用时长（秒）      
,active_714_totalopen_6m                     --近六个月714类app总打开次数              
,active_714_totalopen_3m                     --近三个月714类app总打开次数              
,active_714_totalopen_14d                    --近14天714类app总打开次数                
,active_714_totalopen_24m                    --近二十四个月714类app总打开次数          
,active_714_totalopen_1m                     --近一个月714类app总打开次数              
,active_714_totalopen_12m                    --近十二个月714类app总打开次数            
,app_multiendcredit_installed_3m             --近三个月多头类app安装过个数             
,app_multiendcredit_installed_6m             --近六个月多头类app安装过个数             
,app_multiendcredit_installed_12m            --近十二个月多头类app安装过个数           
,app_multiendcredit_installed_24m            --近二十四个月多头类app安装过个数         
,active_multiendcredit_totaltime_7d          --近7天多头类app总使用时长（秒）          
,active_multiendcredit_totaltime_1m          --近一个月多头类app总使用时长（秒）       
,active_multiendcredit_totaltime_3m          --近三个月多头类app总使用时长（秒）       
,active_multiendcredit_totaltime_6m          --近六个月多头类app总使用时长（秒）       
,active_multiendcredit_totaltime_12m         --近十二个月多头类app总使用时长（秒）     
,active_multiendcredit_totaltime_24m         --近二十四个月多头类app总使用时长（秒）   
,load_time --数据加载时间
)
SELECT 
rowkey AS rowkey,
createdate AS createdate,
modifydate AS modifydate,
(CASE WHEN LENGTH(get_json_object(requestparams,"$.value")) = 11 THEN CONCAT(SUBSTR(get_json_object(requestparams,"$.value"),1,3),LPAD('',LENGTH(get_json_object(requestparams,"$.value"))-7,'*'), SUBSTR(get_json_object(requestparams,"$.value"),-4))
           ELSE get_json_object(requestparams,"$.value")
      END) AS value,
CASE 
	WHEN get_json_object(requestparams,"$.value") = "" OR get_json_object(requestparams,"$.value") IS NULL THEN get_json_object(requestparams,"$.value")
	ELSE MD5(get_json_object(requestparams,"$.value"))
	END AS phone_md5,
get_json_object(result,"$.data.App_SMALLLOAN_Uninstall_6M") AS app_smallloan_uninstall_6m,
get_json_object(result,"$.data.App_SMALLLOAN_Uninstall_3M") AS app_smallloan_uninstall_3m,
get_json_object(result,"$.data.App_SMALLLOAN_Uninstall_24M") AS app_smallloan_uninstall_24m,
get_json_object(result,"$.data.App_SMALLLOAN_Uninstall_1M") AS app_smallloan_uninstall_1m,
get_json_object(result,"$.data.App_SMALLLOAN_Uninstall_12M")AS app_smallloan_uninstall_12m,	
get_json_object(result,"$.data.App_SMALLLOAN_Installed_6M") AS app_smallloan_installed_6m,
get_json_object(result,"$.data.App_SMALLLOAN_Installed_3M") AS app_smallloan_installed_3m,
get_json_object(result,"$.data.App_SMALLLOAN_Installed_24M") AS app_smallloan_installed_24m,
get_json_object(result,"$.data.App_SMALLLOAN_Installed_1M") AS app_smallloan_installed_1m,
get_json_object(result,"$.data.App_SMALLLOAN_Installed_12M")AS app_smallloan_installed_12m,	
get_json_object(result,"$.data.App_FUTURES_Installed_6M") AS app_futures_installed_6m,
get_json_object(result,"$.data.App_FUTURES_Installed_12M") AS app_futures_installed_12m,
get_json_object(result,"$.data.App_BLACKMARKET_Uninstall_14d") AS app_blackmarket_uninstall_14d,	
get_json_object(result,"$.data.App_BLACKMARKET_Uninstall_7d") AS app_blackmarket_uninstall_7d,	
get_json_object(result,"$.data.App_BLACKMARKET_Uninstall_1M") AS app_blackmarket_uninstall_1m,	
get_json_object(result,"$.data.App_STOCK_Installed_12M") AS app_stock_installed_12m,
get_json_object(result,"$.data.App_LOANSUPERMARKET_Installed_6M") AS app_loansupermarket_installed_6m,	
get_json_object(result,"$.data.App_LOANSUPERMARKET_Installed_24M") AS app_loansupermarket_installed_24m,	
get_json_object(result,"$.data.App_LOANSUPERMARKET_Installed_12M") AS app_loansupermarket_installed_12m,
get_json_object(result,"$.data.App_COMPENSATION_Installed_3M") AS app_compensation_installed_3m,
get_json_object(result,"$.data.App_COMPENSATION_Installed_12M") AS app_compensation_installed_12m,
get_json_object(result,"$.data.App_P2P_Installed_6M") AS app_p2p_installed_6m,
get_json_object(result,"$.data.App_P2P_Installed_24M") AS app_p2p_installed_24m,
get_json_object(result,"$.data.App_P2P_Installed_12M") AS app_p2p_installed_12m,
get_json_object(result,"$.data.App_714_Uninstall_6M") AS app_714_uninstall_6m,
get_json_object(result,"$.data.App_714_Uninstall_3M") AS app_714_uninstall_3m,
get_json_object(result,"$.data.App_714_Uninstall_24M") AS app_714_uninstall_24m,
get_json_object(result,"$.data.App_714_Uninstall_12M") AS app_714_uninstall_12m,
get_json_object(result,"$.data.App_714_Installed_6M") AS app_714_installed_6m,
get_json_object(result,"$.data.App_714_Installed_3M") AS app_714_installed_3m,
get_json_object(result,"$.data.App_714_Installed_24M") AS app_714_installed_24m,
get_json_object(result,"$.data.App_714_Installed_12M") AS app_714_installed_12m,
get_json_object(result,"$.data.Active_SMALLLOAN_TotalTime_6M") AS active_smallloan_totaltime_6m,
get_json_object(result,"$.data.Active_SMALLLOAN_TotalTime_3M") AS active_smallloan_totaltime_3m,
get_json_object(result,"$.data.Active_SMALLLOAN_TotalTime_14d") AS active_smallloan_totaltime_14d,
get_json_object(result,"$.data.Active_SMALLLOAN_TotalTime_24M") AS active_smallloan_totaltime_24m,
get_json_object(result,"$.data.Active_SMALLLOAN_TotalTime_1M") AS active_smallloan_totaltime_1m,
get_json_object(result,"$.data.Active_SMALLLOAN_TotalTime_12M") AS active_smallloan_totaltime_12m,
get_json_object(result,"$.data.Active_SMALLLOAN_TotalOpen_6M") AS active_smallloan_totalopen_6m,
get_json_object(result,"$.data.Active_SMALLLOAN_TotalOpen_3M") AS active_smallloan_totalopen_3m,
get_json_object(result,"$.data.Active_SMALLLOAN_TotalOpen_14d") AS active_smallloan_totalopen_14d,
get_json_object(result,"$.data.Active_SMALLLOAN_TotalOpen_24M") AS active_smallloan_totalopen_24m,
get_json_object(result,"$.data.Active_SMALLLOAN_TotalOpen_1M") AS active_smallloan_totalopen_1m,
get_json_object(result,"$.data.Active_SMALLLOAN_TotalOpen_12M") AS active_smallloan_totalopen_12m,
get_json_object(result,"$.data.Active_BLACKMARKET_TotalTime_6M") AS active_blackmarket_totaltime_6m,
get_json_object(result,"$.data.Active_BLACKMARKET_TotalTime_7d") AS active_blackmarket_totaltime_7d,
get_json_object(result,"$.data.Active_BLACKMARKET_TotalTime_1M") AS active_blackmarket_totaltime_1m,
get_json_object(result,"$.data.Active_STOCK_TotalTime_12M") AS active_stock_totaltime_12m,
get_json_object(result,"$.data.Active_STOCK_TotalOpen_12M") AS active_stock_totalopen_12m,
get_json_object(result,"$.data.Active_LOANSUPERMARKET_TotalTime_6M") AS active_loansupermarket_totaltime_6m,
get_json_object(result,"$.data.Active_LOANSUPERMARKET_TotalTime_3M") AS active_loansupermarket_totaltime_3m,
get_json_object(result,"$.data.Active_LOANSUPERMARKET_TotalTime_24M") AS active_loansupermarket_totaltime_24m,
get_json_object(result,"$.data.Active_LOANSUPERMARKET_TotalTime_1M") AS active_loansupermarket_totaltime_1m,
get_json_object(result,"$.data.Active_LOANSUPERMARKET_TotalTime_12M") AS active_loansupermarket_totaltime_12m,
get_json_object(result,"$.data.Active_GAMBLING_TotalTime_6M") AS active_gambling_totaltime_6m,
get_json_object(result,"$.data.Active_GAMBLING_TotalTime_3M") AS active_gambling_totaltime_3m,
get_json_object(result,"$.data.Active_GAMBLING_TotalTime_24M") AS active_gambling_totaltime_24m,
get_json_object(result,"$.data.Active_GAMBLING_TotalTime_12M") AS active_gambling_totaltime_12m,
get_json_object(result,"$.data.Active_GAMBLING_TotalOpen_6M") AS active_gambling_totalopen_6m,
get_json_object(result,"$.data.Active_GAMBLING_TotalOpen_3M") AS active_gambling_totalopen_3m,
get_json_object(result,"$.data.Active_GAMBLING_TotalOpen_24M") AS active_gambling_totalopen_24m,
get_json_object(result,"$.data.Active_GAMBLING_TotalOpen_12M") AS active_gambling_totalopen_12m,
get_json_object(result,"$.data.Active_P2P_TotalTime_6M") AS active_p2p_totaltime_6m,
get_json_object(result,"$.data.Active_P2P_TotalTime_3M") AS active_p2p_totaltime_3m,
get_json_object(result,"$.data.Active_P2P_TotalTime_24M") AS active_p2p_totaltime_24m,
get_json_object(result,"$.data.Active_P2P_TotalTime_12M") AS active_p2p_totaltime_12m,
get_json_object(result,"$.data.Active_714_TotalTime_6M") AS active_714_totaltime_6m,
get_json_object(result,"$.data.Active_714_TotalTime_3M") AS active_714_totaltime_3m,
get_json_object(result,"$.data.Active_714_TotalTime_14d") AS active_714_totaltime_14d,
get_json_object(result,"$.data.Active_714_TotalTime_24M") AS active_714_totaltime_24m,
get_json_object(result,"$.data.Active_714_TotalTime_1M") AS active_714_totaltime_1m,
get_json_object(result,"$.data.Active_714_TotalTime_12M") AS active_714_totaltime_12m,
get_json_object(result,"$.data.Active_714_TotalOpen_6M") AS active_714_totalopen_6m,
get_json_object(result,"$.data.Active_714_TotalOpen_3M") AS active_714_totalopen_3m,
get_json_object(result,"$.data.Active_714_TotalOpen_14d") AS active_714_totalopen_14d,
get_json_object(result,"$.data.Active_714_TotalOpen_24M") AS active_714_totalopen_24m,
get_json_object(result,"$.data.Active_714_TotalOpen_1M") AS active_714_totalopen_1m,
get_json_object(result,"$.data.Active_714_TotalOpen_12M") AS active_714_totalopen_12m,
get_json_object(result,"$.data.App_MULTIENDCREDIT_Installed_3M") AS app_multiendcredit_installed_3m,
get_json_object(result,"$.data.App_MULTIENDCREDIT_Installed_6M") AS app_multiendcredit_installed_6m,
get_json_object(result,"$.data.App_MULTIENDCREDIT_Installed_12M") AS app_multiendcredit_installed_12m,
get_json_object(result,"$.data.App_MULTIENDCREDIT_Installed_24M") AS app_multiendcredit_installed_24m,
get_json_object(result,"$.data.Active_MULTIENDCREDIT_TotalTime_7d") AS active_multiendcredit_totaltime_7d,
get_json_object(result,"$.data.Active_MULTIENDCREDIT_TotalTime_1M") AS active_multiendcredit_totaltime_1m,
get_json_object(result,"$.data.Active_MULTIENDCREDIT_TotalTime_3M") AS active_multiendcredit_totaltime_3m,
get_json_object(result,"$.data.Active_MULTIENDCREDIT_TotalTime_6M") AS active_multiendcredit_totaltime_6m,
get_json_object(result,"$.data.Active_MULTIENDCREDIT_TotalTime_12M") AS active_multiendcredit_totaltime_12m,
get_json_object(result,"$.data.Active_MULTIENDCREDIT_TotalTime_24M") AS active_multiendcredit_totaltime_24m,
from_unixtime(unix_timestamp()) as load_time				--数据加载日期
FROM std.sp_hbase_dy_jiguang_jmm_factors_f t
WHERE  1=1 
-- AND substr(createdate,1,10) = '${hivevar:load_dat}'
;
--输出加工完成事件

INSERT OVERWRITE  DIRECTORY '/user/etl/ctl/smart/datagateway/OK/${hivevar:load_dat}/extinfo_dy_jiguang_jmm_factors_f' SELECT '';

--日志记录
INSERT INTO pdm.job_log_detail (data_date,tab_title,tab_name,job_step,job_time,job_info)
SELECT '${hivevar:load_dat}','datagateway','extinfo_dy_jiguang_jmm_factors_f','99',current_timestamp(),'end';
