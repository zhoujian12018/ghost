DROP TABLE IF EXISTS dv.app_user_behavior_basic;
CREATE TABLE IF NOT EXISTS IF NOT EXISTS `dv.app_user_behavior_basic`(
  `loadtime` string COMMENT '数据入库时间', 
  `id` string COMMENT '唯一标识', 
  `s_id` string COMMENT 'sessionID', 
  `s_login_id` string COMMENT 'sessionlogin', 
  `s_login_st` string COMMENT '登录时间', 
  `idc_md5` string COMMENT '用户身份证MD5', 
  `mobile_md5` string COMMENT '用户手机号MD5', 
  `device_u` string COMMENT '原生设备ID', 
  `device_x` string COMMENT '芯盾设备ID', 
  `app_id` string COMMENT '应用ID', 
  `app_name` string COMMENT '应用名', 
  `app_v` string COMMENT '内部应用版本', 
  `product_id` string COMMENT '内部产品 ID', 
  `product_name` string COMMENT '内部产品名', 
  `product_v` string COMMENT '产品版本', 
  `extra` string COMMENT '补充信息', 
  `req_x` string COMMENT '补充信息', 
  `s_timestamp_c` string COMMENT 'clienttime', 
  `s_timestamp_s` string COMMENT 'servertime', 
  `unique_id` string COMMENT '设备唯一标识', 
  `device_model` string COMMENT '设备标识', 
  `device_name` string COMMENT '设备名', 
  `brand` string COMMENT '品牌', 
  `manufacturer` string COMMENT '厂商', 
  `platform` string COMMENT '平台', 
  `os` string COMMENT '系统', 
  `os_v` string COMMENT '系统版本', 
  `screen_w` string COMMENT '屏幕宽度', 
  `screen_h` string COMMENT '屏幕高度', 
  `carrier` string COMMENT '运营商', 
  `network` string COMMENT 'wifi 状态', 
  `ip` string COMMENT 'ip 地址', 
  `mac` string COMMENT 'mac 地址', 
  `package_name_ins` string COMMENT '包名', 
  `ins_t_first` string COMMENT '应用安装完成时的时间', 
  `update_t_last` string COMMENT '应用最近一次更新时间', 
  `build_v` string COMMENT '应用构建时的版本', 
  `emulator` string COMMENT '应用是否运行在模拟器', 
  `codename` string COMMENT '版本代码', 
  `gps_on` string COMMENT 'GPS状态', 
  `lola_btn` string COMMENT '经纬度弹框按钮', 
  `location` string COMMENT '经度', 
  `lo` string COMMENT '经度', 
  `la` string COMMENT '纬度', 
  `country` string COMMENT '国家', 
  `province` string COMMENT '省份', 
  `city` string COMMENT '城市', 
  `xd_request_id` string COMMENT 'uuid', 
  `xd_devid` string COMMENT 'xd设备id', 
  `xd_devfp` string COMMENT 'xd设备id_sdk', 
  `xd_android_id` string COMMENT 'android_id', 
  `xd_device_model` string COMMENT '设备标识', 
  `xd_device_name` string COMMENT '设备名', 
  `xd_brand` string COMMENT '品牌', 
  `xd_manufacturer` string COMMENT '厂商', 
  `xd_platform` string COMMENT '平台', 
  `xd_os` string COMMENT '系统', 
  `xd_os_v` string COMMENT '系统版本', 
  `xd_screen_w` string COMMENT '屏幕宽度', 
  `xd_screen_h` string COMMENT '屏幕高度', 
  `xd_carrier` string COMMENT '运营商', 
  `xd_network` string COMMENT 'wifi 类型', 
  `xd_ip` string COMMENT 'ip 地址', 
  `xd_mac` string COMMENT 'mac 地址', 
  `xd_package_name_ins` string COMMENT '包名', 
  `xd_build_v` string COMMENT '应用构建时的版本', 
  `xd_emulator` string COMMENT '应用是否运行在模拟器', 
  `xd_codename` string COMMENT '版本代码', 
  `xd_lola_btn` string COMMENT 'GPS状态', 
  `xd_location` string COMMENT '经度', 
  `xd_lo` string COMMENT '经度', 
  `xd_la` string COMMENT '纬度', 
  `xd_country` string COMMENT '国家', 
  `xd_province` string COMMENT '省份', 
  `xd_city` string COMMENT '城市', 
  `e_timestamp` string COMMENT '事件发生时间', 
  `busi_scenario` string COMMENT '场景 授信、用信、还款等', 
  `e_type` string COMMENT '事件类型 1页面  2控件', 
  `action` string COMMENT '事件动作 1进入  2离开', 
  `page_id` string COMMENT '页面id', 
  `page_url` string COMMENT '页面路径', 
  `page_title` string COMMENT '页面title', 
  `c_id` string COMMENT '组件id', 
  `c_title` string COMMENT '组件title', 
  `c_type` string COMMENT '组件类型', 
  `value` string COMMENT '组件的值', 
  `stickup` string COMMENT '是否是粘贴行为', 
  `event_extra` string COMMENT 'The extra data for event', 
  `pop` string COMMENT '是否返回', 
  `cust_md5` string COMMENT '会员MD5号', 
  `acct_status` string COMMENT '账户状态', 
  `review_status` string COMMENT '证件更新状态')
COMMENT 'app用户行为基础信息表'
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.serde2.lazy.LazySimpleSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.mapred.TextInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.HiveIgnoreKeyTextOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/dv/app_user_behavior_basic'
TBLPROPERTIES (
  'COLUMN_STATS_ACCURATE'='true', 
  'last_modified_by'='etl', 
  'last_modified_time'='1669704831', 
  'numFiles'='864', 
  'numRows'='0', 
  'rawDataSize'='0', 
  'totalSize'='447620390', 
  'transient_lastDdlTime'='1692734453')
DROP TABLE IF EXISTS dv.city_info;
DROP TABLE IF EXISTS dv.city_info;
CREATE TABLE IF NOT EXISTS IF NOT EXISTS `dv.city_info`(
  `id` bigint COMMENT 'ID', 
  `city_district_code` varchar(10) COMMENT '区县城市吗', 
  `city_district` varchar(100) COMMENT '区县', 
  `create_username` varchar(28) COMMENT '创建人', 
  `create_userid` bigint COMMENT '创建人ID', 
  `create_date` timestamp COMMENT '创建时间', 
  `modify_userid` bigint COMMENT '修改人ID', 
  `modify_username` varchar(20) COMMENT '修改人', 
  `modify_date` timestamp COMMENT '修改时间')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.serde2.lazy.LazySimpleSerDe' 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.mapred.TextInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.HiveIgnoreKeyTextOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/dv/city_info'
TBLPROPERTIES (
  'COLUMN_STATS_ACCURATE'='true', 
  'numFiles'='1', 
  'numRows'='3508', 
  'rawDataSize'='198594', 
  'totalSize'='202102', 
  'transient_lastDdlTime'='1546917206')
DROP TABLE IF EXISTS dv.ext_stage_access_basic_info_si;
DROP TABLE IF EXISTS dv.ext_stage_access_basic_info_si;
CREATE EXTERNAL TABLE IF NOT EXISTS IF NOT EXISTS `dv.ext_stage_access_basic_info_si`(
  `load_time` string COMMENT '数据加载时间', 
  `id` string COMMENT '基本信息主键：uuid', 
  `device_id` string COMMENT '设备唯一编号', 
  `platform` string COMMENT '平台类型：1:平台、2:h5、3:app', 
  `user_id` string COMMENT '会员账号', 
  `source_type` string COMMENT '渠道来源', 
  `product_id` string COMMENT 'h5产品id', 
  `product_name` string COMMENT '产品名称', 
  `product_version` string COMMENT '产品版本', 
  `session_id` string COMMENT '页面的sessionId', 
  `device_model` string COMMENT '手机型号', 
  `manuafacture` string COMMENT '手机厂商', 
  `browser_version` string COMMENT '浏览器版本', 
  `browser_name` string COMMENT '浏览器名称', 
  `os_version` string COMMENT '设备系统版本号', 
  `os` string COMMENT '设备系统：1: ios、2: Android、3: winphone', 
  `carrier` string COMMENT '通讯供应商', 
  `wifi` string COMMENT '无线wifi/3G/4G', 
  `ip` string COMMENT 'ip地址', 
  `mac` string COMMENT '设备mac地址', 
  `sceen_w` decimal(38,8) COMMENT '屏宽', 
  `sceen_h` decimal(38,8) COMMENT '屏高', 
  `lo` decimal(38,8) COMMENT '经度', 
  `la` decimal(38,8) COMMENT '纬度', 
  `country` string COMMENT '国家', 
  `city` string COMMENT '城市', 
  `timestamp_0` string COMMENT '当前时间戳', 
  `region` string COMMENT '地区', 
  `user_id_ext` string COMMENT '商户侧ID', 
  `pid` string COMMENT '产品标识id(与product_name有对应关系）', 
  `fsession` string COMMENT '前端设备指纹代替码', 
  `f_id` string COMMENT '前端设备指纹代替码uuid（生成参与唯一数据计算标志id）', 
  `user_agent` string COMMENT '前端客户端浏览器信息等', 
  `device_sn` string COMMENT '由device_id,f_session,f_id 联合生成的关联主键', 
  `session_id_one` string COMMENT '会话参数', 
  `cust_no_orig` string COMMENT '会员号', 
  `order_sn` string COMMENT '流水线号', 
  `sys_v` string COMMENT '系统版本号', 
  `device_x` string COMMENT '芯盾_设备id', 
  `req_x` string COMMENT '芯盾_requestid', 
  `ip_x` string COMMENT '芯盾_ip', 
  `mc` string COMMENT '营销码', 
  `sc` string COMMENT '场景码', 
  `seat` string COMMENT '橱窗位')
COMMENT '用户行为采集_基本信息表_T日增量外部表'
PARTITIONED BY ( 
  `incr_data_date` varchar(10) COMMENT '数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.serde2.lazy.LazySimpleSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.mapred.TextInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.HiveIgnoreKeyTextOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/dv/ext_stage_access_basic_info_si'
TBLPROPERTIES (
  'transient_lastDdlTime'='1691480265')
DROP TABLE IF EXISTS dv.ext_stage_access_track_info_si;
DROP TABLE IF EXISTS dv.ext_stage_access_track_info_si;
CREATE EXTERNAL TABLE IF NOT EXISTS IF NOT EXISTS `dv.ext_stage_access_track_info_si`(
  `load_time` string COMMENT '数据加载时间', 
  `id` string COMMENT '行为信息主键：uuid', 
  `fk_basic` string COMMENT '基本信息主键：access_basic_info.uuid', 
  `type_0` string COMMENT '类型：1：页面、2：控件', 
  `page_id` string COMMENT '页面id:框架成面生成，域名+页面路由', 
  `page_name` string COMMENT '页面名称', 
  `control_type` string COMMENT '1：进入、2：离开', 
  `current_url` string COMMENT '当前url', 
  `source_url` string COMMENT '来源url', 
  `c_title` string COMMENT '组件标题', 
  `btn_id` string COMMENT '组件id 框架成面生成，page_id+组件类型+title+顺序', 
  `btn_name` string COMMENT '仅控件有', 
  `btn_value` string COMMENT '控件值', 
  `stickup` string COMMENT '1：粘贴行为', 
  `timestamp_0` string COMMENT '当前时间戳', 
  `extra` string COMMENT '自定义内容', 
  `rn` string COMMENT '轨迹顺序号', 
  `basic_timestamp` string COMMENT '数据上报时间戳(基本信息时间戳)：access_basic_info.timestamp', 
  `timestamp_s` string COMMENT '以服务器时间为基准的触点时间', 
  `timestamp_cint` string COMMENT '客户端初始化时间', 
  `pop` string COMMENT '标记是否返回', 
  `pn` string COMMENT '页面描述名称')
COMMENT '用户行为采集_行为（轨迹）数据表_T日增量外部表'
PARTITIONED BY ( 
  `incr_data_date` varchar(10) COMMENT '数据日期')
ROW FORMAT SERDE 
  'org.apache.hadoop.hive.serde2.lazy.LazySimpleSerDe' 
WITH SERDEPROPERTIES ( 
  'field.delim'='\u0001', 
  'serialization.format'='\u0001') 
STORED AS INPUTFORMAT 
  'org.apache.hadoop.mapred.TextInputFormat' 
OUTPUTFORMAT 
  'org.apache.hadoop.hive.ql.io.HiveIgnoreKeyTextOutputFormat'
LOCATION
  'hdfs://nameservice1/dw/dv/dv/ext_stage_access_track_info_si'
TBLPROPERTIES (
  'transient_lastDdlTime'='1691480268')
;
