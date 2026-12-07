import random
import time
import pymysql
import string
import datetime

def getseq_id(n):
    seq_id = 10001 + n
    return str(seq_id)

def getapply_type():
    return random.choice([0,1])

with open('stage_risk_extinfo_risk_decision_risk_decision_rule_data_all_i.txt',mode='w',encoding='utf-8') as f:
    i = 1
    count = 100000
    while i < count:
        id = i+1
        seq_id = getseq_id(i)
        apply_id = getseq_id(i)
        product_no = getseq_id(i)
        scene_no = getseq_id(i)
        apply_type = getapply_type()
        rule_data = {
	"data": [
		{
			"hit": 0,
			"name": "身份证有效期",
			"uuid": "879c9b9c7d5c457785cb85b7f6e65af1",
			"round": "round_1",
			"testRun": 0,
			"customId": "MUFXUI0107_1",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_当前场景类型",
					"systemField": "S_S_FM99af_scene_al",
					"originalName": "af_scene_al"
				},
				{
					"src": "VAR",
					"data": "9999.0",
					"type": "systemField",
					"description": "富民变量_身份证有效期",
					"systemField": "S_N_FM99af_idcard_term",
					"originalName": "af_idcard_term"
				}
			],
			"policyName": "安全网公共模块_身份核验_AF100001_4"
		},
		{
			"hit": 0,
			"name": "人行联网核查不通过(原码)",
			"uuid": "ae3fd37f6389455d8a626f6ff3b81acc",
			"round": "round_1",
			"testRun": 0,
			"customId": "MUFXUI0102_1",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_人行联网核查（人行原码）",
					"systemField": "S_F_FM99rh_identity_verification_hx",
					"originalName": "rh_identity_verification_hx"
				}
			],
			"policyName": "安全网公共模块_身份核验_AF100001_1"
		},
		{
			"hit": 0,
			"name": "客户不在好采贷渠道准入名单内",
			"uuid": "cb2b9a6fca334fefa22db09e5a66353d",
			"round": "round_2",
			"testRun": 0,
			"customId": "MUFXUI0201_8",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "8010110066",
					"type": "systemField",
					"description": "富民变量_进件产品编号",
					"systemField": "S_S_FM99product_no",
					"originalName": "product_no"
				},
				{
					"src": "VAR",
					"data": "805504",
					"type": "systemField",
					"description": "富民变量_渠道管理_营销渠道号",
					"systemField": "S_S_FM99saleschannelnumber_qdgl",
					"originalName": "saleschannelnumber_qdgl"
				},
				{
					"data": "060401",
					"type": "systemField",
					"description": "场景编号",
					"systemField": "S_S_SCENENO"
				}
			],
			"policyName": "安全网公共模块_准入挡板_AF100002_1"
		},
		{
			"hit": 0,
			"name": "客户不在富税贷渠道准入名单内",
			"uuid": "9e2c1f2c32cc4788b76f910646123396",
			"round": "round_2",
			"testRun": 0,
			"customId": "MUFXUI0201_9",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "8010110066",
					"type": "systemField",
					"description": "富民变量_进件产品编号",
					"systemField": "S_S_FM99product_no",
					"originalName": "product_no"
				},
				{
					"src": "VAR",
					"data": "805504",
					"type": "systemField",
					"description": "富民变量_渠道管理_营销渠道号",
					"systemField": "S_S_FM99saleschannelnumber_qdgl",
					"originalName": "saleschannelnumber_qdgl"
				},
				{
					"data": "060401",
					"type": "systemField",
					"description": "场景编号",
					"systemField": "S_S_SCENENO"
				}
			],
			"policyName": "安全网公共模块_准入挡板_AF100002_1"
		},
		{
			"hit": 0,
			"name": "手机小号",
			"uuid": "f5230a75f8874fb48b00df6a9203f9d9",
			"round": "round_2",
			"testRun": 0,
			"customId": "MUFXUI0201_1",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"data": "158",
					"type": "systemField",
					"description": "申请人手机号前3位",
					"systemField": "S_S_MOBINO3"
				}
			],
			"policyName": "安全网公共模块_准入挡板_AF100002_1"
		},
		{
			"hit": 0,
			"name": "当前产品有在贷",
			"uuid": "edb7fcdfcbbb4d9daaa7129217b18f49",
			"round": "round_2",
			"testRun": 0,
			"customId": "MUFXAP0201_1",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_当前产品有在贷",
					"systemField": "S_N_FM99af_cust_product_os",
					"originalName": "af_cust_product_os"
				}
			],
			"policyName": "安全网公共模块_准入挡板_AF100002_1"
		},
		{
			"hit": 0,
			"name": "当前产品审批中",
			"uuid": "e6177b261e8b4fd4b2883add2aa79676",
			"round": "round_2",
			"testRun": 0,
			"customId": "MUFXAP0201_2",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_当前产品（授信）审批中",
					"systemField": "S_N_FM99af_cust_product_approving",
					"originalName": "af_cust_product_approving"
				}
			],
			"policyName": "安全网公共模块_准入挡板_AF100002_1"
		},
		{
			"hit": 0,
			"name": "当前产品提现/消费中",
			"uuid": "fa1b88f946aa4eb097b4b8c134fc430d",
			"round": "round_2",
			"testRun": 0,
			"customId": "MUFXAP0201_3",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_当前产品提现/消费中",
					"systemField": "S_N_FM99af_cust_product_cashing",
					"originalName": "af_cust_product_cashing"
				}
			],
			"policyName": "安全网公共模块_准入挡板_AF100002_1"
		},
		{
			"hit": 0,
			"name": "身份证号归属地属于高风险区域",
			"uuid": "5c356b6721644ed5b7c6c9e9a7ca89b5",
			"round": "round_2",
			"testRun": 0,
			"customId": "MUFXUI0201_3",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_身份证号归属地属于高风险区域（反欺诈）",
					"systemField": "S_N_FM99af_idcard_highriskleveldis",
					"originalName": "af_idcard_highriskleveldis"
				},
				{
					"src": "VAR",
					"data": "B",
					"type": "systemField",
					"description": "富民变量_信贷产品类型",
					"systemField": "S_S_FM99af_producttype",
					"originalName": "af_producttype"
				},
				{
					"data": "8010110066",
					"type": "systemField",
					"description": "产品编码",
					"systemField": "S_S_PRODUCTNO"
				}
			],
			"policyName": "安全网公共模块_准入挡板_AF100002_1"
		},
		{
			"hit": 0,
			"name": "申请时间校验",
			"uuid": "d6d1d1f1886e4d7598f72e203e94633e",
			"round": "round_3",
			"testRun": 0,
			"customId": "PSCYUI01_001",
			"riskType": "risk_default",
			"ruleData": [
				{
					"data": "1456",
					"type": "systemField",
					"description": "进件时间HHmm",
					"systemField": "C_N_applyTimeHHmm"
				}
			],
			"policyName": "轮次3_2_风控系统规则"
		},
		{
			"hit": 0,
			"name": "年龄不在准入区间",
			"uuid": "d3d0a8dfa0c14eac93b76c615d9e2a71",
			"round": "round_3",
			"testRun": 0,
			"customId": "PSCYUI01_002",
			"riskType": "risk_default",
			"ruleData": [
				{
					"src": "VAR",
					"data": "31",
					"type": "systemField",
					"description": "富民变量_年龄(周岁)",
					"systemField": "S_F_FM99idcard_age",
					"originalName": "idcard_age"
				}
			],
			"policyName": "轮次3_2_风控系统规则"
		},
		{
			"hit": 0,
			"name": "客户当前在我行该产品有授信额度或在贷余额",
			"uuid": "2e2f1ec3ae5a4256a5ecb8f71509ec74",
			"round": "round_3",
			"testRun": 0,
			"customId": "PSCYUI01_003",
			"riskType": "risk_default",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_用户在本产品上在贷余额",
					"systemField": "S_F_FM99cust_loanbal_on_curr_prod",
					"originalName": "cust_loanbal_on_curr_prod"
				},
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_客户在本产品当前生效的授信额度",
					"systemField": "S_F_FM99cust_effict_aply_of_crdt",
					"originalName": "cust_effict_aply_of_crdt"
				}
			],
			"policyName": "轮次3_2_风控系统规则"
		},
		{
			"hit": 0,
			"name": "企业富税贷产品申请中",
			"uuid": "4baa56d3b63f4f9eabcc22455ae67d74",
			"round": "round_3",
			"testRun": 0,
			"customId": "PSCYUI01_004",
			"riskType": "risk_default",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_该企业当前在富税贷和富业贷上已申请笔数",
					"systemField": "S_F_FM99fsd_enterprise_aply_count",
					"originalName": "fsd_enterprise_aply_count"
				}
			],
			"policyName": "轮次3_2_风控系统规则"
		},
		{
			"hit": 0,
			"name": "企业历史已使用额度",
			"uuid": "a1e592e63f324b7294c57783362bcada",
			"round": "round_3",
			"testRun": 0,
			"customId": "PSCYUI01_005",
			"riskType": "risk_default",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_该申请客户(企业)在富税贷和富业贷已有额度",
					"systemField": "S_F_FM99fsd_enterprise_effict_aply_of_crdt",
					"originalName": "fsd_enterprise_effict_aply_of_crdt"
				}
			],
			"policyName": "轮次3_2_风控系统规则"
		},
		{
			"hit": 0,
			"name": "渠道来源为空",
			"uuid": "d31107775092451eb3a3c77a4e90dd41",
			"round": "round_3",
			"testRun": 0,
			"customId": "PSCYUI01_006",
			"riskType": "risk_default",
			"ruleData": [
				{
					"src": "VAR",
					"data": "WFQ",
					"type": "systemField",
					"description": "富民变量_富税贷税务数据源",
					"systemField": "S_S_FM99fsd_sw_datasrc",
					"originalName": "fsd_sw_datasrc"
				}
			],
			"policyName": "轮次3_2_风控系统规则"
		},
		{
			"hit": 0,
			"name": "客户在我行自营产品有展期拒绝",
			"uuid": "cbba0e64821d4a358915b7817212b2ef",
			"round": "round_3",
			"testRun": 0,
			"customId": "PSCYUI01_007",
			"riskType": "risk_default",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_客户是否在我行（自营产品）有展期",
					"systemField": "S_N_FM99cust_isextend",
					"originalName": "cust_isextend"
				}
			],
			"policyName": "轮次3_2_风控系统规则"
		},
		{
			"hit": 0,
			"name": "逾期_接口调用失败_Retry",
			"uuid": "b11e207dc2fa4196b06f62d9fcc00b28",
			"round": "round_3",
			"testRun": 0,
			"customId": "MUCXUI0101001",
			"riskType": "risk_default",
			"ruleData": [
				{
					"src": "VARSRV",
					"type": "systemField",
					"description": "接口状态_贷中历史逾期",
					"systemField": "S_N_FM99SRVon_loan_history_overdue_information_flag",
					"originalName": "on_loan_history_overdue_information_flag"
				},
				{
					"src": "VARSRV",
					"type": "systemField",
					"description": "接口状态_优享贷接口查询",
					"systemField": "S_N_FM99SRVon_loan_yxd_record_flag",
					"originalName": "on_loan_yxd_record_flag"
				}
			],
			"policyName": "历史逾期_OVRD_HC_0001"
		},
		{
			"hit": 0,
			"name": "逾期_客户在行内当前逾期_RJ_H",
			"uuid": "0775d27d9b2e486f86a1670566bffcee",
			"round": "round_3",
			"testRun": 0,
			"customId": "MUCXUI0101002",
			"riskType": "risk_default",
			"ruleData": [
				{
					"src": "VARSRV",
					"data": "1",
					"type": "systemField",
					"description": "接口状态_贷中历史逾期",
					"systemField": "S_N_FM99SRVon_loan_history_overdue_information_flag",
					"originalName": "on_loan_history_overdue_information_flag"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_所有风控产品下当前逾期未还本金",
					"systemField": "S_F_FM99allprdc_cur_ovrd_unpd_amt",
					"originalName": "allprdc_cur_ovrd_unpd_amt"
				}
			],
			"policyName": "历史逾期_OVRD_HC_0002"
		},
		{
			"hit": 0,
			"name": "逾期_客户曾在我行全产品历史逾期天数过长_RJ_H",
			"uuid": "5b1d1b9f4d56411e9aba31177ef61ede",
			"round": "round_3",
			"testRun": 0,
			"customId": "MUCXUI0101003",
			"riskType": "risk_default",
			"ruleData": [
				{
					"src": "VARSRV",
					"data": "1",
					"type": "systemField",
					"description": "接口状态_贷中历史逾期",
					"systemField": "S_N_FM99SRVon_loan_history_overdue_information_flag",
					"originalName": "on_loan_history_overdue_information_flag"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_所有风控产品下历史最大逾期天数",
					"systemField": "S_N_FM99allprdc_histovrd_max_days",
					"originalName": "allprdc_histovrd_max_days"
				}
			],
			"policyName": "历史逾期_OVRD_HC_0003"
		},
		{
			"hit": 0,
			"name": "逾期_客户在行内当前逾期_RJ_H",
			"uuid": "ad6b54a123b549cc93ee3a0a2af78019",
			"round": "round_3",
			"testRun": 0,
			"customId": "MUCXUI0101004",
			"riskType": "risk_default",
			"ruleData": [
				{
					"src": "VARSRV",
					"data": "1",
					"type": "systemField",
					"description": "接口状态_贷中历史逾期",
					"systemField": "S_N_FM99SRVon_loan_history_overdue_information_flag",
					"originalName": "on_loan_history_overdue_information_flag"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_所有风控产品下历史最大逾期天数",
					"systemField": "S_N_FM99allprdc_histovrd_max_days",
					"originalName": "allprdc_histovrd_max_days"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_所有风控产品下当前逾期未还本金",
					"systemField": "S_F_FM99allprdc_cur_ovrd_unpd_amt",
					"originalName": "allprdc_cur_ovrd_unpd_amt"
				}
			],
			"policyName": "历史逾期_OVRD_HC_0004"
		},
		{
			"hit": 0,
			"name": "逾期_客户曾在我行全产品逾期天数>7天且历史逾期余额过大_RJ_H",
			"uuid": "85b1a3fc48b74f0e9192df7ce1522a42",
			"round": "round_3",
			"testRun": 0,
			"customId": "MUCXUI0101005",
			"riskType": "risk_default",
			"ruleData": [
				{
					"src": "VARSRV",
					"data": "1",
					"type": "systemField",
					"description": "接口状态_贷中历史逾期",
					"systemField": "S_N_FM99SRVon_loan_history_overdue_information_flag",
					"originalName": "on_loan_history_overdue_information_flag"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_所有风控产品下历史最大逾期天数",
					"systemField": "S_N_FM99allprdc_histovrd_max_days",
					"originalName": "allprdc_histovrd_max_days"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_所有风控产品下贷款本金余额",
					"systemField": "S_F_FM99allprdc_loan_cptl_bal",
					"originalName": "allprdc_loan_cptl_bal"
				}
			],
			"policyName": "历史逾期_OVRD_HC_0004"
		},
		{
			"hit": 0,
			"name": "逾期_是否曾经发生过代偿_RJ_H",
			"uuid": "e697e37d2c104f1aae09836da9fc06c1",
			"round": "round_3",
			"testRun": 0,
			"customId": "MUCXUI0101006",
			"riskType": "risk_default",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_是否曾经发生过代偿",
					"systemField": "S_S_FM99is_compn",
					"originalName": "is_compn"
				},
				{
					"src": "VARSRV",
					"data": "1",
					"type": "systemField",
					"description": "接口状态_优享贷接口查询",
					"systemField": "S_N_FM99SRVon_loan_yxd_record_flag",
					"originalName": "on_loan_yxd_record_flag"
				}
			],
			"policyName": "历史逾期_OVRD_HC_0005"
		},
		{
			"hit": 0,
			"name": "逾期_是否曾经发生过核销_RJ_H",
			"uuid": "274ca425e8ca4eda822ca654e7ac12e4",
			"round": "round_3",
			"testRun": 0,
			"customId": "MUCXUI0101007",
			"riskType": "risk_default",
			"ruleData": [
				{
					"src": "VARSRV",
					"data": "1",
					"type": "systemField",
					"description": "接口状态_优享贷接口查询",
					"systemField": "S_N_FM99SRVon_loan_yxd_record_flag",
					"originalName": "on_loan_yxd_record_flag"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_是否发生过核销",
					"systemField": "S_S_FM99is_write_off",
					"originalName": "is_write_off"
				}
			],
			"policyName": "历史逾期_OVRD_HC_0006"
		},
		{
			"hit": 0,
			"name": "同一授信的芯盾设备7天内关联的授信客户数",
			"uuid": "08ab5ff3aaf04bb281fc3f953cdfc1d7",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_1",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_af_samedev_difcust_7d_cnt_q",
					"systemField": "S_N_FM99af_samedev_difcust_7d_cnt_q",
					"originalName": "af_samedev_difcust_7d_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一授信的芯盾设备30天内关联的授信客户数",
			"uuid": "0988b9cacea84140bfd1d1d28aca8438",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_2",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_af_samedev_difcust_30d_cnt_q",
					"systemField": "S_N_FM99af_samedev_difcust_30d_cnt_q",
					"originalName": "af_samedev_difcust_30d_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一授信的芯盾设备90天内关联授信的客户数",
			"uuid": "1b042dbeb6c2478b85e0053d10092330",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_3",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_af_samedev_difcust_90d_cnt_q",
					"systemField": "S_N_FM99af_samedev_difcust_90d_cnt_q",
					"originalName": "af_samedev_difcust_90d_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一授信的芯盾设备360天内关联的授信客户数",
			"uuid": "cc0f2f8b26c34073876fb8d5f77dd764",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_4",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_af_samedev_difcust_360d_cnt_q",
					"systemField": "S_N_FM99af_samedev_difcust_360d_cnt_q",
					"originalName": "af_samedev_difcust_360d_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "15分钟内距离当前授信的定位地址500米以内的申贷人数",
			"uuid": "245bd55b8fd04f07acdbfbbd7a036431",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_1",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_af_15min_quota_500m_xdgps_cnt_q",
					"systemField": "S_N_FM99af_15min_quota_500m_xdgps_cnt_q",
					"originalName": "af_15min_quota_500m_xdgps_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "1小时内距离当前授信定位地址500米以内的申贷人数",
			"uuid": "67620b7255b74a578b87c9ba9d7ca252",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_2",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_af_1h_quota_500m_xdgps_cnt_q",
					"systemField": "S_N_FM99af_1h_quota_500m_xdgps_cnt_q",
					"originalName": "af_1h_quota_500m_xdgps_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "24小时内距离当前授信定位地址500米以内的申贷人数",
			"uuid": "b26a4f52b7ea442db3aff3af00c43677",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_3",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_af_24h_quota_500m_xdgps_cnt_q",
					"systemField": "S_N_FM99af_24h_quota_500m_xdgps_cnt_q",
					"originalName": "af_24h_quota_500m_xdgps_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "3天内距离当前授信定位地址500米以内的申贷人数",
			"uuid": "9da2904df946451a84d0a9e6d2bbc882",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_4",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_af_3days_quota_500m_xdgps_cnt_q",
					"systemField": "S_N_FM99af_3days_quota_500m_xdgps_cnt_q",
					"originalName": "af_3days_quota_500m_xdgps_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "7天内距离当前授信定位地址500米以内的申贷人数",
			"uuid": "2be230ede5df4ee2841b46df2988795b",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_5",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_af_7days_quota_500m_xdgps_cnt_q",
					"systemField": "S_N_FM99af_7days_quota_500m_xdgps_cnt_q",
					"originalName": "af_7days_quota_500m_xdgps_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "30天内距离当前授信定位地址500米以内的申贷人数",
			"uuid": "6de67b1a2bcb455ab4fe78c25d00b4e6",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_6",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_af_30d_quota_500m_xdgps_cnt_q",
					"systemField": "S_N_FM99af_30d_quota_500m_xdgps_cnt_q",
					"originalName": "af_30d_quota_500m_xdgps_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "10min内同一设备关联授信申请次数",
			"uuid": "80aff292e8134a0fb2e820106ebd11ec",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_5",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_10min内同一设备关联授信申请次数",
					"systemField": "S_N_FM99af_samedev_apply_10min_cnt",
					"originalName": "af_samedev_apply_10min_cnt"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "30min内同一设备关联授信申请次数",
			"uuid": "56d1dab3ce9b42fa920290f4d436d23a",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_6",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_30min内同一设备关联授信申请次数",
					"systemField": "S_N_FM99af_samedev_apply_30min_cnt",
					"originalName": "af_samedev_apply_30min_cnt"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "60min内同一设备关联授信申请次数",
			"uuid": "8aee6449690d4ba0909a470195cdc09b",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_7",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_60min内同一设备关联授信申请次数",
					"systemField": "S_N_FM99af_samedev_apply_60min_cnt",
					"originalName": "af_samedev_apply_60min_cnt"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "1天内同一设备关联授信申请次数",
			"uuid": "75a36a41d02a4755a6c499de723c06be",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_8",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_1天内同一设备关联授信申请次数",
					"systemField": "S_N_FM99af_samedev_apply_1d_cnt",
					"originalName": "af_samedev_apply_1d_cnt"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "3天内同一设备关联授信申请次数",
			"uuid": "cb27fcaeb15847a6aa5f5ffad0cc238b",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_9",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_3天内同一设备关联授信申请次数",
					"systemField": "S_N_FM99af_samedev_apply_3d_cnt",
					"originalName": "af_samedev_apply_3d_cnt"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "60min内同一设备关联授信拒绝次数",
			"uuid": "d36846effe214b71b91cdb38a5d6c744",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_10",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_60min内同一设备关联授信拒绝次数",
					"systemField": "S_N_FM99af_samedev_refuseapply_60min_cnt",
					"originalName": "af_samedev_refuseapply_60min_cnt"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "1天内同一设备关联授信拒绝次数",
			"uuid": "f51f9edaab294facbbe572eb781d8239",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_11",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_1天内同一设备关联授信拒绝次数",
					"systemField": "S_N_FM99af_samedev_refuseapply_1d_cnt",
					"originalName": "af_samedev_refuseapply_1d_cnt"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "3天内同一设备关联授信拒绝次数",
			"uuid": "6daf6fe3ce884315a6878ef361e7e84d",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_12",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_3天内同一设备关联授信拒绝次数",
					"systemField": "S_N_FM99af_samedev_refuseapply_3d_cnt",
					"originalName": "af_samedev_refuseapply_3d_cnt"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "60min内同一设备关联申请拒绝率",
			"uuid": "a3746947657e4c0bbf3f9219d006bb8b",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_13",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0.0",
					"type": "systemField",
					"description": "富民变量_60min内同一设备关联申请拒绝率",
					"systemField": "S_N_FM99af_samedev_refuseapply_60min_per",
					"originalName": "af_samedev_refuseapply_60min_per"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "1天内同一设备关联申请拒绝率",
			"uuid": "3dd38102db0e4f3daf9e237b96ca16e3",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_14",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0.0",
					"type": "systemField",
					"description": "富民变量_1天内同一设备关联申请拒绝率",
					"systemField": "S_N_FM99af_samedev_refuseapply_1d_per",
					"originalName": "af_samedev_refuseapply_1d_per"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "3天内同一设备关联申请拒绝率",
			"uuid": "02d103ace2624c70adb762b9b4c526ef",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_15",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0.0",
					"type": "systemField",
					"description": "富民变量_3天内同一设备关联申请拒绝率",
					"systemField": "S_N_FM99af_samedev_refuseapply_3d_per",
					"originalName": "af_samedev_refuseapply_3d_per"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "30min内同一设备关联授信申请产品数",
			"uuid": "e9d0f65a2e83439499a7daf1238d08a0",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_16",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_30min内同一设备关联授信申请产品数",
					"systemField": "S_N_FM99af_samedev_disproduct_30min_cnt",
					"originalName": "af_samedev_disproduct_30min_cnt"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "60min内同一设备关联授信申请产品数",
			"uuid": "0b13dc7c22744b48838a3e53eff25508",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_17",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_60min内同一设备关联授信申请产品数",
					"systemField": "S_N_FM99af_samedev_disproduct_60min_cnt",
					"originalName": "af_samedev_disproduct_60min_cnt"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "1天内同一设备关联授信申请产品数",
			"uuid": "f76711e582544128a0f746bc99aaa5be",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_18",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_1天内同一设备关联授信申请产品数",
					"systemField": "S_N_FM99af_samedev_disproduct_1d_cnt",
					"originalName": "af_samedev_disproduct_1d_cnt"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "10min内同一身份证关联授信申请次数",
			"uuid": "3f0673443f3341bba59f19c4e9e3e828",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0405_1",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_10min内同一身份证关联授信申请次数",
					"systemField": "S_N_FM99af_sameidcard_apply_10min_cnt",
					"originalName": "af_sameidcard_apply_10min_cnt"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "30min内同一身份证关联授信申请次数",
			"uuid": "49ebfea088614350b6ffaec5f3b3d299",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0405_2",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_30min内同一身份证关联授信申请次数",
					"systemField": "S_N_FM99af_sameidcard_apply_30min_cnt",
					"originalName": "af_sameidcard_apply_30min_cnt"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "60min内同一身份证关联授信申请次数",
			"uuid": "ca1f4475371849069b0bff7dbedfcd93",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0405_3",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_60min内同一身份证关联授信申请次数",
					"systemField": "S_N_FM99af_sameidcard_apply_60min_cnt",
					"originalName": "af_sameidcard_apply_60min_cnt"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "1天内同一身份证关联授信申请次数",
			"uuid": "9225d654e9784c0fb49b0c9eced88bb5",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0405_4",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_1天内同一身份证关联授信申请次数",
					"systemField": "S_N_FM99af_sameidcard_apply_1d_cnt",
					"originalName": "af_sameidcard_apply_1d_cnt"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "3天内同一身份证关联授信申请次数",
			"uuid": "6829afc773494e47a3133f3fc87cf361",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0405_5",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_3天内同一身份证关联授信申请次数",
					"systemField": "S_N_FM99af_sameidcard_apply_3d_cnt",
					"originalName": "af_sameidcard_apply_3d_cnt"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "60min内同一身份证关联授信拒绝次数",
			"uuid": "27ad1c610ffc431db38f98d007a9724c",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0405_6",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_60min内同一身份证关联授信拒绝次数",
					"systemField": "S_N_FM99af_sameidcard_refuseapply_60min_cnt",
					"originalName": "af_sameidcard_refuseapply_60min_cnt"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "1天内同一身份证关联授信拒绝次数",
			"uuid": "4be984e2fb864d53a9a6e5492c9d7d1c",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0405_7",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_1天内同一身份证关联授信拒绝次数",
					"systemField": "S_N_FM99af_sameidcard_refuseapply_1d_cnt",
					"originalName": "af_sameidcard_refuseapply_1d_cnt"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "3天内同一身份证关联授信拒绝次数",
			"uuid": "a446f415ed314827a864774849b40674",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0405_8",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_3天内同一身份证关联授信拒绝次数",
					"systemField": "S_N_FM99af_sameidcard_refuseapply_3d_cnt",
					"originalName": "af_sameidcard_refuseapply_3d_cnt"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "60min内同一身份证关联申请拒绝率",
			"uuid": "0636f0e06281429ba6dbb2e8ae9fc622",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0405_9",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0.0",
					"type": "systemField",
					"description": "富民变量_60min内同一身份证关联申请拒绝率",
					"systemField": "S_N_FM99af_sameidcard_refuseapply_60min_per",
					"originalName": "af_sameidcard_refuseapply_60min_per"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "1天内同一身份证关联申请拒绝率",
			"uuid": "6a19e5ab9fe947dbb11dc745f993aa28",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0405_10",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0.0",
					"type": "systemField",
					"description": "富民变量_1天内同一身份证关联申请拒绝率",
					"systemField": "S_N_FM99af_sameidcard_refuseapply_1d_per",
					"originalName": "af_sameidcard_refuseapply_1d_per"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "3天内同一身份证关联申请拒绝率",
			"uuid": "12c079ce21504bfb851a4fd3afc14d3b",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0405_11",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0.0",
					"type": "systemField",
					"description": "富民变量_3天内同一身份证关联申请拒绝率",
					"systemField": "S_N_FM99af_sameidcard_refuseapply_3d_per",
					"originalName": "af_sameidcard_refuseapply_3d_per"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "30min内同一身份证关联授信申请产品数",
			"uuid": "0cf5584f57d94487b7c8c4683ff8fea9",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0405_12",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_30min内同一身份证关联授信申请产品数",
					"systemField": "S_N_FM99af_sameidcard_disproduct_30min_cnt",
					"originalName": "af_sameidcard_disproduct_30min_cnt"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "60min内同一身份证关联授信申请产品数",
			"uuid": "cc73d96888f64b559cce2b8f992d5839",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0405_13",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_60min内同一身份证关联授信申请产品数",
					"systemField": "S_N_FM99af_sameidcard_disproduct_60min_cnt",
					"originalName": "af_sameidcard_disproduct_60min_cnt"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "1天内同一身份证关联授信申请产品数",
			"uuid": "d9c89edaaa614990b097a57a081b9992",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0405_14",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_1天内同一身份证关联授信申请产品数",
					"systemField": "S_N_FM99af_sameidcard_disproduct_1d_cnt",
					"originalName": "af_sameidcard_disproduct_1d_cnt"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "15分钟内距离当前授信定位地址500米以内的授信逾期60+人数",
			"uuid": "b65e026c18ce4fecbf0823f303abe5c5",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_7",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_af_15min_500m_xdgps_dpd60_cnt_q",
					"systemField": "S_N_FM99af_15min_500m_xdgps_dpd60_cnt_q",
					"originalName": "af_15min_500m_xdgps_dpd60_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "1小时内距离当前授信定位地址500米以内的授信逾期60+人数",
			"uuid": "3b2d8fedb4fd4f2a98afc70005332e26",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_8",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_af_1h_500m_xdgps_dpd60_cnt_q",
					"systemField": "S_N_FM99af_1h_500m_xdgps_dpd60_cnt_q",
					"originalName": "af_1h_500m_xdgps_dpd60_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "24小时内距离当前授信定位地址500米以内的授信逾期60+人数",
			"uuid": "098d1379e02046208cdab736cdbb5c9a",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_9",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_af_24h_500m_xdgps_dpd60_cnt_q",
					"systemField": "S_N_FM99af_24h_500m_xdgps_dpd60_cnt_q",
					"originalName": "af_24h_500m_xdgps_dpd60_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "3天内距离当前授信定位地址500米以内的授信逾期60+人数",
			"uuid": "a218fb1da5764083a7321a9a3465d2e8",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_10",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_af_3days_500m_xdgps_dpd60_cnt_q",
					"systemField": "S_N_FM99af_3days_500m_xdgps_dpd60_cnt_q",
					"originalName": "af_3days_500m_xdgps_dpd60_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "7天内距离当前授信定位地址500米以内的授信逾期60+人数",
			"uuid": "6854684f7ce048f48efcf7c7f29e8f9a",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_11",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_af_7days_500m_xdgps_dpd60_cnt_q",
					"systemField": "S_N_FM99af_7days_500m_xdgps_dpd60_cnt_q",
					"originalName": "af_7days_500m_xdgps_dpd60_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "30天内距离当前授信定位地址500米以内的授信逾期60+人数",
			"uuid": "a9ee43eaec1742af9f5029b2996badc5",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_12",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999999",
					"type": "systemField",
					"description": "富民变量_af_30d_500m_xdgps_dpd60_cnt_q",
					"systemField": "S_N_FM99af_30d_500m_xdgps_dpd60_cnt_q",
					"originalName": "af_30d_500m_xdgps_dpd60_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "申请号码和历史申请号码相同的当前逾期60+客户数（逾期的次数、当前逾期天数、最大逾期天数、逾期的账户数/客户数）_7d",
			"uuid": "6c237da0e3ab4f6d8f88be4f901d4d81",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_1",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_af_apptel_apptel_7d_overdue60cust_eql_q",
					"systemField": "S_N_FM99af_apptel_apptel_7d_overdue60cust_eql_q",
					"originalName": "af_apptel_apptel_7d_overdue60cust_eql_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "申请号码和历史申请号码相同的当前逾期60+客户数（逾期的次数、当前逾期天数、最大逾期天数、逾期的账户数/客户数）_90d",
			"uuid": "bb718a7b0b2447e1bac352ce65ab7a25",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_2",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_af_apptel_apptel_90d_overdue60cust_eql_q",
					"systemField": "S_N_FM99af_apptel_apptel_90d_overdue60cust_eql_q",
					"originalName": "af_apptel_apptel_90d_overdue60cust_eql_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "申请号码和历史申请号码相同的当前逾期60+客户数（逾期的次数、当前逾期天数、最大逾期天数、逾期的账户数/客户数）_360d",
			"uuid": "2f0f64767a4d4940b178bf6ae5a9330f",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_3",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_af_apptel_apptel_360d_overdue60cust_eql_q",
					"systemField": "S_N_FM99af_apptel_apptel_360d_overdue60cust_eql_q",
					"originalName": "af_apptel_apptel_360d_overdue60cust_eql_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "申请号码和历史联系人号码相同的当前逾期60+客户数_7d",
			"uuid": "60b25df160cf4b93b8883a3820c40e29",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_4",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_af_apptel_tel1ortel2_7d_overdue60cust_eql_q",
					"systemField": "S_N_FM99af_apptel_tel1ortel2_7d_overdue60cust_eql_q",
					"originalName": "af_apptel_tel1ortel2_7d_overdue60cust_eql_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "申请号码和历史联系人号码相同的当前逾期60+客户数_90d",
			"uuid": "4529fdd721b240fd8a8ee042752afe33",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_5",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_af_apptel_tel1ortel2_90d_overdue60cust_eql_q",
					"systemField": "S_N_FM99af_apptel_tel1ortel2_90d_overdue60cust_eql_q",
					"originalName": "af_apptel_tel1ortel2_90d_overdue60cust_eql_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "申请号码和历史联系人号码相同的当前逾期60+客户数_360d",
			"uuid": "faa2e02666974893b363defa3f873e47",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_6",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_af_apptel_tel1ortel2_360d_overdue60cust_eql_q",
					"systemField": "S_N_FM99af_apptel_tel1ortel2_360d_overdue60cust_eql_q",
					"originalName": "af_apptel_tel1ortel2_360d_overdue60cust_eql_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "联系人号码和历史申请号码相同的当前逾期60+客户数_7d",
			"uuid": "767fa3f8f52841228ba27642a42e0369",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_7",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_af_tel1ortel2_apptel_7d_overdue60cust_eql_q",
					"systemField": "S_N_FM99af_tel1ortel2_apptel_7d_overdue60cust_eql_q",
					"originalName": "af_tel1ortel2_apptel_7d_overdue60cust_eql_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "联系人号码和历史申请号码相同的当前逾期60+客户数_90d",
			"uuid": "4739f2fc84554e9e88c6843ef17e7174",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_8",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_af_tel1ortel2_apptel_90d_overdue60cust_eql_q",
					"systemField": "S_N_FM99af_tel1ortel2_apptel_90d_overdue60cust_eql_q",
					"originalName": "af_tel1ortel2_apptel_90d_overdue60cust_eql_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "联系人号码和历史申请号码相同的当前逾期60+客户数_360d",
			"uuid": "eb011117a9ae4fa296399e2a3805acfb",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_9",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_af_tel1ortel2_apptel_360d_overdue60cust_eql_q",
					"systemField": "S_N_FM99af_tel1ortel2_apptel_360d_overdue60cust_eql_q",
					"originalName": "af_tel1ortel2_apptel_360d_overdue60cust_eql_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "联系人号码和历史联系人号码相同的当前逾期60+客户数_7d",
			"uuid": "f4ef382d972a4a04b36d4e96421985d9",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_10",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_af_tel1ortel2_tel1ortel2_7d_overdue60cust_eql_q",
					"systemField": "S_N_FM99af_tel1ortel2_tel1ortel2_7d_overdue60cust_eql_q",
					"originalName": "af_tel1ortel2_tel1ortel2_7d_overdue60cust_eql_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "联系人号码和历史联系人号码相同的当前逾期60+客户数_90d",
			"uuid": "7891d926c936470baf18b4581aa74c40",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_11",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_af_tel1ortel2_tel1ortel2_90d_overdue60cust_eql_q",
					"systemField": "S_N_FM99af_tel1ortel2_tel1ortel2_90d_overdue60cust_eql_q",
					"originalName": "af_tel1ortel2_tel1ortel2_90d_overdue60cust_eql_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "联系人号码和历史联系人号码相同的当前逾期60+客户数_360d",
			"uuid": "afbb428adde04726b001ee28641c74ce",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_12",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_af_tel1ortel2_tel1ortel2_360d_overdue60cust_eql_q",
					"systemField": "S_N_FM99af_tel1ortel2_tel1ortel2_360d_overdue60cust_eql_q",
					"originalName": "af_tel1ortel2_tel1ortel2_360d_overdue60cust_eql_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一设备（设备指纹）关联当前逾期60+客户数_7d",
			"uuid": "c8e039d3c0a04aa792b04cadff0c6a38",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_19",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_af_samedev_difoverdue60cust_7d_cnt_q",
					"systemField": "S_N_FM99af_samedev_difoverdue60cust_7d_cnt_q",
					"originalName": "af_samedev_difoverdue60cust_7d_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一设备（设备指纹）关联当前逾期60+客户数_30d",
			"uuid": "43a1d03b394c4ff3938f7cae1455a541",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_20",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_af_samedev_difoverdue60cust_30d_cnt_q",
					"systemField": "S_N_FM99af_samedev_difoverdue60cust_30d_cnt_q",
					"originalName": "af_samedev_difoverdue60cust_30d_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一设备（设备指纹）关联当前逾期60+客户数_90d",
			"uuid": "42f224517fbf42c7a0e2b1f49db10cc9",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_21",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_af_samedev_difoverdue60cust_90d_cnt_q",
					"systemField": "S_N_FM99af_samedev_difoverdue60cust_90d_cnt_q",
					"originalName": "af_samedev_difoverdue60cust_90d_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一设备（设备指纹）关联当前逾期60+客户数_360d",
			"uuid": "4dda176f405341c9873f57de4fbd7020",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_22",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_af_samedev_difoverdue60cust_360d_cnt_q",
					"systemField": "S_N_FM99af_samedev_difoverdue60cust_360d_cnt_q",
					"originalName": "af_samedev_difoverdue60cust_360d_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一授信居住地址门牌号关联客户数",
			"uuid": "871801bb4eda42218008b187196a37f8",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_13",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_同一授信居住地址门牌号关联客户数",
					"systemField": "S_N_FM99af_sameplate_difcust_360d_cnt_q",
					"originalName": "af_sameplate_difcust_360d_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一授信居住地址路级关联客户数",
			"uuid": "25c44b43c63f414d98e926c10bcd413a",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_14",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_同一授信居住地址路级关联客户数",
					"systemField": "S_N_FM99af_sameroad_difcust_360d_cnt_q",
					"originalName": "af_sameroad_difcust_360d_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一授信居住地址街道级关联客户数",
			"uuid": "272461f753d245288903247d8767a48b",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_15",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_同一授信居住地址街道级关联客户数",
					"systemField": "S_N_FM99af_samestreet_difcust_360d_cnt_q",
					"originalName": "af_samestreet_difcust_360d_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "15min内同一授信居住地址模糊匹配GPS关联客户数（500米）",
			"uuid": "30cfb49b90d140568a5d91ae2323c592",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_16",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_15min内同一授信居住地址模糊匹配GPS关联客户数（500米）",
					"systemField": "S_N_FM99af_15min_quota_500m_residencegps_cnt_q",
					"originalName": "af_15min_quota_500m_residencegps_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "1h内同一授信居住地址模糊匹配GPS关联客户数（500米）",
			"uuid": "6017d715f32b4a288d01a262ef14b3bf",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_17",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_1h内同一授信居住地址模糊匹配GPS关联客户数（500米）",
					"systemField": "S_N_FM99af_1h_quota_500m_residencegps_cnt_q",
					"originalName": "af_1h_quota_500m_residencegps_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "1天内同一授信居住地址模糊匹配GPS关联客户数（500米）",
			"uuid": "fd20b328f24a40bdac1139dd4964fe4d",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_18",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_1天内同一授信居住地址模糊匹配GPS关联客户数（500米）",
					"systemField": "S_N_FM99af_1d_quota_500m_residencegps_cnt_q",
					"originalName": "af_1d_quota_500m_residencegps_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "3天内同一授信居住地址模糊匹配GPS关联客户数（500米）",
			"uuid": "a17197c44d5746ebb7eeaba05c1507cf",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_19",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_3天内同一授信居住地址模糊匹配GPS关联客户数（500米）",
					"systemField": "S_N_FM99af_3d_quota_500m_residencegps_cnt_q",
					"originalName": "af_3d_quota_500m_residencegps_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "7天内同一授信居住地址模糊匹配GPS关联客户数（500米）",
			"uuid": "ad17ea334aa34a7985d2603438c6c9fd",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_20",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_7天内同一授信居住地址模糊匹配GPS关联客户数（500米）",
					"systemField": "S_N_FM99af_7d_quota_500m_residencegps_cnt_q",
					"originalName": "af_7d_quota_500m_residencegps_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "30天内同一授信居住地址模糊匹配GPS关联客户数（500米）",
			"uuid": "36167b04f2134d1fa310e7c217b982e1",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_21",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_30天内同一授信居住地址模糊匹配GPS关联客户数（500米）",
					"systemField": "S_N_FM99af_30d_quota_500m_residencegps_cnt_q",
					"originalName": "af_30d_quota_500m_residencegps_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "15分钟内定位地址GPS间的距离",
			"uuid": "cdc2f909c37e403c93e1796b06209ae2",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_22",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_15分钟内定位地址GPS间的距离（5个）",
					"systemField": "S_F_FM99af_xd_15min_xdgps_dis_all",
					"originalName": "af_xd_15min_xdgps_dis_all"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "申请号码和历史申请号码相同的黑名单客户数（逾期的次数、当前逾期天数、最大逾期天数、逾期的账户数/客户数）_7d",
			"uuid": "2ca363c74d694ae191d3c10605f8af9c",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_13",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_授信号码和7天内历史授信号码相同的黑客户数",
					"systemField": "S_N_FM99af_apptel_apptel_7d_blackcust_cnt_q",
					"originalName": "af_apptel_apptel_7d_blackcust_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "申请号码和历史申请号码相同的黑名单客户数（逾期的次数、当前逾期天数、最大逾期天数、逾期的账户数/客户数）_90d",
			"uuid": "1167172791b94c468f31c163cac7f741",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_14",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_授信号码和90天内历史授信号码相同的黑客户数",
					"systemField": "S_N_FM99af_apptel_apptel_90d_blackcust_cnt_q",
					"originalName": "af_apptel_apptel_90d_blackcust_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "申请号码和历史申请号码相同的黑名单客户数（逾期的次数、当前逾期天数、最大逾期天数、逾期的账户数/客户数）_360d",
			"uuid": "6abbdc16351d436c814697d841859d57",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_15",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_授信号码和360天内历史授信号码相同的黑客户数",
					"systemField": "S_N_FM99af_apptel_apptel_360d_blackcust_cnt_q",
					"originalName": "af_apptel_apptel_360d_blackcust_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "申请号码和历史联系人号码相同的黑名单客户数_7d",
			"uuid": "1bc9ddf6e8d042d59d905553aa29e126",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_16",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_授信号码和7天内历史授信联系人号码相同的黑客户数",
					"systemField": "S_N_FM99af_apptel_tel1ortel2_7d_blackcust_eql_q",
					"originalName": "af_apptel_tel1ortel2_7d_blackcust_eql_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "申请号码和历史联系人号码相同的黑名单客户数_90d",
			"uuid": "c6646c7f7ea64e109121adddc77be3e1",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_17",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_授信号码和90天内历史授信联系人号码相同的黑客户数",
					"systemField": "S_N_FM99af_apptel_tel1ortel2_90d_blackcust_eql_q",
					"originalName": "af_apptel_tel1ortel2_90d_blackcust_eql_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "申请号码和历史联系人号码相同的黑名单客户数_360d",
			"uuid": "3a5fe7c36ae74cea94495097de65c964",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_18",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_授信号码和360天内历史授信联系人号码相同的黑客户数",
					"systemField": "S_N_FM99af_apptel_tel1ortel2_360d_blackcust_eql_q",
					"originalName": "af_apptel_tel1ortel2_360d_blackcust_eql_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "联系人号码和历史申请号码相同的黑名单客户数_7d",
			"uuid": "303f042bb9984c98843fba362dbf52b7",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_19",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_授信联系人号码和7天内历史授信申请号码相同的黑客户数",
					"systemField": "S_N_FM99af_tel1ortel2_apptel_7d_blackcust_eql_q",
					"originalName": "af_tel1ortel2_apptel_7d_blackcust_eql_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "联系人号码和历史申请号码相同的黑名单客户数_90d",
			"uuid": "652eef6f4691469fbbb3122dc8ad90be",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_20",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_授信联系人号码和90天内历史授信申请号码相同的黑客户数",
					"systemField": "S_N_FM99af_tel1ortel2_apptel_90d_blackcust_eql_q",
					"originalName": "af_tel1ortel2_apptel_90d_blackcust_eql_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "联系人号码和历史申请号码相同的黑名单客户数_360d",
			"uuid": "c9f310f605bd4a86a0df0881f04d4d95",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_21",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_授信联系人号码和360天内历史授信申请号码相同的黑客户数",
					"systemField": "S_N_FM99af_tel1ortel2_apptel_360d_blackcust_eql_q",
					"originalName": "af_tel1ortel2_apptel_360d_blackcust_eql_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "联系人号码和历史联系人号码相同的黑名单客户数_7d",
			"uuid": "a9ff44a12835408786d9de1f8f88a5c3",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_22",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_授信联系人号码和7天内历史授信联系人号码相同的黑客户数",
					"systemField": "S_N_FM99af_tel1ortel2_tel1ortel2_7d_blackcust_eql_q",
					"originalName": "af_tel1ortel2_tel1ortel2_7d_blackcust_eql_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "联系人号码和历史联系人号码相同的黑名单客户数_90d",
			"uuid": "4abf0014c8bd48e28babe85ec63ca283",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_23",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_授信联系人号码和90天内历史授信联系人号码相同的黑客户数",
					"systemField": "S_N_FM99af_tel1ortel2_tel1ortel2_90d_blackcust_eql_q",
					"originalName": "af_tel1ortel2_tel1ortel2_90d_blackcust_eql_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "联系人号码和历史联系人号码相同的黑名单客户数_360d",
			"uuid": "0a50d7a9657c411a8783ee4dabb9d2ad",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_24",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_授信联系人号码和360天内历史授信联系人号码相同的黑客户数",
					"systemField": "S_N_FM99af_tel1ortel2_tel1ortel2_360d_blackcust_eql_q",
					"originalName": "af_tel1ortel2_tel1ortel2_360d_blackcust_eql_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一身份证关联不同居住城市个数",
			"uuid": "3ed9b916262a402385f538dc5e1badeb",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0405_15",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_同一身份证关联不同授信居住城市个数",
					"systemField": "S_N_FM99af_sameidcard_disresidentcity_360d_cnt_q",
					"originalName": "af_sameidcard_disresidentcity_360d_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一IP关联客户数（根据ip类型调整阈值）_1d",
			"uuid": "22f2d71d5da04521bdf156f1818d11f0",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0406_1",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_同一授信的芯盾IP1天内关联授信客户数",
					"systemField": "S_N_FM99af_sameip_difcust_1d_cnt_q",
					"originalName": "af_sameip_difcust_1d_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一IP关联客户数（根据ip类型调整阈值）_3d",
			"uuid": "356a61474d6d4c6187a36d871b8d9148",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0406_2",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_同一授信的芯盾IP3天内关联授信客户数",
					"systemField": "S_N_FM99af_sameip_difcust_3d_cnt_q",
					"originalName": "af_sameip_difcust_3d_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一IP关联客户数（根据ip类型调整阈值）_7d",
			"uuid": "b43cbbbf6c3f485483109c6892600dbe",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0406_3",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_同一授信的芯盾IP7天内关联授信客户数",
					"systemField": "S_N_FM99af_sameip_difcust_7d_cnt_q",
					"originalName": "af_sameip_difcust_7d_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一IP关联客户数（根据ip类型调整阈值）_30d",
			"uuid": "2a4cc3ca08404d5d9d7847d77682b707",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0406_4",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_同一授信的芯盾IP30天内关联授信客户数",
					"systemField": "S_N_FM99af_sameip_difcust_30d_cnt_q",
					"originalName": "af_sameip_difcust_30d_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一IP关联黑名单客户数_1d",
			"uuid": "9ad6dcd0371e430c8729a5d97f83f6a9",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0406_5",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_同一授信的芯盾IP1天内关联黑授信客户数",
					"systemField": "S_N_FM99af_sameip_difblackcust_1d_cnt_q",
					"originalName": "af_sameip_difblackcust_1d_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一IP关联黑名单客户数_3d",
			"uuid": "9009057dc53347d088e7a8f3c349aa1d",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0406_6",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_同一授信的芯盾IP3天内关联黑授信客户数",
					"systemField": "S_N_FM99af_sameip_difblackcust_3d_cnt_q",
					"originalName": "af_sameip_difblackcust_3d_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一IP关联黑名单客户数_7d",
			"uuid": "17f8e669557445809e2b26a6b7a5c163",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0406_7",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_同一授信的芯盾IP7天内关联黑授信客户数",
					"systemField": "S_N_FM99af_sameip_difblackcust_7d_cnt_q",
					"originalName": "af_sameip_difblackcust_7d_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一IP关联黑名单客户数_30d",
			"uuid": "d630952a831843128e7037ddc07cf2fc",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0406_8",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_同一授信的芯盾IP30天内关联黑授信客户数",
					"systemField": "S_N_FM99af_sameip_difblackcust_30d_cnt_q",
					"originalName": "af_sameip_difblackcust_30d_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一IP关联当前逾期60+客户数_1d",
			"uuid": "6bb2de2529154a77a8d3b77f098e0f51",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0406_9",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_同一授信的芯盾IP1天内关联当前逾期60+授信客户数",
					"systemField": "S_N_FM99af_sameip_difoverdue60cust_1d_cnt_q",
					"originalName": "af_sameip_difoverdue60cust_1d_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一IP关联当前逾期60+客户数_3d",
			"uuid": "f9d6b3797408409cb146b99074213f40",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0406_10",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_同一授信的芯盾IP3天内关联当前逾期60+授信客户数",
					"systemField": "S_N_FM99af_sameip_difoverdue60cust_3d_cnt_q",
					"originalName": "af_sameip_difoverdue60cust_3d_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一IP关联当前逾期60+客户数_7d",
			"uuid": "315cc1cc89c54f8a9e62b9becac16621",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0406_11",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_同一授信的芯盾IP7天内关联当前逾期60+授信客户数",
					"systemField": "S_N_FM99af_sameip_difoverdue60cust_7d_cnt_q",
					"originalName": "af_sameip_difoverdue60cust_7d_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一IP关联当前逾期60+客户数_30d",
			"uuid": "5a60971e7b614ad8a56e16c1a61d56d8",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0406_12",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_同一授信的芯盾IP30天内关联当前逾期60+授信客户数",
					"systemField": "S_N_FM99af_sameip_difoverdue60cust_30d_cnt_q",
					"originalName": "af_sameip_difoverdue60cust_30d_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一GPS关联黑名单客户数_15min",
			"uuid": "7757b60a111e448f8e4811e70354cca8",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_23",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_15分钟内距离当前授信的定位地址500米以内的申贷触黑人数",
					"systemField": "S_N_FM99af_15min_quota_500m_xdgps_black_cnt_q",
					"originalName": "af_15min_quota_500m_xdgps_black_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一GPS关联黑名单客户数_1h",
			"uuid": "2fdc440d42824fa3b408552422a9eb3f",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_24",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_1小时内距离当前授信的定位地址500米以内的申贷触黑人数",
					"systemField": "S_N_FM99af_1h_quota_500m_xdgps_black_cnt_q",
					"originalName": "af_1h_quota_500m_xdgps_black_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一GPS关联黑名单客户数_24h",
			"uuid": "445c3f0e3ffe4f819a9605254537b6be",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_25",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_24小时内距离当前授信的定位地址500米以内的申贷触黑人数",
					"systemField": "S_N_FM99af_24h_quota_500m_xdgps_black_cnt_q",
					"originalName": "af_24h_quota_500m_xdgps_black_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一GPS关联黑名单客户数_3days",
			"uuid": "5b35d2b9b1a24db689d2ceb9b8882a46",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_26",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_3天内距离当前授信的定位地址500米以内的申贷触黑人数",
					"systemField": "S_N_FM99af_3days_quota_500m_xdgps_black_cnt_q",
					"originalName": "af_3days_quota_500m_xdgps_black_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一GPS关联黑名单客户数_7days",
			"uuid": "ea0a3ab366004bb8a9ae396175d4bf8e",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_27",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_7天内距离当前授信的定位地址500米以内的申贷触黑人数",
					"systemField": "S_N_FM99af_7days_quota_500m_xdgps_black_cnt_q",
					"originalName": "af_7days_quota_500m_xdgps_black_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一GPS关联黑名单客户数_30d",
			"uuid": "f71edac103c4423f9e6529c275841347",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_28",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_30天内距离当前授信的定位地址500米以内的申贷触黑人数",
					"systemField": "S_N_FM99af_30d_quota_500m_xdgps_black_cnt_q",
					"originalName": "af_30d_quota_500m_xdgps_black_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一设备（设备指纹）关联黑名单客户数_7d",
			"uuid": "a1bd1516c85b4c6fbd3f1e54fb0a7109",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_23",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_同一授信的芯盾设备7天内关联黑客户数",
					"systemField": "S_N_FM99af_samedev_difblackcust_7d_cnt_q",
					"originalName": "af_samedev_difblackcust_7d_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一设备（设备指纹）关联黑名单客户数_30d",
			"uuid": "a757836511334287a80e9c9740526d57",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_24",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_同一授信的芯盾设备30天内关联黑客户数",
					"systemField": "S_N_FM99af_samedev_difblackcust_30d_cnt_q",
					"originalName": "af_samedev_difblackcust_30d_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一设备（设备指纹）关联黑名单客户数_90d",
			"uuid": "8ad8fbeee2ce422fab6735f133a4b65a",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_25",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_同一授信的芯盾设备90天内关联黑客户数",
					"systemField": "S_N_FM99af_samedev_difblackcust_90d_cnt_q",
					"originalName": "af_samedev_difblackcust_90d_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一设备（设备指纹）关联黑名单客户数_360d",
			"uuid": "03fec8ec93534fc98598a219f107c506",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_26",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_同一授信的芯盾设备360天内关联黑客户数",
					"systemField": "S_N_FM99af_samedev_difblackcust_360d_cnt_q",
					"originalName": "af_samedev_difblackcust_360d_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一手机号关联授信申请次数_10min",
			"uuid": "3980c81e060e4bbeac9791bfe2b36c35",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0404_1",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_10min内同一手机号关联授信申请次数",
					"systemField": "S_N_FM99af_sametel_apply_10min_cnt_q",
					"originalName": "af_sametel_apply_10min_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一手机号关联授信申请次数_30min",
			"uuid": "92e274d87b5b4b0fad59857066a9b4a4",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0404_2",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_30min内同一手机号关联授信申请次数",
					"systemField": "S_N_FM99af_sametel_apply_30min_cnt_q",
					"originalName": "af_sametel_apply_30min_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一手机号关联授信申请次数_60min",
			"uuid": "6144c7247398497e963706fb4bb40dbd",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0404_3",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_60min内同一手机号关联授信申请次数",
					"systemField": "S_N_FM99af_sametel_apply_60min_cnt_q",
					"originalName": "af_sametel_apply_60min_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一手机号关联授信申请次数_1d",
			"uuid": "b5436b1ee15e4ba38e21da1985688919",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0404_4",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_1天内同一手机号关联授信申请次数",
					"systemField": "S_N_FM99af_sametel_apply_1d_cnt_q",
					"originalName": "af_sametel_apply_1d_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一手机号关联授信申请次数_3d",
			"uuid": "ce6952c558874e4b9a5dfb45b85dbbbc",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0404_5",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_3天内同一手机号关联授信申请次数",
					"systemField": "S_N_FM99af_sametel_apply_3d_cnt_q",
					"originalName": "af_sametel_apply_3d_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一手机号关联授信拒绝次数_60min",
			"uuid": "0e1470241aba4a578b7e4a6efb5aff30",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0404_6",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_60min内同一手机号关联授信拒绝次数",
					"systemField": "S_N_FM99af_sametel_refuseapply_60min_cnt_q",
					"originalName": "af_sametel_refuseapply_60min_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一手机号关联授信拒绝次数_1d",
			"uuid": "e9e25f1d1f1b4b919d28f54fb8047554",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0404_7",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_1天内同一手机号关联授信拒绝次数",
					"systemField": "S_N_FM99af_sametel_refuseapply_1d_cnt_q",
					"originalName": "af_sametel_refuseapply_1d_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一手机号关联授信拒绝次数_3d",
			"uuid": "d231cc0f5ff5451080a9b50a370d3e86",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0404_8",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_3天内同一手机号关联授信拒绝次数",
					"systemField": "S_N_FM99af_sametel_refuseapply_3d_cnt_q",
					"originalName": "af_sametel_refuseapply_3d_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 1,
			"name": "同一手机号关联申请拒绝率_60min",
			"uuid": "b646be44599745f49b14fe336f250c2b",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0404_9",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_60min内同一手机号关联申请拒绝率",
					"systemField": "S_N_FM99af_sametel_refuseapply_60min_per_q",
					"originalName": "af_sametel_refuseapply_60min_per_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 1,
			"name": "同一手机号关联申请拒绝率_1d",
			"uuid": "9b7445709b68461aaafd9f23422351a9",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0404_10",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_1天内同一手机号关联申请拒绝率",
					"systemField": "S_N_FM99af_sametel_refuseapply_1d_per_q",
					"originalName": "af_sametel_refuseapply_1d_per_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 1,
			"name": "同一手机号关联申请拒绝率_3d",
			"uuid": "43f4aec478ac40e599f8a3367729e0b9",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0404_11",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_3天内同一手机号关联申请拒绝率",
					"systemField": "S_N_FM99af_sametel_refuseapply_3d_per_q",
					"originalName": "af_sametel_refuseapply_3d_per_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一手机号关联授信申请产品数_30min",
			"uuid": "cb912ba4c9e849c5a0a8ec6a80722248",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0404_12",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_30min内同一手机号关联授信申请产品数",
					"systemField": "S_N_FM99af_sametel_disproduct_30min_cnt_q",
					"originalName": "af_sametel_disproduct_30min_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一手机号关联授信申请产品数_60min",
			"uuid": "80e5492385a7446ca4026a7acf0aa2dc",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0404_13",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_60min内同一手机号关联授信申请产品数",
					"systemField": "S_N_FM99af_sametel_disproduct_60min_cnt_q",
					"originalName": "af_sametel_disproduct_60min_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一手机号关联授信申请产品数_1d",
			"uuid": "eec08a4f42d341e09106a5760faad4a9",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0404_14",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_1天内同一手机号关联授信申请产品数",
					"systemField": "S_N_FM99af_sametel_disproduct_1d_cnt_q",
					"originalName": "af_sametel_disproduct_1d_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "短时间内gps城市发生变化数_7d",
			"uuid": "9b5b4577edda474bad645f79bade951d",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_29",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_7天内城市发生变化数",
					"systemField": "S_N_FM99af_logcity_7d_cnt",
					"originalName": "af_logcity_7d_cnt"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "短时间内gps城市发生变化数_30d",
			"uuid": "0fe11cac3847473d95412dfde498de8d",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_30",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_30天内城市发生变化数",
					"systemField": "S_N_FM99af_logcity_30d_cnt",
					"originalName": "af_logcity_30d_cnt"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "短时间内gps城市发生变化数_60d",
			"uuid": "399cc2de69154db2bfb84ba31564b48b",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_31",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_60天内城市发生变化数",
					"systemField": "S_N_FM99af_logcity_60d_cnt",
					"originalName": "af_logcity_60d_cnt"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "城市与工作单位所在城市不一致",
			"uuid": "2f51c15dae65490fae4b017f2716204a",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_32",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-9998",
					"type": "systemField",
					"description": "富民变量_IP城市与工作单位所在城市一致",
					"systemField": "S_S_FM99af_city_unitcity_dif",
					"originalName": "af_city_unitcity_dif"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "城市与现居住地址所在城市不一致",
			"uuid": "21397c9fbfb44a68943bf545702da2ec",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_33",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_IP城市与现居住地址所在城市一致",
					"systemField": "S_S_FM99af_city_homecity_dif",
					"originalName": "af_city_homecity_dif"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "gps城市与工作单位所在城市不一致",
			"uuid": "e4ec855b2fbb4e4db3bcddab78cf3520",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_34",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_城市与工作单位所在城市一致",
					"systemField": "S_S_FM99af_gpscity_unitcity_dif",
					"originalName": "af_gpscity_unitcity_dif"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "申请号码和联系号码相同",
			"uuid": "e46e4a023b16439fb69be84343b57847",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_25",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_申请号码和联系号码相同（如果产品前段已经在系统里设置了判断拦截，那么不用生成该字段）",
					"systemField": "S_N_FM99af_apptel_tel1ortel2_eql",
					"originalName": "af_apptel_tel1ortel2_eql"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "申请号码和历史申请号码相同的客户数_7d",
			"uuid": "020b0fa1c4874ed597cabb509e27d9ef",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_26",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_af_apptel_apptel_7d_cust_cnt_q",
					"systemField": "S_N_FM99af_apptel_apptel_7d_cust_cnt_q",
					"originalName": "af_apptel_apptel_7d_cust_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "申请号码和历史申请号码相同的客户数_30d",
			"uuid": "3d0bafac77694fd393785416e1d7c9cf",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_27",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_af_apptel_apptel_30d_cust_cnt_q",
					"systemField": "S_N_FM99af_apptel_apptel_30d_cust_cnt_q",
					"originalName": "af_apptel_apptel_30d_cust_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "申请号码和历史申请号码相同的客户数_90d",
			"uuid": "f7b7b0a6becf46afba201dab9b52ca08",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_28",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_af_apptel_apptel_90d_cust_cnt_q",
					"systemField": "S_N_FM99af_apptel_apptel_90d_cust_cnt_q",
					"originalName": "af_apptel_apptel_90d_cust_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "申请号码和历史申请号码相同的客户数_360d",
			"uuid": "b1edcf6f82674016b466c64120f16517",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_29",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_af_apptel_apptel_360d_cust_cnt_q",
					"systemField": "S_N_FM99af_apptel_apptel_360d_cust_cnt_q",
					"originalName": "af_apptel_apptel_360d_cust_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "申请号码和历史联系人号码相同的客户数_7d",
			"uuid": "3166e9a351b247eea7ff98e1f61dae64",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_30",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_af_apptel_tel1ortel2_7d_cust_eql_q",
					"systemField": "S_N_FM99af_apptel_tel1ortel2_7d_cust_eql_q",
					"originalName": "af_apptel_tel1ortel2_7d_cust_eql_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "申请号码和历史联系人号码相同的客户数_30d",
			"uuid": "c0133d04dfa2418d871164b5aca1c295",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_31",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_af_apptel_tel1ortel2_30d_cust_eql_q",
					"systemField": "S_N_FM99af_apptel_tel1ortel2_30d_cust_eql_q",
					"originalName": "af_apptel_tel1ortel2_30d_cust_eql_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "申请号码和历史联系人号码相同的客户数_90d",
			"uuid": "55e590c785314f1b9e725ffc2df6fe7f",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_32",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_af_apptel_tel1ortel2_90d_cust_eql_q",
					"systemField": "S_N_FM99af_apptel_tel1ortel2_90d_cust_eql_q",
					"originalName": "af_apptel_tel1ortel2_90d_cust_eql_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "申请号码和历史联系人号码相同的客户数_360d",
			"uuid": "7ee73ad05c084827acfee748baacc07d",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_33",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_af_apptel_tel1ortel2_360d_cust_eql_q",
					"systemField": "S_N_FM99af_apptel_tel1ortel2_360d_cust_eql_q",
					"originalName": "af_apptel_tel1ortel2_360d_cust_eql_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "联系人号码和历史申请号码相同的客户数_7d",
			"uuid": "57589362f0974cf4bf48c45564d676ce",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_34",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_af_tel1ortel2_apptel_7d_cust_eql_q",
					"systemField": "S_N_FM99af_tel1ortel2_apptel_7d_cust_eql_q",
					"originalName": "af_tel1ortel2_apptel_7d_cust_eql_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "联系人号码和历史申请号码相同的客户数_30d",
			"uuid": "f8dd8df6d1844ccaaaf61ee01aa2a6f4",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_35",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_af_tel1ortel2_apptel_30d_cust_eql_q",
					"systemField": "S_N_FM99af_tel1ortel2_apptel_30d_cust_eql_q",
					"originalName": "af_tel1ortel2_apptel_30d_cust_eql_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "联系人号码和历史申请号码相同的客户数_90d",
			"uuid": "cf324132fdfe4f03a2988fb8438cde15",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_36",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_af_tel1ortel2_apptel_90d_cust_eql_q",
					"systemField": "S_N_FM99af_tel1ortel2_apptel_90d_cust_eql_q",
					"originalName": "af_tel1ortel2_apptel_90d_cust_eql_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "联系人号码和历史申请号码相同的客户数_360d",
			"uuid": "a5fed1c886c042309db3a51fb0a9931f",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_37",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_af_tel1ortel2_apptel_360d_cust_eql_q",
					"systemField": "S_N_FM99af_tel1ortel2_apptel_360d_cust_eql_q",
					"originalName": "af_tel1ortel2_apptel_360d_cust_eql_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "联系人号码和历史联系人号码相同的客户数_7d",
			"uuid": "9c0e5676057745c1bd9a0c0405eddcd5",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_38",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_af_tel1ortel2_tel1ortel2_7d_cust_eql_q",
					"systemField": "S_N_FM99af_tel1ortel2_tel1ortel2_7d_cust_eql_q",
					"originalName": "af_tel1ortel2_tel1ortel2_7d_cust_eql_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "联系人号码和历史联系人号码相同的客户数_30d",
			"uuid": "e2c53bc831074b4e99cb80e99613c03f",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_39",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_af_tel1ortel2_tel1ortel2_30d_cust_eql_q",
					"systemField": "S_N_FM99af_tel1ortel2_tel1ortel2_30d_cust_eql_q",
					"originalName": "af_tel1ortel2_tel1ortel2_30d_cust_eql_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "联系人号码和历史联系人号码相同的客户数_90d",
			"uuid": "7d098c947d1b41c98562de84d4bcc9f0",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_40",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_af_tel1ortel2_tel1ortel2_90d_cust_eql_q",
					"systemField": "S_N_FM99af_tel1ortel2_tel1ortel2_90d_cust_eql_q",
					"originalName": "af_tel1ortel2_tel1ortel2_90d_cust_eql_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "联系人号码和历史联系人号码相同的客户数",
			"uuid": "27ccaafad3024496bee35fa4c99ade52",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0402_41",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_af_tel1ortel2_tel1ortel2_360d_cust_eql_q",
					"systemField": "S_N_FM99af_tel1ortel2_tel1ortel2_360d_cust_eql_q",
					"originalName": "af_tel1ortel2_tel1ortel2_360d_cust_eql_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一设备对应不同GPS省数量",
			"uuid": "40f59e7eb05747c58f9f27c5d8eaa5eb",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_27",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_同一设备对应不同省数量",
					"systemField": "S_N_FM99af_samedev_difprovince_cnt",
					"originalName": "af_samedev_difprovince_cnt"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一设备对应不同GPS市数量",
			"uuid": "55c0d860566a483bb4755d7ab5695710",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_28",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_同一设备对应不同市数量",
					"systemField": "S_N_FM99af_samedev_difcity_cnt",
					"originalName": "af_samedev_difcity_cnt"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "短时间内设备发生变化数_7d",
			"uuid": "fdcb599a87104aff8dde1b4dbb415077",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_29",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_7天内设备发生变化数",
					"systemField": "S_N_FM99af_logdev_7d_cnt",
					"originalName": "af_logdev_7d_cnt"
				},
				{
					"data": "8010110066",
					"type": "systemField",
					"description": "项目编号",
					"systemField": "S_S_APPNAME"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "短时间内设备发生变化数_30d",
			"uuid": "add7981bf63949a2b1bc80859386a061",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_30",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_30天内设备发生变化数",
					"systemField": "S_N_FM99af_logdev_30d_cnt",
					"originalName": "af_logdev_30d_cnt"
				},
				{
					"data": "8010110066",
					"type": "systemField",
					"description": "项目编号",
					"systemField": "S_S_APPNAME"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "短时间内设备发生变化数_60d",
			"uuid": "d091f7a91c874dc3989a8034736e2e44",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_31",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_60天内设备发生变化数",
					"systemField": "S_N_FM99af_logdev_60d_cnt",
					"originalName": "af_logdev_60d_cnt"
				},
				{
					"data": "8010110066",
					"type": "systemField",
					"description": "项目编号",
					"systemField": "S_S_APPNAME"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "90天内使用多个手机号申请",
			"uuid": "783f03f60b63439a9821aff32130f755",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0404_15",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_同一客户2年内使用不同手机号数量",
					"systemField": "S_N_FM99af_cust_diftel_720d_cnt",
					"originalName": "af_cust_diftel_720d_cnt"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "是否为虚假定位",
			"uuid": "34f2c8ccd3384ca39101efa836808e62",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_32",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_是否为虚假定位",
					"systemField": "S_S_FM99af_is_fake_location",
					"originalName": "af_is_fake_location"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "系统函数是否被hook",
			"uuid": "345571dd15f64b5b86e71eb0ab10bf1c",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_33",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_系统函数是否被hook",
					"systemField": "S_S_FM99af_is_hijacked",
					"originalName": "af_is_hijacked"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "是否篡改系统",
			"uuid": "4bc33f7181d74f44adda6e882abdb96f",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_34",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_是否篡改系统",
					"systemField": "S_S_FM99af_is_lied_os",
					"originalName": "af_is_lied_os"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "是否篡改分辨率",
			"uuid": "e9cb1e21d3ba4b49bd2dbc077ad0c31c",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_35",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_是否篡改分辨率",
					"systemField": "S_S_FM99af_is_lied_resolution",
					"originalName": "af_is_lied_resolution"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "是否开启了禁止追踪模式",
			"uuid": "342985367288423eb5a03184bc94774a",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_36",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_是否开启了禁止追踪模式",
					"systemField": "S_S_FM99af_is_not_track",
					"originalName": "af_is_not_track"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "是否调试模式",
			"uuid": "e1cbd29deeb0431da2a02069535c3f07",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_37",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_是否调试模式",
					"systemField": "S_S_FM99af_is_ptraced",
					"originalName": "af_is_ptraced"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "是否xPosed",
			"uuid": "281ff9bda3374d68a1e088dbb41e5458",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_38",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_是否xPosed",
					"systemField": "S_S_FM99af_is_xposed",
					"originalName": "af_is_xposed"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "是否有cycript框架",
			"uuid": "2e74ea57958b45ac8d2e9ffe3bdfa274",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_39",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_是否有cycript框架",
					"systemField": "S_S_FM99af_is_cycript",
					"originalName": "af_is_cycript"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "是否安装了cydia",
			"uuid": "3dddbd07e1d64e61953c03ddbefd4d9b",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_40",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_是否安装了cydia",
					"systemField": "S_S_FM99af_is_libsubstrate",
					"originalName": "af_is_libsubstrate"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "是否使用了vpn",
			"uuid": "9b9b5c6d5f33400db39e3b9dfe4a313a",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_41",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_是否使用了vpn",
					"systemField": "S_S_FM99af_is_vpn",
					"originalName": "af_is_vpn"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "是否有dns劫持",
			"uuid": "b872c296c6ca4994a0d49198e9c97f65",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_42",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_是否有dns劫持",
					"systemField": "S_S_FM99af_is_dns_hijack",
					"originalName": "af_is_dns_hijack"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "是否被frida框架注入",
			"uuid": "751fd878608848ab90c12c49d9699d3f",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_43",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_是否被frida框架注入",
					"systemField": "S_S_FM99af_is_frida",
					"originalName": "af_is_frida"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "设备信息是否被篡改",
			"uuid": "5e45395e437248b6b6dce8136d41bc62",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_44",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_设备信息是否被篡改",
					"systemField": "S_S_FM99af_is_modify",
					"originalName": "af_is_modify"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "是否代理",
			"uuid": "045dbdbf32ce46a19e24f385937af2df",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_45",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_是否代理",
					"systemField": "S_S_FM99af_is_proxy",
					"originalName": "af_is_proxy"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "是否root",
			"uuid": "b8cd8fca8bd64ef292958245b94cf90d",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_46",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_是否root",
					"systemField": "S_S_FM99af_is_root",
					"originalName": "af_is_root"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "是否多开",
			"uuid": "50c37704d6c2443baeb68ff2b9894b46",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_47",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_是否多开",
					"systemField": "S_S_FM99af_is_double",
					"originalName": "af_is_double"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "是否模拟器/虚拟机",
			"uuid": "b89c1efc80c745ac9013de3d35e83792",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_48",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_是否模拟器/虚拟机",
					"systemField": "S_S_FM99af_is_emulator",
					"originalName": "af_is_emulator"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "浏览器是否被篡改",
			"uuid": "17c07549866e4eb1ba67322f8e7e3c36",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_49",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_浏览器是否被篡改",
					"systemField": "S_S_FM99af_is_lied_browser",
					"originalName": "af_is_lied_browser"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "是否加载了非系统动态库",
			"uuid": "db983786abbe4aaba9cb4a5f8ccf74df",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_50",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_是否加载了非系统动态库",
					"systemField": "S_S_FM99af_is_sys_library",
					"originalName": "af_is_sys_library"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "短时间内设备机型发生变化数_7d",
			"uuid": "15e2507a272e4274b6845eabb12b55d3",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_51",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_7天内设备机型发生变化数",
					"systemField": "S_N_FM99af_logmodel_7d_cnt",
					"originalName": "af_logmodel_7d_cnt"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "短时间内设备机型发生变化数_30d",
			"uuid": "5ac2529507af40f9b81315bbf0014084",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_52",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_30天内设备机型发生变化数",
					"systemField": "S_N_FM99af_logmodel_30d_cnt",
					"originalName": "af_logmodel_30d_cnt"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "短时间内设备机型发生变化数_60d",
			"uuid": "0815b4e8af0a4637b6f44fd0765fcb4f",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0403_53",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_60天内设备机型发生变化数",
					"systemField": "S_N_FM99af_logmodel_60d_cnt",
					"originalName": "af_logmodel_60d_cnt"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一身份证关联店铺数",
			"uuid": "b952415fc8084c7ca8dc7c1587396b56",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0405_16",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_同一身份证关联店铺数",
					"systemField": "S_N_FM99af_sameidcard_difcom_cnt",
					"originalName": "af_sameidcard_difcom_cnt"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一社会信用代码对应不同客户数",
			"uuid": "5f76513edb714d7886865e98572076f4",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0407_1",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_同一社会信用代码对应不同客户数",
					"systemField": "S_N_FM99af_samecode_difcust_cnt",
					"originalName": "af_samecode_difcust_cnt"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "同一公司名+地址对应不同客户数",
			"uuid": "dd481bd7990f45e59fc9a103d29ffc79",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_35",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_同一公司名+地址对应不同客户数",
					"systemField": "S_N_FM99af_samecom_difcust_cnt",
					"originalName": "af_samecom_difcust_cnt"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "7天内距离当前用信定位地址500米以内的用信人数",
			"uuid": "c6674f5adc884adc9d23afb978e7a4df",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_36",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_af_7days_loan_500m_xdgps_cnt_l",
					"systemField": "S_N_FM99af_7days_loan_500m_xdgps_cnt_l",
					"originalName": "af_7days_loan_500m_xdgps_cnt_l"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "3天内距离当前用信定位地址500米以内的用信人数",
			"uuid": "36d6f6c08bb641b3bff1f128d2202b16",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_37",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_af_3days_loan_500m_xdgps_cnt_l",
					"systemField": "S_N_FM99af_3days_loan_500m_xdgps_cnt_l",
					"originalName": "af_3days_loan_500m_xdgps_cnt_l"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "30天内距离当前用信定位地址500米以内的用信人数",
			"uuid": "ccb285eda8cc485793aa12a65a5634cb",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_38",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_af_30d_loan_500m_xdgps_cnt_l",
					"systemField": "S_N_FM99af_30d_loan_500m_xdgps_cnt_l",
					"originalName": "af_30d_loan_500m_xdgps_cnt_l"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "24小时内距离当前用信定位地址500米以内的用信人数",
			"uuid": "d8ab19e7f59543e687e72cae648097c6",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_39",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_af_24h_loan_500m_xdgps_cnt_l",
					"systemField": "S_N_FM99af_24h_loan_500m_xdgps_cnt_l",
					"originalName": "af_24h_loan_500m_xdgps_cnt_l"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "1小时内距离当前用信定位地址500米以内的用信人数",
			"uuid": "10a3a4bcfb824fb1b57609c6a4663551",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_40",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_af_1h_loan_500m_xdgps_cnt_l",
					"systemField": "S_N_FM99af_1h_loan_500m_xdgps_cnt_l",
					"originalName": "af_1h_loan_500m_xdgps_cnt_l"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "15分钟内距离当前用信定位地址500米以内的用信人数",
			"uuid": "795775e60edc4552be556ffa0d0fe76b",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_41",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_af_15min_loan_500m_xdgps_cnt_l",
					"systemField": "S_N_FM99af_15min_loan_500m_xdgps_cnt_l",
					"originalName": "af_15min_loan_500m_xdgps_cnt_l"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "7天内距离当前用信的定位地址500米以内的用信触黑人数",
			"uuid": "d0311a4eafdc4196bcd9518eab1b0368",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_42",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_7天内距离当前用信的定位地址500米以内的用信触黑人数",
					"systemField": "S_N_FM99af_7days_loan_500m_xdgps_black_cnt_l",
					"originalName": "af_7days_loan_500m_xdgps_black_cnt_l"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "3天内距离当前用信的定位地址500米以内的用信触黑人数",
			"uuid": "22cf040106d04480b2bae311952c6ea3",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_43",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_3天内距离当前用信的定位地址500米以内的用信触黑人数",
					"systemField": "S_N_FM99af_3days_loan_500m_xdgps_black_cnt_l",
					"originalName": "af_3days_loan_500m_xdgps_black_cnt_l"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "30天内距离当前用信的定位地址500米以内的用信触黑人数",
			"uuid": "5394d9eae7ba4c55874c66ca84c563cb",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_44",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_30天内距离当前用信的定位地址500米以内的用信触黑人数",
					"systemField": "S_N_FM99af_30d_loan_500m_xdgps_black_cnt_l",
					"originalName": "af_30d_loan_500m_xdgps_black_cnt_l"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "24小时内距离当前用信的定位地址500米以内的用信触黑人数",
			"uuid": "76c4ae4b632d4142ba8a4d4abe75468c",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_45",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_24小时内距离当前用信的定位地址500米以内的用信触黑人数",
					"systemField": "S_N_FM99af_24h_loan_500m_xdgps_black_cnt_l",
					"originalName": "af_24h_loan_500m_xdgps_black_cnt_l"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "1小时内距离当前用信的定位地址500米以内的用信触黑人数",
			"uuid": "80c76fb2938247328c8445a815745d1e",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_46",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_1小时内距离当前用信的定位地址500米以内的用信触黑人数",
					"systemField": "S_N_FM99af_1h_loan_500m_xdgps_black_cnt_l",
					"originalName": "af_1h_loan_500m_xdgps_black_cnt_l"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "15分钟内距离当前用信的定位地址500米以内的用信触黑人数",
			"uuid": "6be12f9b62054e4cacf485936c817ddd",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_47",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_15分钟内距离当前用信的定位地址500米以内的用信触黑人数",
					"systemField": "S_N_FM99af_15min_loan_500m_xdgps_black_cnt_l",
					"originalName": "af_15min_loan_500m_xdgps_black_cnt_l"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "7天内距离当前用信定位地址500米以内的用信逾期60+人数",
			"uuid": "50ff2ddc8bc243a99af871f4d9cbe31e",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_48",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_af_7days_500m_xdgps_dpd60_cnt_l",
					"systemField": "S_N_FM99af_7days_500m_xdgps_dpd60_cnt_l",
					"originalName": "af_7days_500m_xdgps_dpd60_cnt_l"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "3天内距离当前用信定位地址500米以内的用信逾期60+人数",
			"uuid": "f4624ce23d684ce6941bfabd11cd2a7e",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_49",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_af_3days_500m_xdgps_dpd60_cnt_l",
					"systemField": "S_N_FM99af_3days_500m_xdgps_dpd60_cnt_l",
					"originalName": "af_3days_500m_xdgps_dpd60_cnt_l"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "30天内距离当前用信定位地址500米以内的用信逾期60+人数",
			"uuid": "00cbafadd09a46a795e2ef3086db549c",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_50",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_af_30d_500m_xdgps_dpd60_cnt_l",
					"systemField": "S_N_FM99af_30d_500m_xdgps_dpd60_cnt_l",
					"originalName": "af_30d_500m_xdgps_dpd60_cnt_l"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "24小时内距离当前用信定位地址500米以内的用信逾期60+人数",
			"uuid": "76827e91049d467fae4245b892db1515",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_51",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_af_24h_500m_xdgps_dpd60_cnt_l",
					"systemField": "S_N_FM99af_24h_500m_xdgps_dpd60_cnt_l",
					"originalName": "af_24h_500m_xdgps_dpd60_cnt_l"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "1小时内距离当前用信定位地址500米以内的用信逾期60+人数",
			"uuid": "4c640689900f4d0a8bd626afef5d6740",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_52",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_af_1h_500m_xdgps_dpd60_cnt_l",
					"systemField": "S_N_FM99af_1h_500m_xdgps_dpd60_cnt_l",
					"originalName": "af_1h_500m_xdgps_dpd60_cnt_l"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "15分钟内距离当前用信定位地址500米以内的用信逾期60+人数",
			"uuid": "c68079dc11c54cec9a80978a43585e5c",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_53",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_af_15min_500m_xdgps_dpd60_cnt_l",
					"systemField": "S_N_FM99af_15min_500m_xdgps_dpd60_cnt_l",
					"originalName": "af_15min_500m_xdgps_dpd60_cnt_l"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "信贷场景内（授信、用信）15分钟内定位地址GPS间的距离",
			"uuid": "80e8ad725a1a4430b817b82ecc184cf8",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0401_54",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_信贷场景内（授信、用信）15分钟内定位地址GPS间的距离",
					"systemField": "S_F_FM99af_xd_credit_15min_xdgps_dis_ql",
					"originalName": "af_xd_credit_15min_xdgps_dis_ql"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "客户属于全属性团的对应的客户数",
			"uuid": "216e0d68154e42edb4d1b1e9c9edaa3d",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0408_1",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_客户属于全属性团的对应的客户数",
					"systemField": "S_N_FM99af_all_tuan_code_cnt_q",
					"originalName": "af_all_tuan_code_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "客户属于手机团的对应的客户数",
			"uuid": "51d346bae26e496dac8ec5e73ca9126c",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0408_2",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_客户属于手机团的对应的客户数",
					"systemField": "S_N_FM99af_mobile_tuan_code_cnt_q",
					"originalName": "af_mobile_tuan_code_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "客户属于ip团的对应的客户数",
			"uuid": "ca7b598b79c34084ab0deb87f278d0f0",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0408_3",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_客户属于ip团的对应的客户数",
					"systemField": "S_N_FM99af_ip_tuan_code_cnt_q",
					"originalName": "af_ip_tuan_code_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "客户属于设备团的对应的客户数",
			"uuid": "4697b05139b448bda4af1224f0810c60",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXUI0408_4",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_客户属于设备团的对应的客户数",
					"systemField": "S_N_FM99af_dev_tuan_code_cnt_q",
					"originalName": "af_dev_tuan_code_cnt_q"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 1,
			"name": "距离鹏元企业信息上次成功调用的时差",
			"uuid": "9478436772ef4b9a8740933f07cfc9d5",
			"round": "round_4",
			"testRun": 0,
			"customId": "MUFXPY0501_10",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "217",
					"type": "systemField",
					"description": "富民变量_距离鹏元企业信息上次成功调用的时差",
					"systemField": "S_N_FM99af_datediff_check_py_l",
					"originalName": "af_datediff_check_py_l"
				}
			],
			"policyName": "安全网公共模块_关联校验_AF100004_1_特定产品"
		},
		{
			"hit": 0,
			"name": "近1天营销渠道关联的客户数量较多",
			"uuid": "24a9bd046bb749aa9bded95778c42252",
			"round": "round_4",
			"testRun": 0,
			"customId": "PSFNAP_1",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_近1天营销渠道关联的客户数量",
					"systemField": "S_N_FM99af_samechannel_apply_1d_cust_cnt_q",
					"originalName": "af_samechannel_apply_1d_cust_cnt_q"
				}
			],
			"policyName": "轮次4_反欺诈"
		},
		{
			"hit": 0,
			"name": "近7天营销渠道关联的客户数量较多",
			"uuid": "87fd8c92f71b425e85909b1d42e781a3",
			"round": "round_4",
			"testRun": 0,
			"customId": "PSFNAP_2",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_近7天营销渠道关联的客户数量",
					"systemField": "S_N_FM99af_samechannel_apply_7d_cust_cnt_q",
					"originalName": "af_samechannel_apply_7d_cust_cnt_q"
				}
			],
			"policyName": "轮次4_反欺诈"
		},
		{
			"hit": 0,
			"name": "近30天营销渠道关联的客户数量较多",
			"uuid": "3ce7b7b0c6e342efa938192914c620fb",
			"round": "round_4",
			"testRun": 0,
			"customId": "PSFNAP_3",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_近30天营销渠道关联的客户数量",
					"systemField": "S_N_FM99af_samechannel_apply_30d_cust_cnt_q",
					"originalName": "af_samechannel_apply_30d_cust_cnt_q"
				}
			],
			"policyName": "轮次4_反欺诈"
		},
		{
			"hit": 0,
			"name": "近1小时营销渠道关联的客户数量较多",
			"uuid": "40510185eb6740af852c88ac0acc2051",
			"round": "round_4",
			"testRun": 0,
			"customId": "PSFNAP_4",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_近1小时营销渠道关联的客户数量",
					"systemField": "S_N_FM99af_samechannel_apply_1h_cust_cnt_q",
					"originalName": "af_samechannel_apply_1h_cust_cnt_q"
				}
			],
			"policyName": "轮次4_反欺诈"
		},
		{
			"hit": 0,
			"name": "近1天营销渠道关联的gps小格子数量较多",
			"uuid": "bcad1de8ea6d48bd899f45f6b96c26e0",
			"round": "round_4",
			"testRun": 0,
			"customId": "PSFNAP_5",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999999997",
					"type": "systemField",
					"description": "富民变量_af_samechannel_apply_1d_gps3grid_cnt_q",
					"systemField": "S_N_FM99af_samechannel_apply_1d_gps3grid_cnt_q",
					"originalName": "af_samechannel_apply_1d_gps3grid_cnt_q"
				}
			],
			"policyName": "轮次4_反欺诈"
		},
		{
			"hit": 0,
			"name": "调用鹏元-企业信用报告查询（Registrationlnfo）失败",
			"uuid": "00b1c34cdf08488fa0c5ed5bde6da867",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXPYMR1",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VARSRV",
					"data": "1",
					"type": "systemField",
					"description": "接口状态_（95070）企业基本信息、高管以及股东信息、工商变更及行政处罚信息",
					"systemField": "S_N_FM99SRVpy_ent_registrationlnfo_flag",
					"originalName": "py_ent_registrationlnfo_flag"
				}
			],
			"policyName": "富税贷_贷前人工审核通用模块_鹏元_FSD_MR_PY_0001"
		},
		{
			"hit": 0,
			"name": "鹏元股东持股比例校验",
			"uuid": "638dc79a62c54121b9bcbadfb4053dbc",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXPYMR1_001",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "90.000000",
					"type": "systemField",
					"description": "富民变量_鹏元企业信用报告申请人持股比例",
					"systemField": "S_F_FM99py_regi_qy_share_contributive_percent",
					"originalName": "py_regi_qy_share_contributive_percent"
				},
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_鹏元企业信用报告申请人为股东",
					"systemField": "S_N_FM99py_regi_qy_share_name",
					"originalName": "py_regi_qy_share_name"
				},
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_鹏元企业信用报告授信申请人为法人",
					"systemField": "S_N_FM99py_regi_qy_artificial_name",
					"originalName": "py_regi_qy_artificial_name"
				}
			],
			"policyName": "富税贷_贷前人工审核通用模块_鹏元_FSD_MR_PY_0001"
		},
		{
			"hit": 0,
			"name": "鹏元机构持股比例较大（法人）",
			"uuid": "4f9dc7104fd4491bb6c23ded83dc74ee",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXPYMR1_002",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "90.000000",
					"type": "systemField",
					"description": "富民变量_鹏元企业信用报告申请人持股比例",
					"systemField": "S_F_FM99py_regi_qy_share_contributive_percent",
					"originalName": "py_regi_qy_share_contributive_percent"
				},
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_鹏元企业信用报告机构持股比例",
					"systemField": "S_F_FM99py_regi_qy_org_contributive_percent",
					"originalName": "py_regi_qy_org_contributive_percent"
				},
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_鹏元企业信用报告授信申请人为法人",
					"systemField": "S_N_FM99py_regi_qy_artificial_name",
					"originalName": "py_regi_qy_artificial_name"
				}
			],
			"policyName": "富税贷_贷前人工审核通用模块_鹏元_FSD_MR_PY_0001"
		},
		{
			"hit": 0,
			"name": "鹏元失效，需进行工商校验",
			"uuid": "22b6075867d14b14855e3496d7c03840",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXPYMR1_003",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_鹏元企业信用报告申请人为股东",
					"systemField": "S_N_FM99py_regi_qy_share_name",
					"originalName": "py_regi_qy_share_name"
				},
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_鹏元企业信用报告授信申请人为法人",
					"systemField": "S_N_FM99py_regi_qy_artificial_name",
					"originalName": "py_regi_qy_artificial_name"
				}
			],
			"policyName": "富税贷_贷前人工审核通用模块_鹏元_FSD_MR_PY_0001"
		},
		{
			"hit": 0,
			"name": "法人或股东疑似变更时间过短（鹏元人工）",
			"uuid": "3f2cc895eb0b4c71928f0425e8ded220",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXPYMR1_004",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "492.0",
					"type": "systemField",
					"description": "富民变量_鹏元企业信用报告股东变更时间距今天数",
					"systemField": "S_N_FM99py_regi_qy_share_contributive_days",
					"originalName": "py_regi_qy_share_contributive_days"
				},
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_鹏元企业信用报告授信申请人为法人",
					"systemField": "S_N_FM99py_regi_qy_artificial_name",
					"originalName": "py_regi_qy_artificial_name"
				},
				{
					"src": "VAR",
					"data": "492",
					"type": "systemField",
					"description": "富民变量_鹏元企业信用报告法人变更天数",
					"systemField": "S_N_FM99py_regi_qy_legal_alt_days",
					"originalName": "py_regi_qy_legal_alt_days"
				}
			],
			"policyName": "富税贷_贷前人工审核通用模块_鹏元_FSD_MR_PY_0001"
		},
		{
			"hit": 0,
			"name": "调用鹏元-企业信用报告查询（Registrationlnfo）失败",
			"uuid": "f9777e61a07041e6acb95b96221527d3",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXPY1",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VARSRV",
					"data": "1",
					"type": "systemField",
					"description": "接口状态_（95070）企业基本信息、高管以及股东信息、工商变更及行政处罚信息",
					"systemField": "S_N_FM99SRVpy_ent_registrationlnfo_flag",
					"originalName": "py_ent_registrationlnfo_flag"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PY_HC_0001"
		},
		{
			"hit": 0,
			"name": "鹏元企业信用报告-注册地不在准入区域",
			"uuid": "b06f9a2b177c4df998c2063b9fbb5260",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXPY1_001",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "350125",
					"type": "systemField",
					"description": "富民变量_鹏元企业信用报告注册地",
					"systemField": "S_S_FM99py_regi_qy_register_area_code",
					"originalName": "py_regi_qy_register_area_code"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PY_HC_0001"
		},
		{
			"hit": 0,
			"name": "鹏元企业信用报告-企业成立年限校验",
			"uuid": "3dab906ecb50485fa2a86b93c7393a9f",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXPY1_002",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1126",
					"type": "systemField",
					"description": "富民变量_鹏元企业信用报告成立天数",
					"systemField": "S_N_FM99py_regi_qy_manage_days",
					"originalName": "py_regi_qy_manage_days"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PY_HC_0001"
		},
		{
			"hit": 0,
			"name": "鹏元企业信用报告-企业类型不符合要求",
			"uuid": "51511b81e968427f96bb592e6d78443b",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXPY1_003",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "有限责任公司(自然人投资或控股)",
					"type": "systemField",
					"description": "富民变量_鹏元企业信用报告类型名称",
					"systemField": "S_S_FM99py_regi_qy_corp_type_caption",
					"originalName": "py_regi_qy_corp_type_caption"
				},
				{
					"src": "VAR",
					"data": "福建省源森建筑劳务有限公司",
					"type": "systemField",
					"description": "富民变量_鹏元企业信用报告名称",
					"systemField": "S_S_FM99py_regi_qy_corp_name",
					"originalName": "py_regi_qy_corp_name"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PY_HC_0001"
		},
		{
			"hit": 0,
			"name": "鹏元申请人不是该企业法人或者股东",
			"uuid": "0b89df332f174a239264c59ebfc8e85a",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXPY1_004",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_鹏元企业信用报告申请人为股东",
					"systemField": "S_N_FM99py_regi_qy_share_name",
					"originalName": "py_regi_qy_share_name"
				},
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_鹏元企业信用报告授信申请人为法人",
					"systemField": "S_N_FM99py_regi_qy_artificial_name",
					"originalName": "py_regi_qy_artificial_name"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PY_HC_0001"
		},
		{
			"hit": 0,
			"name": "鹏元申请人持股比例不符合要求",
			"uuid": "158061075c7f4042ae34537416a8ccf8",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXPY1_005",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "90.000000",
					"type": "systemField",
					"description": "富民变量_鹏元企业信用报告申请人持股比例",
					"systemField": "S_F_FM99py_regi_qy_share_contributive_percent",
					"originalName": "py_regi_qy_share_contributive_percent"
				},
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_鹏元企业信用报告机构持股比例",
					"systemField": "S_F_FM99py_regi_qy_org_contributive_percent",
					"originalName": "py_regi_qy_org_contributive_percent"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PY_HC_0001"
		},
		{
			"hit": 0,
			"name": "鹏元企业经营非存续",
			"uuid": "26a3a83195934212a47371a32698e0bd",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXPY1_006",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_鹏元企业信用报告经营状态是否正常",
					"systemField": "S_N_FM99py_regi_qy_status_id",
					"originalName": "py_regi_qy_status_id"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PY_HC_0001"
		},
		{
			"hit": 0,
			"name": "鹏元企业经营期限到期",
			"uuid": "cd04b09adff741c0840362f5b9b0a756",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXPY1_007",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_鹏元企业信用报告经营期限是否到期",
					"systemField": "S_N_FM99py_regi_qy_run_staus",
					"originalName": "py_regi_qy_run_staus"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PY_HC_0001"
		},
		{
			"hit": 0,
			"name": "法人或股东变更时间过短",
			"uuid": "8a944162696c42b2b2578d14d448a263",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXPY1_009",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "492.0",
					"type": "systemField",
					"description": "富民变量_鹏元企业信用报告股东变更时间距今天数",
					"systemField": "S_N_FM99py_regi_qy_share_contributive_days",
					"originalName": "py_regi_qy_share_contributive_days"
				},
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_鹏元企业信用报告授信申请人为法人",
					"systemField": "S_N_FM99py_regi_qy_artificial_name",
					"originalName": "py_regi_qy_artificial_name"
				},
				{
					"src": "VAR",
					"data": "492",
					"type": "systemField",
					"description": "富民变量_鹏元企业信用报告法人变更天数",
					"systemField": "S_N_FM99py_regi_qy_legal_alt_days",
					"originalName": "py_regi_qy_legal_alt_days"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PY_HC_0001"
		},
		{
			"hit": 0,
			"name": "中国司法研究院查询涉诉信息-自然人（litigationInfoPeople）调用失败",
			"uuid": "63c512494cc74360842d1a5fe57f1db6",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXCJMR1",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VARSRV",
					"data": "1",
					"type": "systemField",
					"description": "接口状态_涉诉信息公开模型（个人）",
					"systemField": "S_N_FM99SRVzgfy_litigation_info_people_flag",
					"originalName": "zgfy_litigation_info_people_flag"
				}
			],
			"policyName": "富税贷_贷前人工审核通用模块_法研_FSD_MR_CJ_0001"
		},
		{
			"hit": 0,
			"name": "法研客户命中行政违法记录过多",
			"uuid": "6a711ba9bd5d4bf1901e9d2adf6c05f7",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXCJMR1_001",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研个人近2年行政违法案件数",
					"systemField": "S_N_FM99zgfy_gr_admin_count_total_2y",
					"originalName": "zgfy_gr_admin_count_total_2y"
				}
			],
			"policyName": "富税贷_贷前人工审核通用模块_法研_FSD_MR_CJ_0001"
		},
		{
			"hit": 0,
			"name": "法研客户当前有被执行信息",
			"uuid": "04c3077d1aaf420e9d82e2deecf1f45d",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXCJMR1_002",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研个人执行案件被告未结案总数",
					"systemField": "S_N_FM99zgfy_gr_implement_count_wei_beigao",
					"originalName": "zgfy_gr_implement_count_wei_beigao"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研个人执行案件被告已结案金额等级",
					"systemField": "S_N_FM99zgfy_gr_implement_money_jie_beigao",
					"originalName": "zgfy_gr_implement_money_jie_beigao"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研个人最近一次执行案件日期",
					"systemField": "S_S_FM99zgfy_gr_implement_last_time_anjian",
					"originalName": "zgfy_gr_implement_last_time_anjian"
				},
				{
					"data": "Thu Jan 12 14:56:26 GMT+08:00 2023",
					"type": "systemField",
					"description": "进件时间",
					"systemField": "S_D_EVENTOCCURTIME"
				}
			],
			"policyName": "富税贷_贷前人工审核通用模块_法研_FSD_MR_CJ_0001"
		},
		{
			"hit": 0,
			"name": "法研客户个人涉诉排查",
			"uuid": "88ccc64bff024eaca43de787a2a89b81",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXCJMR1_003",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研个人最近一次案件日期",
					"systemField": "S_S_FM99zgfy_gr_last_time_anjian",
					"originalName": "zgfy_gr_last_time_anjian"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研个人被告未结案总数",
					"systemField": "S_N_FM99zgfy_gr_count_wei_beigao",
					"originalName": "zgfy_gr_count_wei_beigao"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研个人被告已结案金额等级",
					"systemField": "S_N_FM99zgfy_gr_money_jie_beigao",
					"originalName": "zgfy_gr_money_jie_beigao"
				},
				{
					"data": "Thu Jan 12 14:56:26 GMT+08:00 2023",
					"type": "systemField",
					"description": "进件时间",
					"systemField": "S_D_EVENTOCCURTIME"
				}
			],
			"policyName": "富税贷_贷前人工审核通用模块_法研_FSD_MR_CJ_0001"
		},
		{
			"hit": 0,
			"name": "法研客户命中被执行标的金额限制",
			"uuid": "b67e524c78ef4f5b8119baaaeb353ab5",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXCJMR1_004",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研个人执行案件被告已结案金额等级",
					"systemField": "S_N_FM99zgfy_gr_implement_money_jie_beigao",
					"originalName": "zgfy_gr_implement_money_jie_beigao"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研个人最近一次执行案件日期",
					"systemField": "S_S_FM99zgfy_gr_implement_last_time_anjian",
					"originalName": "zgfy_gr_implement_last_time_anjian"
				},
				{
					"data": "Thu Jan 12 14:56:26 GMT+08:00 2023",
					"type": "systemField",
					"description": "进件时间",
					"systemField": "S_D_EVENTOCCURTIME"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研个人执行案件被告未结案金额等级",
					"systemField": "S_N_FM99zgfy_gr_implement_money_wei_beigao",
					"originalName": "zgfy_gr_implement_money_wei_beigao"
				}
			],
			"policyName": "富税贷_贷前人工审核通用模块_法研_FSD_MR_CJ_0001"
		},
		{
			"hit": 0,
			"name": "民事案件-客户个人近1年重要案由已结案不利涉诉最大涉诉金额等级过大",
			"uuid": "bcada6ea66bc4038a23a674ba6ac4664",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXCJMR1_005",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研民事案件客户个人近1年重要案由已结案不利涉诉最大涉诉金额等级",
					"systemField": "S_F_FM99zgfy_gr_ms_1yearfinish_imp_unbeftmax_dengji",
					"originalName": "zgfy_gr_ms_1yearfinish_imp_unbeftmax_dengji"
				}
			],
			"policyName": "富税贷_贷前人工审核通用模块_法研_FSD_MR_CJ_0001"
		},
		{
			"hit": 0,
			"name": "民事案件-客户个人1年至2年重要案由已结案不利涉诉最大涉诉金额等级过大",
			"uuid": "ac1c877d57c74be1a85ff0b10aa05179",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXCJMR1_006",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研民事案件客户个人1年至2年重要案由已结案不利涉诉最大涉诉金额等级",
					"systemField": "S_F_FM99zgfy_gr_ms_1yeart2yearfinish_imp_unbeftmax_dengji",
					"originalName": "zgfy_gr_ms_1yeart2yearfinish_imp_unbeftmax_dengji"
				}
			],
			"policyName": "富税贷_贷前人工审核通用模块_法研_FSD_MR_CJ_0001"
		},
		{
			"hit": 0,
			"name": "执行案件-客户个人近1年重要案由已结案不利涉诉最大涉诉金额等级过大",
			"uuid": "15d978c25eaa4f85b9f2b5de08f918eb",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXCJMR1_007",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研执行案件客户个人近1年重要案由已结案不利涉诉最大涉诉金额等级",
					"systemField": "S_F_FM99zgfy_gr_zx_1yearfinish_imp_unbeftmax_dengji",
					"originalName": "zgfy_gr_zx_1yearfinish_imp_unbeftmax_dengji"
				}
			],
			"policyName": "富税贷_贷前人工审核通用模块_法研_FSD_MR_CJ_0001"
		},
		{
			"hit": 0,
			"name": "执行案件-客户个人1年至2年重要案由已结案不利涉诉最大涉诉金额等级过大",
			"uuid": "5c8d4d818a1b423d8e2c85c6804b4802",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXCJMR1_008",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研执行案件客户个人1年至2年重要案由已结案不利涉诉最大涉诉金额等级",
					"systemField": "S_F_FM99zgfy_gr_zx_1yeart2yearfinish_imp_unbeftmax_dengji",
					"originalName": "zgfy_gr_zx_1yeart2yearfinish_imp_unbeftmax_dengji"
				}
			],
			"policyName": "富税贷_贷前人工审核通用模块_法研_FSD_MR_CJ_0001"
		},
		{
			"hit": 0,
			"name": "民事案件-客户企业近1年重要案由已结案不利涉诉最大涉诉金额等级过大",
			"uuid": "bd00f46303b545bb9551ef9340fa4a62",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXCJMR1_009",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研民事案件客户企业近1年重要案由已结案不利涉诉最大涉诉金额等级",
					"systemField": "S_F_FM99zgfy_qy_ms_1yearfinish_imp_unbeftmax_dengji",
					"originalName": "zgfy_qy_ms_1yearfinish_imp_unbeftmax_dengji"
				}
			],
			"policyName": "富税贷_贷前人工审核通用模块_法研_FSD_MR_CJ_0001"
		},
		{
			"hit": 0,
			"name": "民事案件-客户企业1年至2年重要案由已结案不利涉诉最大涉诉金额等级过大",
			"uuid": "8f413ff12dd24797a0929f2b0eeda7da",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXCJMR1_010",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研民事案件客户企业1年至2年重要案由已结案不利涉诉最大涉诉金额等级",
					"systemField": "S_F_FM99zgfy_qy_ms_1yeart2yearfinish_imp_unbeftmax_dengji",
					"originalName": "zgfy_qy_ms_1yeart2yearfinish_imp_unbeftmax_dengji"
				}
			],
			"policyName": "富税贷_贷前人工审核通用模块_法研_FSD_MR_CJ_0001"
		},
		{
			"hit": 0,
			"name": "中国司法研究院查询涉诉信息-自然人（litigationInfoPeople）调用失败",
			"uuid": "8f5cdcf16f0b4163a7ada23e627a994f",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXCJ1",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VARSRV",
					"data": "1",
					"type": "systemField",
					"description": "接口状态_涉诉信息公开模型（个人）",
					"systemField": "S_N_FM99SRVzgfy_litigation_info_people_flag",
					"originalName": "zgfy_litigation_info_people_flag"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_CJ_HC_0001"
		},
		{
			"hit": 0,
			"name": "法研客户存在刑事案件",
			"uuid": "c46a01bd045045909eda644a50bb1877",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXCJ1_002",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研个人存在刑事案件被告历史",
					"systemField": "S_N_FM99zgfy_gr_is_criminal_beigao",
					"originalName": "zgfy_gr_is_criminal_beigao"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_CJ_HC_0001"
		},
		{
			"hit": 0,
			"name": "法研客户涉诉司法矩阵拒绝",
			"uuid": "8d80ef6fec654ec3905c3ca13db447c5",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXCJ1_003",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研民事案件客户个人1年至2年重要案由已结案不利涉诉最大涉诉金额等级",
					"systemField": "S_F_FM99zgfy_gr_ms_1yeart2yearfinish_imp_unbeftmax_dengji",
					"originalName": "zgfy_gr_ms_1yeart2yearfinish_imp_unbeftmax_dengji"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研民事案件客户个人近1年非重要案由已结案不利涉诉最大涉诉金额等级",
					"systemField": "S_F_FM99zgfy_gr_ms_1yearfinish_unimp_unbeftmax_dengji",
					"originalName": "zgfy_gr_ms_1yearfinish_unimp_unbeftmax_dengji"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研民事案件客户个人近1年重要案由已结案不利涉诉最大涉诉金额等级",
					"systemField": "S_F_FM99zgfy_gr_ms_1yearfinish_imp_unbeftmax_dengji",
					"originalName": "zgfy_gr_ms_1yearfinish_imp_unbeftmax_dengji"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_CJ_HC_0001"
		},
		{
			"hit": 0,
			"name": "中国司法研究院企业查询涉诉信息-组织机构（litigationInfoOrg）调用失败",
			"uuid": "1bf8a58311b4423c88fc91f54186aa74",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXCJMR2",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VARSRV",
					"data": "1",
					"type": "systemField",
					"description": "接口状态_涉诉信息公开模型（企业）",
					"systemField": "S_N_FM99SRVzgfy_litigation_info_org_flag",
					"originalName": "zgfy_litigation_info_org_flag"
				}
			],
			"policyName": "富税贷_贷前人工审核通用模块_法研_FSD_MR_CJ_0002"
		},
		{
			"hit": 0,
			"name": "企业命中被执行公司排查",
			"uuid": "91b370d02a174272b6af6498a180190b",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXCJMR2_001",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研企业执行案件被告未结案总数",
					"systemField": "S_N_FM99zgfy_qy_implement_count_wei_beigao",
					"originalName": "zgfy_qy_implement_count_wei_beigao"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研企业最近一次执行案件日期",
					"systemField": "S_S_FM99zgfy_qy_implement_last_time_anjian",
					"originalName": "zgfy_qy_implement_last_time_anjian"
				},
				{
					"data": "Thu Jan 12 14:56:26 GMT+08:00 2023",
					"type": "systemField",
					"description": "进件时间",
					"systemField": "S_D_EVENTOCCURTIME"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研企业执行案件被告已结案金额等级",
					"systemField": "S_N_FM99zgfy_qy_implement_money_jie_beigao",
					"originalName": "zgfy_qy_implement_money_jie_beigao"
				}
			],
			"policyName": "富税贷_贷前人工审核通用模块_法研_FSD_MR_CJ_0002"
		},
		{
			"hit": 0,
			"name": "企业涉诉排查",
			"uuid": "b9e9a218dd394f6386b2025bc784bb61",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXCJMR2_002",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研企业最近一次案件日期",
					"systemField": "S_S_FM99zgfy_qy_last_time_anjian",
					"originalName": "zgfy_qy_last_time_anjian"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研企业被告未结案总数",
					"systemField": "S_N_FM99zgfy_qy_count_wei_beigao",
					"originalName": "zgfy_qy_count_wei_beigao"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研企业第三人未结案总数",
					"systemField": "S_N_FM99zgfy_qy_count_wei_other",
					"originalName": "zgfy_qy_count_wei_other"
				},
				{
					"data": "Thu Jan 12 14:56:26 GMT+08:00 2023",
					"type": "systemField",
					"description": "进件时间",
					"systemField": "S_D_EVENTOCCURTIME"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研企业被告已结案金额等级",
					"systemField": "S_N_FM99zgfy_qy_money_jie_beigao",
					"originalName": "zgfy_qy_money_jie_beigao"
				}
			],
			"policyName": "富税贷_贷前人工审核通用模块_法研_FSD_MR_CJ_0002"
		},
		{
			"hit": 0,
			"name": "企业行政违法记录排查",
			"uuid": "bf5257df7ace4112a35c66f2fcc9f9d3",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXCJMR2_003",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研企业近2年行政违法案件数",
					"systemField": "S_N_FM99zgfy_qy_admin_count_total_2y",
					"originalName": "zgfy_qy_admin_count_total_2y"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研企业近1年行政违法案件数",
					"systemField": "S_N_FM99zgfy_qy_admin_count_total_1y",
					"originalName": "zgfy_qy_admin_count_total_1y"
				}
			],
			"policyName": "富税贷_贷前人工审核通用模块_法研_FSD_MR_CJ_0002"
		},
		{
			"hit": 0,
			"name": "企业涉案",
			"uuid": "eaf15a49c4744d7196a6ea0aad22d5d1",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXCJMR2_004",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研企业执行案件被告未结案金额等级",
					"systemField": "S_N_FM99zgfy_qy_implement_money_wei_beigao",
					"originalName": "zgfy_qy_implement_money_wei_beigao"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研企业最近一次执行案件日期",
					"systemField": "S_S_FM99zgfy_qy_implement_last_time_anjian",
					"originalName": "zgfy_qy_implement_last_time_anjian"
				},
				{
					"data": "Thu Jan 12 14:56:26 GMT+08:00 2023",
					"type": "systemField",
					"description": "进件时间",
					"systemField": "S_D_EVENTOCCURTIME"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研企业执行案件被告已结案金额等级",
					"systemField": "S_N_FM99zgfy_qy_implement_money_jie_beigao",
					"originalName": "zgfy_qy_implement_money_jie_beigao"
				}
			],
			"policyName": "富税贷_贷前人工审核通用模块_法研_FSD_MR_CJ_0002"
		},
		{
			"hit": 0,
			"name": "中国司法研究院企业查询涉诉信息-组织机构（litigationInfoOrg）调用失败",
			"uuid": "6fde2209f3f54a24bfedb21b01517556",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXCJ2",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VARSRV",
					"data": "1",
					"type": "systemField",
					"description": "接口状态_涉诉信息公开模型（企业）",
					"systemField": "S_N_FM99SRVzgfy_litigation_info_org_flag",
					"originalName": "zgfy_litigation_info_org_flag"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_CJ_HC_0002"
		},
		{
			"hit": 0,
			"name": "企业存在刑事案件",
			"uuid": "f369d67660074877a151dd8dd201a27d",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXCJ2_002",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研企业存在刑事案件被告历史",
					"systemField": "S_N_FM99zgfy_qy_is_criminal_beigao",
					"originalName": "zgfy_qy_is_criminal_beigao"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_CJ_HC_0002"
		},
		{
			"hit": 0,
			"name": "企业客户涉诉司法矩阵拒绝",
			"uuid": "82c054c544f64279bde27b52901faf63",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXCJ2_003",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研民事案件客户企业近1年非重要案由已结案不利涉诉最大涉诉金额等级",
					"systemField": "S_F_FM99zgfy_qy_ms_1yearfinish_unimp_unbeftmax_dengji",
					"originalName": "zgfy_qy_ms_1yearfinish_unimp_unbeftmax_dengji"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研民事案件客户企业1年至2年重要案由已结案不利涉诉最大涉诉金额等级",
					"systemField": "S_F_FM99zgfy_qy_ms_1yeart2yearfinish_imp_unbeftmax_dengji",
					"originalName": "zgfy_qy_ms_1yeart2yearfinish_imp_unbeftmax_dengji"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研民事案件客户企业近1年重要案由已结案不利涉诉最大涉诉金额等级",
					"systemField": "S_F_FM99zgfy_qy_ms_1yearfinish_imp_unbeftmax_dengji",
					"originalName": "zgfy_qy_ms_1yearfinish_imp_unbeftmax_dengji"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_CJ_HC_0002"
		},
		{
			"hit": 0,
			"name": "中数接口调用失败或返回无数据",
			"uuid": "8cc859d34e8c404881e27354f07eac98",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXZSMR1",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VARSRV",
					"data": "1",
					"type": "systemField",
					"description": "接口状态_企业详情查询",
					"systemField": "S_N_FM99SRVzs_enterprise_info_flag",
					"originalName": "zs_enterprise_info_flag"
				}
			],
			"policyName": "富税贷_贷前人工审核通用模块_中数_FSD_MR_ZS_0001"
		},
		{
			"hit": 0,
			"name": "中数股东持股比例校验",
			"uuid": "db65cb6d64f84d4e95d2e81f35c1a173",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXZSMR1_001",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "90.0000",
					"type": "systemField",
					"description": "富民变量_中数申请人持股比例",
					"systemField": "S_F_FM99zs_enterprise_person_funded_ratio",
					"originalName": "zs_enterprise_person_funded_ratio"
				},
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_中数申请人为企业股东校验",
					"systemField": "S_F_FM99zs_enterprise_shareholder_is",
					"originalName": "zs_enterprise_shareholder_is"
				},
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_中数申请人为企业法人校验",
					"systemField": "S_F_FM99zs_enterprise_legalperson_is",
					"originalName": "zs_enterprise_legalperson_is"
				}
			],
			"policyName": "富税贷_贷前人工审核通用模块_中数_FSD_MR_ZS_0001"
		},
		{
			"hit": 0,
			"name": "中数机构持股比例较大（法人）",
			"uuid": "51ea9583f54e48adaafef516a4bbbfc3",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXZSMR1_002",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "90.0000",
					"type": "systemField",
					"description": "富民变量_中数申请人持股比例",
					"systemField": "S_F_FM99zs_enterprise_person_funded_ratio",
					"originalName": "zs_enterprise_person_funded_ratio"
				},
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_中数申请人为企业法人校验",
					"systemField": "S_F_FM99zs_enterprise_legalperson_is",
					"originalName": "zs_enterprise_legalperson_is"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中数企业机构持股比例",
					"systemField": "S_F_FM99zs_enterprise_org_funded_ratio",
					"originalName": "zs_enterprise_org_funded_ratio"
				}
			],
			"policyName": "富税贷_贷前人工审核通用模块_中数_FSD_MR_ZS_0001"
		},
		{
			"hit": 0,
			"name": "中数失效，需进行工商校验",
			"uuid": "9e79bacfb50547ba9091fc9600357d4e",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXZSMR1_003",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_中数申请人为企业股东校验",
					"systemField": "S_F_FM99zs_enterprise_shareholder_is",
					"originalName": "zs_enterprise_shareholder_is"
				},
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_中数申请人为企业法人校验",
					"systemField": "S_F_FM99zs_enterprise_legalperson_is",
					"originalName": "zs_enterprise_legalperson_is"
				}
			],
			"policyName": "富税贷_贷前人工审核通用模块_中数_FSD_MR_ZS_0001"
		},
		{
			"hit": 0,
			"name": "法人或股东疑似变更时间过短（中数人工）",
			"uuid": "8f4c9b9793904b68833c55ac34d25f0a",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXZSMR1_004",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "492",
					"type": "systemField",
					"description": "富民变量_中数最近一次股东变更至今天数",
					"systemField": "S_F_FM99zs_enterprise_last_share_alt_days",
					"originalName": "zs_enterprise_last_share_alt_days"
				},
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_中数申请人为企业法人校验",
					"systemField": "S_F_FM99zs_enterprise_legalperson_is",
					"originalName": "zs_enterprise_legalperson_is"
				},
				{
					"src": "VAR",
					"data": "492",
					"type": "systemField",
					"description": "富民变量_中数最近一次法人变更至今天数",
					"systemField": "S_F_FM99zs_enterprise_last_legal_alt_days",
					"originalName": "zs_enterprise_last_legal_alt_days"
				}
			],
			"policyName": "富税贷_贷前人工审核通用模块_中数_FSD_MR_ZS_0001"
		},
		{
			"hit": 0,
			"name": "中数接口调用失败或返回无数据",
			"uuid": "c7610725a722466f94963c11ee3ca4be",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXZSHC1",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VARSRV",
					"data": "1",
					"type": "systemField",
					"description": "接口状态_企业详情查询",
					"systemField": "S_N_FM99SRVzs_enterprise_info_flag",
					"originalName": "zs_enterprise_info_flag"
				}
			],
			"policyName": "富税贷_贷前模块FSD_DQ_ZS_HC_0001"
		},
		{
			"hit": 0,
			"name": "中数注册地不在准入区域",
			"uuid": "6893a357c2d1433b9ded8266a335bb9c",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXZSHC1_001",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "350125",
					"type": "systemField",
					"description": "富民变量_中数企业行政区划代码",
					"systemField": "S_S_FM99zs_enterprise_regorg_code",
					"originalName": "zs_enterprise_regorg_code"
				}
			],
			"policyName": "富税贷_贷前模块FSD_DQ_ZS_HC_0001"
		},
		{
			"hit": 0,
			"name": "中数企业成立年限校验",
			"uuid": "b4315425ac7d4c4c8f50586a24d0ec17",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXZSHC1_002",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1126",
					"type": "systemField",
					"description": "富民变量_中数企业成立天数",
					"systemField": "S_F_FM99zs_enterprise_manage_days",
					"originalName": "zs_enterprise_manage_days"
				}
			],
			"policyName": "富税贷_贷前模块FSD_DQ_ZS_HC_0001"
		},
		{
			"hit": 0,
			"name": "中数企业信用报告-企业类型不符合要求",
			"uuid": "febe0ad2a0d74db3b5b6557d48280653",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXZSHC1_003",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "有限责任公司(自然人投资或控股)",
					"type": "systemField",
					"description": "富民变量_中数企业类型",
					"systemField": "S_S_FM99zs_enterprise_enttype",
					"originalName": "zs_enterprise_enttype"
				},
				{
					"data": "福建省源森建筑劳务有限公司",
					"type": "systemField",
					"description": "公司名称",
					"systemField": "S_S_COMPANYNAME"
				}
			],
			"policyName": "富税贷_贷前模块FSD_DQ_ZS_HC_0001"
		},
		{
			"hit": 0,
			"name": "法人或股东变更时间过短",
			"uuid": "18b3c9fd4bf64ccb9eafca58fe891d07",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXZSHC1_004",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "492",
					"type": "systemField",
					"description": "富民变量_中数申请人股东变更至今天数",
					"systemField": "S_F_FM99zs_enterprise_share_alt_days",
					"originalName": "zs_enterprise_share_alt_days"
				},
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_中数申请人为企业法人校验",
					"systemField": "S_F_FM99zs_enterprise_legalperson_is",
					"originalName": "zs_enterprise_legalperson_is"
				},
				{
					"src": "VAR",
					"data": "492",
					"type": "systemField",
					"description": "富民变量_中数申请人法人变更至今天数",
					"systemField": "S_F_FM99zs_enterprise_sqr_legal_alt_days",
					"originalName": "zs_enterprise_sqr_legal_alt_days"
				}
			],
			"policyName": "富税贷_贷前模块FSD_DQ_ZS_HC_0001"
		},
		{
			"hit": 0,
			"name": "申请人不是该企业法人或者股东",
			"uuid": "1fd22ba4598a48788db19600b755a1f2",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXZSHC1_005",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_中数申请人为企业股东校验",
					"systemField": "S_F_FM99zs_enterprise_shareholder_is",
					"originalName": "zs_enterprise_shareholder_is"
				},
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_鹏元企业信用报告申请人为股东",
					"systemField": "S_N_FM99py_regi_qy_share_name",
					"originalName": "py_regi_qy_share_name"
				},
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_中数申请人为企业法人校验",
					"systemField": "S_F_FM99zs_enterprise_legalperson_is",
					"originalName": "zs_enterprise_legalperson_is"
				}
			],
			"policyName": "富税贷_贷前模块FSD_DQ_ZS_HC_0001"
		},
		{
			"hit": 0,
			"name": "申请人持股比例不符合要求",
			"uuid": "a954b25b0b9f4d7481d176bcc6ea781e",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXZSHC1_006",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "90.0000",
					"type": "systemField",
					"description": "富民变量_中数申请人持股比例",
					"systemField": "S_F_FM99zs_enterprise_person_funded_ratio",
					"originalName": "zs_enterprise_person_funded_ratio"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中数企业机构持股比例",
					"systemField": "S_F_FM99zs_enterprise_org_funded_ratio",
					"originalName": "zs_enterprise_org_funded_ratio"
				}
			],
			"policyName": "富税贷_贷前模块FSD_DQ_ZS_HC_0001"
		},
		{
			"hit": 0,
			"name": "企业经营非存续",
			"uuid": "b817816970834baeba838c890d037b39",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXZSHC1_007",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_中数企业经营状态校验",
					"systemField": "S_F_FM99zs_enterprise_status_check",
					"originalName": "zs_enterprise_status_check"
				}
			],
			"policyName": "富税贷_贷前模块FSD_DQ_ZS_HC_0001"
		},
		{
			"hit": 0,
			"name": "企业经营期限到期",
			"uuid": "4521c9ea904048269426d210fa5a7141",
			"round": "round_5",
			"testRun": 0,
			"customId": "FSDMUCXZSHC1_008",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_中数企业经营到期校验",
					"systemField": "S_F_FM99zs_enterprise_opto_check",
					"originalName": "zs_enterprise_opto_check"
				}
			],
			"policyName": "富税贷_贷前模块FSD_DQ_ZS_HC_0001"
		},
		{
			"hit": 1,
			"name": "产品种类为B",
			"uuid": "40a8a7515f284a59be7df2e3783d20bf",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXAP0301_1",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "B",
					"type": "systemField",
					"description": "富民变量_信贷产品类型",
					"systemField": "S_S_FM99af_producttype",
					"originalName": "af_producttype"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "身份证命中本地黑名单",
			"uuid": "ef34794a5aa6454bb31eb5272c26696d",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXUI0301_1",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_身份证命中本地黑名单",
					"systemField": "S_S_FM99af_idcard_isblack_all",
					"originalName": "af_idcard_isblack_all"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "手机号命中本地黑名单",
			"uuid": "a5a6ae9c75304a34be7abb4b395ce94a",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXUI0301_2",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_手机号命中本地黑名单",
					"systemField": "S_S_FM99af_apptel_isblack_all",
					"originalName": "af_apptel_isblack_all"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "联系人手机号命中本地黑名单",
			"uuid": "3e41133b3c604c64bedcbc933163ed76",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXUI0301_3",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_联系人手机号命中本地黑名单",
					"systemField": "S_S_FM99af_tel1ortel2_isblack_all",
					"originalName": "af_tel1ortel2_isblack_all"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "IP命中本地黑名单",
			"uuid": "6635d2eec6844374ab2520bad84ac957",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXUI0301_4",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_IP命中本地黑名单",
					"systemField": "S_S_FM99af_ip_isblack_all",
					"originalName": "af_ip_isblack_all"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "设备指纹命中本地黑名单",
			"uuid": "34b13da189094bf0a63dc940491a155c",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXUI0301_5",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_设备指纹命中本地黑名单",
					"systemField": "S_S_FM99af_device_isblack_all",
					"originalName": "af_device_isblack_all"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "企业命中本地黑名单",
			"uuid": "dd551af6640b483ca02218c72f8db8ea",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXUI0301_6",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_企业命中本地黑名单",
					"systemField": "S_S_FM99af_qiye_isblack_all",
					"originalName": "af_qiye_isblack_all"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "申请人命中失信人",
			"uuid": "8fcd0fbb0f4e4de8b3267a489551cf51",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXBR0301_1",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_客户命中法院失信名单",
					"systemField": "S_S_FM99br_self_id_court_bad",
					"originalName": "br_self_id_court_bad"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "身份证号存在银行失联风险",
			"uuid": "caf2d043805649c6906f3e790bb8e55b",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXBR0301_2",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_客户身份证号存在银行失联风险",
					"systemField": "S_S_FM99br_self_id_bank_lost",
					"originalName": "br_self_id_bank_lost"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "身份证号存在非银失联风险",
			"uuid": "cd5be2f81c3f4d55a344322992fe7b2d",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXBR0301_3",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_客户身份证号存在非银失联风险",
					"systemField": "S_S_FM99br_self_id_nbank_lost",
					"originalName": "br_self_id_nbank_lost"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "手机号存在银行失联风险",
			"uuid": "8439c882d7544ff2bb7ff019b6297ca6",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXBR0301_4",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_客户手机号存在银行失联风险",
					"systemField": "S_S_FM99br_self_cell_bank_lost",
					"originalName": "br_self_cell_bank_lost"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "手机号存在非银失联风险",
			"uuid": "7e0bec3105f14fd78703368c083b9aaa",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXBR0301_5",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_客户手机号存在非银失联风险",
					"systemField": "S_S_FM99br_self_cell_nbank_lost",
					"originalName": "br_self_cell_nbank_lost"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "身份证号命中高危行为名单",
			"uuid": "3d459c7e1c804edeb389b1558feec585",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXBR0301_6",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_客户存在高危行为（身份证）",
					"systemField": "S_S_FM99br_self_id_abnormal",
					"originalName": "br_self_id_abnormal"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "手机号命中高危行为名单",
			"uuid": "7a1d95cbac6f4eb386e18a7b4ba39014",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXBR0301_7",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_客户存在高危行为（手机号）",
					"systemField": "S_S_FM99br_self_cell_abnormal",
					"originalName": "br_self_cell_abnormal"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "通过身份证号查询非银-P2P高风险",
			"uuid": "b89ddba896184ed5ab8f2f720b23674b",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXBR0301_8",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_客户存在非银-P2P失联风险（身份证）",
					"systemField": "S_S_FM99br_self_id_nbank_p2p_lost",
					"originalName": "br_self_id_nbank_p2p_lost"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "通过身份证号查询非银-小贷高风险",
			"uuid": "5008245a6db64eb8b8dd8de97fcc896d",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXBR0301_9",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_通过身份证号查询非银-小贷高风险",
					"systemField": "S_S_FM99br_id_nbank_mc_lost",
					"originalName": "br_id_nbank_mc_lost"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "通过身份证号查询非银-现金类分期高风险",
			"uuid": "b2b8eee5b6124ba1a230471d0d86de79",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXBR0301_10",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_通过身份证号查询非银-现金类分期高风险",
					"systemField": "S_S_FM99br_id_nbank_ca_lost",
					"originalName": "br_id_nbank_ca_lost"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "通过身份证号查询非银-代偿类分期高风险",
			"uuid": "0df2775ba70e4cc4bfc6e07f27f5647a",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXBR0301_11",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_通过身份证号查询非银-代偿类分期高风险",
					"systemField": "S_S_FM99br_id_nbank_com_lost",
					"originalName": "br_id_nbank_com_lost"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "通过手机号查询非银-P2P高风险",
			"uuid": "e45d9643672f4a4895c92151e9896ac8",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXBR0301_12",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_客户存在非银-P2P失联风险（手机号）",
					"systemField": "S_S_FM99br_self_cell_nbank_p2p_lost",
					"originalName": "br_self_cell_nbank_p2p_lost"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "通过手机号查询非银-小贷高风险",
			"uuid": "0e63f446abd84ecfb1d78b9e2e16a616",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXBR0301_13",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_通过手机号查询非银-小贷高风险",
					"systemField": "S_S_FM99br_cell_nbank_mc_lost",
					"originalName": "br_cell_nbank_mc_lost"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "通过手机号查询非银-现金类分期高风险",
			"uuid": "c7138ca221304870aa58f7e13494922d",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXBR0301_14",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_通过手机号查询非银-现金类分期高风险",
					"systemField": "S_S_FM99br_cell_nbank_ca_lost",
					"originalName": "br_cell_nbank_ca_lost"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "通过手机号查询非银-代偿类分期高风险",
			"uuid": "53dbcd0a443f46d2adaba3ae71c8d6f2",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXBR0301_15",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_通过手机号查询非银-代偿类分期高风险",
					"systemField": "S_S_FM99br_cell_nbank_com_lost",
					"originalName": "br_cell_nbank_com_lost"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "是否命中虚假申请手机号",
			"uuid": "20791c2388804710914cc1fa59951265",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXUC0301_8",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_是否命中虚假申请手机号",
					"systemField": "S_S_FM99yl_phone_hit_fraud_apply",
					"originalName": "yl_phone_hit_fraud_apply"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "是否命中银联黑名单手机号",
			"uuid": "b2d37c3c5f7e46d29c4e829fddd75531",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXUC0301_9",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_是否命中银联黑名单手机号",
					"systemField": "S_S_FM99yl_phone_hit_online_black",
					"originalName": "yl_phone_hit_online_black"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "是否命中疑似黑灰产手机号",
			"uuid": "b8e6102d79e74c69b4592d8c7dedbf7e",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXUC0301_10",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_是否命中疑似黑灰产手机号",
					"systemField": "S_S_FM99yl_phone_hit_dark_spot",
					"originalName": "yl_phone_hit_dark_spot"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "银联是否命中疑似赌客标签（手机号）",
			"uuid": "068d5c0025464c8abaa191bf976d2fdc",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXUC0301_13",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_银联是否命中疑似赌客标签（手机号）",
					"systemField": "S_S_FM99yl_phone_hit_sus_bet_user",
					"originalName": "yl_phone_hit_sus_bet_user"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "银联营销套利等级（手机号）",
			"uuid": "a63ebaafbb364a99864c976f81b15c95",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXUC0301_14",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_银联营销套利等级（手机号）",
					"systemField": "S_S_FM99yl_phone_scalper_level",
					"originalName": "yl_phone_scalper_level"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "客户命中失信老赖名单",
			"uuid": "b29f187bbbc7429a930aebb00abb6ab9",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXFH0301_1",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_客户命中失信老赖名单",
					"systemField": "S_S_FM99hfshixin",
					"originalName": "hfshixin"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "客户命中限制高消费名单",
			"uuid": "f247bdaf797042f7bad539f5a0e8715d",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXFH0301_2",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_客户命中限制高消费名单",
					"systemField": "S_S_FM99hfxiangao",
					"originalName": "hfxiangao"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "客户命中限制出入境名单",
			"uuid": "ac26a371dbe84112827a340707d00145",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXFH0301_3",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_客户命中限制出入境名单",
					"systemField": "S_S_FM99hfxianchu",
					"originalName": "hfxianchu"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "客户命中双重犯罪通缉名单",
			"uuid": "fca47f538b3b4936aabcc14bbee337db",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXFH0301_24",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "8010110066",
					"type": "systemField",
					"description": "富民变量_进件产品编号",
					"systemField": "S_S_FM99product_no",
					"originalName": "product_no"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_法海个人涉诉匹配值超过0.8的客户命中罪犯及嫌疑人名单条数",
					"systemField": "S_F_FM99af_fh_pjpd_zuifannum",
					"originalName": "af_fh_pjpd_zuifannum"
				},
				{
					"src": "VAR",
					"data": "-9998",
					"type": "systemField",
					"description": "富民变量_中国法研个人存在重大刑事案件被告历史",
					"systemField": "S_F_FM99zgfy_gr_is_zd_criminal_beigao",
					"originalName": "zgfy_gr_is_zd_criminal_beigao"
				},
				{
					"data": "060401",
					"type": "systemField",
					"description": "场景编号",
					"systemField": "S_S_SCENENO"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "客户单一命中犯罪通缉名单",
			"uuid": "a996f76cc23c480c86fa868f1dcf3d62",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXFH0301_25",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "8010110066",
					"type": "systemField",
					"description": "富民变量_进件产品编号",
					"systemField": "S_S_FM99product_no",
					"originalName": "product_no"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_法海个人涉诉匹配值超过0.8的客户命中罪犯及嫌疑人名单条数",
					"systemField": "S_F_FM99af_fh_pjpd_zuifannum",
					"originalName": "af_fh_pjpd_zuifannum"
				},
				{
					"src": "VAR",
					"data": "-9998",
					"type": "systemField",
					"description": "富民变量_中国法研个人存在重大刑事案件被告历史",
					"systemField": "S_F_FM99zgfy_gr_is_zd_criminal_beigao",
					"originalName": "zgfy_gr_is_zd_criminal_beigao"
				},
				{
					"data": "060401",
					"type": "systemField",
					"description": "场景编号",
					"systemField": "S_S_SCENENO"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "企业命中双重犯罪通缉名单",
			"uuid": "5eb706955f524011877b807862970098",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXFH0301_26",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "8010110066",
					"type": "systemField",
					"description": "富民变量_进件产品编号",
					"systemField": "S_S_FM99product_no",
					"originalName": "product_no"
				},
				{
					"data": "060401",
					"type": "systemField",
					"description": "场景编号",
					"systemField": "S_S_SCENENO"
				},
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_企业命中犯罪嫌疑名单",
					"systemField": "S_S_FM99hfzuifanc",
					"originalName": "hfzuifanc"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研企业存在刑事案件被告历史",
					"systemField": "S_N_FM99zgfy_qy_is_criminal_beigao",
					"originalName": "zgfy_qy_is_criminal_beigao"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "企业单一命中犯罪通缉名单",
			"uuid": "de47cc46dd654e71b9b21658acbc92b2",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXFH0301_27",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "8010110066",
					"type": "systemField",
					"description": "富民变量_进件产品编号",
					"systemField": "S_S_FM99product_no",
					"originalName": "product_no"
				},
				{
					"data": "060401",
					"type": "systemField",
					"description": "场景编号",
					"systemField": "S_S_SCENENO"
				},
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_企业命中犯罪嫌疑名单",
					"systemField": "S_S_FM99hfzuifanc",
					"originalName": "hfzuifanc"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研企业存在刑事案件被告历史",
					"systemField": "S_N_FM99zgfy_qy_is_criminal_beigao",
					"originalName": "zgfy_qy_is_criminal_beigao"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "特定企业命中失信老赖名单",
			"uuid": "fa1f05bfba0646ff9b9af2d8ee47e2d1",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXFH0301_28",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "8010110066",
					"type": "systemField",
					"description": "富民变量_进件产品编号",
					"systemField": "S_S_FM99product_no",
					"originalName": "product_no"
				},
				{
					"data": "060401",
					"type": "systemField",
					"description": "场景编号",
					"systemField": "S_S_SCENENO"
				},
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_企业命中失信老赖名单",
					"systemField": "S_S_FM99hfshixinc",
					"originalName": "hfshixinc"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "特定企业命中限制高消费名单",
			"uuid": "f3b4868f407e4f4ba79df22a5e2cb34a",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXFH0301_29",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "8010110066",
					"type": "systemField",
					"description": "富民变量_进件产品编号",
					"systemField": "S_S_FM99product_no",
					"originalName": "product_no"
				},
				{
					"data": "060401",
					"type": "systemField",
					"description": "场景编号",
					"systemField": "S_S_SCENENO"
				},
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_企业命中限制高消费名单",
					"systemField": "S_S_FM99hfxiangaoc",
					"originalName": "hfxiangaoc"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "特定企业中国法研个人失信被执行案件总条数",
			"uuid": "c365f4032c8c4491b9b8d0b55e021084",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXCJ0301_19",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "8010110066",
					"type": "systemField",
					"description": "富民变量_进件产品编号",
					"systemField": "S_S_FM99product_no",
					"originalName": "product_no"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研个人失信被执行案件总条数",
					"systemField": "S_N_FM99zgfy_gr_sxbzx_cnt_tot",
					"originalName": "zgfy_gr_sxbzx_cnt_tot"
				},
				{
					"data": "060401",
					"type": "systemField",
					"description": "场景编号",
					"systemField": "S_S_SCENENO"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "特定企业中国法研个人限高案件总条数",
			"uuid": "b7de245368a34cd3a2b6894987eed7bc",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXCJ0301_20",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "8010110066",
					"type": "systemField",
					"description": "富民变量_进件产品编号",
					"systemField": "S_S_FM99product_no",
					"originalName": "product_no"
				},
				{
					"data": "060401",
					"type": "systemField",
					"description": "场景编号",
					"systemField": "S_S_SCENENO"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研个人限高案件总条数",
					"systemField": "S_N_FM99zgfy_gr_xg_cnt_tot",
					"originalName": "zgfy_gr_xg_cnt_tot"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "客户命中0.8阈值犯罪通缉名单",
			"uuid": "4f29ea3bb00e4c5b99d7e3b6811ad7d8",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXFH0301_23",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "8010110066",
					"type": "systemField",
					"description": "富民变量_进件产品编号",
					"systemField": "S_S_FM99product_no",
					"originalName": "product_no"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_法海个人涉诉匹配值超过0.8的客户命中罪犯及嫌疑人名单条数",
					"systemField": "S_F_FM99af_fh_pjpd_zuifannum",
					"originalName": "af_fh_pjpd_zuifannum"
				},
				{
					"data": "060401",
					"type": "systemField",
					"description": "场景编号",
					"systemField": "S_S_SCENENO"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "企业命中犯罪通缉名单",
			"uuid": "3e00d293bd8f493bbaf1d3f30a011f65",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXFH0301_8",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "8010110066",
					"type": "systemField",
					"description": "富民变量_进件产品编号",
					"systemField": "S_S_FM99product_no",
					"originalName": "product_no"
				},
				{
					"data": "060401",
					"type": "systemField",
					"description": "场景编号",
					"systemField": "S_S_SCENENO"
				},
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_企业命中犯罪嫌疑名单",
					"systemField": "S_S_FM99hfzuifanc",
					"originalName": "hfzuifanc"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "企业命中失信老赖名单",
			"uuid": "0b41d16689d7431ca48d741ac120d1ab",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXFH0301_5",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "8010110066",
					"type": "systemField",
					"description": "富民变量_进件产品编号",
					"systemField": "S_S_FM99product_no",
					"originalName": "product_no"
				},
				{
					"data": "060401",
					"type": "systemField",
					"description": "场景编号",
					"systemField": "S_S_SCENENO"
				},
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_企业命中失信老赖名单",
					"systemField": "S_S_FM99hfshixinc",
					"originalName": "hfshixinc"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "企业命中限制高消费名单",
			"uuid": "a0a5059137e74bd9b7961fb10b8d3e4f",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXFH0301_6",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "8010110066",
					"type": "systemField",
					"description": "富民变量_进件产品编号",
					"systemField": "S_S_FM99product_no",
					"originalName": "product_no"
				},
				{
					"data": "060401",
					"type": "systemField",
					"description": "场景编号",
					"systemField": "S_S_SCENENO"
				},
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_企业命中限制高消费名单",
					"systemField": "S_S_FM99hfxiangaoc",
					"originalName": "hfxiangaoc"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "中国法研个人失信被执行案件总条数",
			"uuid": "6392768ff8794a5caf552ac2b755697d",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXCJ0301_9",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "8010110066",
					"type": "systemField",
					"description": "富民变量_进件产品编号",
					"systemField": "S_S_FM99product_no",
					"originalName": "product_no"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研个人失信被执行案件总条数",
					"systemField": "S_N_FM99zgfy_gr_sxbzx_cnt_tot",
					"originalName": "zgfy_gr_sxbzx_cnt_tot"
				},
				{
					"data": "060401",
					"type": "systemField",
					"description": "场景编号",
					"systemField": "S_S_SCENENO"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "中国法研个人限高案件总条数",
			"uuid": "d516bfa9df6b4a70945acfee81ed711c",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXCJ0301_13",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "8010110066",
					"type": "systemField",
					"description": "富民变量_进件产品编号",
					"systemField": "S_S_FM99product_no",
					"originalName": "product_no"
				},
				{
					"data": "060401",
					"type": "systemField",
					"description": "场景编号",
					"systemField": "S_S_SCENENO"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研个人限高案件总条数",
					"systemField": "S_N_FM99zgfy_gr_xg_cnt_tot",
					"originalName": "zgfy_gr_xg_cnt_tot"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "客户命中犯罪通缉名单",
			"uuid": "3143a3bc62e948b59bad40f3f261a579",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXFH0301_4",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_客户命中犯罪通缉名单",
					"systemField": "S_S_FM99hfzuifan",
					"originalName": "hfzuifan"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "企业命中限制出入境名单",
			"uuid": "4fdec0f162474f338c95fcb73be29017",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXFH0301_7",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_企业命中限制出入境名单条数",
					"systemField": "S_N_FM99hfxianchunumc",
					"originalName": "hfxianchunumc"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "个人执行公告近5年执行金额数",
			"uuid": "78f1929578af4c17bb5969531da652f2",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXFH0301_9",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_法海个人执行公告近5年执行金额数",
					"systemField": "S_F_FM99fh_pezxgg_amt_5y",
					"originalName": "fh_pezxgg_amt_5y"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "个人执行公告近3年执行金额数",
			"uuid": "d7373a8e4a7841d593e46a59314cefd3",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXFH0301_10",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_法海个人执行公告近3年执行金额数",
					"systemField": "S_F_FM99fh_pezxgg_amt_3y",
					"originalName": "fh_pezxgg_amt_3y"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "个人执行公告近2年执行金额数",
			"uuid": "4b70f3d29e5a4fd18b57f1600743893b",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXFH0301_11",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_法海个人执行公告近2年执行金额数",
					"systemField": "S_F_FM99fh_pezxgg_amt_2y",
					"originalName": "fh_pezxgg_amt_2y"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "个人执行公告近1年执行金额数",
			"uuid": "31c96560e21a416d915984704e6f9338",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXFH0301_12",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_法海个人执行公告近1年执行金额数",
					"systemField": "S_F_FM99fh_pezxgg_amt_1y",
					"originalName": "fh_pezxgg_amt_1y"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "个人执行公告近6个月执行金额数",
			"uuid": "5a01cf293cb6460eb633b7e75e973d6d",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXFH0301_13",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_法海个人执行公告近6个月执行金额数",
					"systemField": "S_F_FM99fh_pezxgg_amt_6m",
					"originalName": "fh_pezxgg_amt_6m"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "个人执行公告近3个月执行金额数",
			"uuid": "1f84c8ae24454076ae7eb8acd8eed4d2",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXFH0301_14",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_法海个人执行公告近3个月执行金额数",
					"systemField": "S_F_FM99fh_pezxgg_amt_3m",
					"originalName": "fh_pezxgg_amt_3m"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "企业执行公告近5年执行金额数",
			"uuid": "ff0b13515a0846868f4c86065c34c620",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXFH0301_15",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_法海企业执行公告近5年执行金额数",
					"systemField": "S_F_FM99fh_entzxgg_amt_5y",
					"originalName": "fh_entzxgg_amt_5y"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "企业执行公告近3年执行金额数",
			"uuid": "3754d545a43b483184a3d3f3a2a451c2",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXFH0301_16",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_法海企业执行公告近3年执行金额数",
					"systemField": "S_F_FM99fh_entzxgg_amt_3y",
					"originalName": "fh_entzxgg_amt_3y"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "企业执行公告近2年执行金额数",
			"uuid": "c57ffd34ec9f43f491923219d8e3c157",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXFH0301_17",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_法海企业执行公告近2年执行金额数",
					"systemField": "S_F_FM99fh_entzxgg_amt_2y",
					"originalName": "fh_entzxgg_amt_2y"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "企业执行公告近1年执行金额数",
			"uuid": "03fbe64859c443faaa0c1f0d1b993693",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXFH0301_18",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_法海企业执行公告近1年执行金额数",
					"systemField": "S_F_FM99fh_entzxgg_amt_1y",
					"originalName": "fh_entzxgg_amt_1y"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "企业执行公告近6个月执行金额数",
			"uuid": "75e92fe3b3034ac6b5d5e4ccf8f01dbc",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXFH0301_19",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_法海企业执行公告近6个月执行金额数",
					"systemField": "S_F_FM99fh_entzxgg_amt_6m",
					"originalName": "fh_entzxgg_amt_6m"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "企业执行公告近3个月执行金额数",
			"uuid": "2ace1f78884546658781e8e334970ce9",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXFH0301_20",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_法海企业执行公告近3个月执行金额数",
					"systemField": "S_F_FM99fh_entzxgg_amt_3m",
					"originalName": "fh_entzxgg_amt_3m"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "中国法研企业失信被执行案件总条数",
			"uuid": "376d5fb8185a42a5bcac053de46b6bd1",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXCJ0301_1",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研企业失信被执行案件总条数",
					"systemField": "S_N_FM99zgfy_qy_sxbzx_cnt_tot",
					"originalName": "zgfy_qy_sxbzx_cnt_tot"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "中国法研企业近1年失信被执行案件条数",
			"uuid": "c4d4269753a1477b81e3ad4560803c4d",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXCJ0301_2",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研企业近1年失信被执行案件条数",
					"systemField": "S_N_FM99zgfy_qy_sxbzx_cnt_1y",
					"originalName": "zgfy_qy_sxbzx_cnt_1y"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "中国法研企业近5年失信被执行案件条数",
			"uuid": "f7675afc0742433faa16145d548981b4",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXCJ0301_3",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研企业近5年失信被执行案件条数",
					"systemField": "S_N_FM99zgfy_qy_sxbzx_cnt_5y",
					"originalName": "zgfy_qy_sxbzx_cnt_5y"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "中国法研企业失信被执行是否被高级法院判决",
			"uuid": "d40c9ba98d344adbb747fc6c27ef16c7",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXCJ0301_4",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_中国法研企业失信被执行是否被高级法院判决",
					"systemField": "S_N_FM99zgfy_qy_sxbzx_sfgjfy",
					"originalName": "zgfy_qy_sxbzx_sfgjfy"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "中国法研企业限高案件总条数",
			"uuid": "28daf35cbaf147f9a8a624ad6b83ec8f",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXCJ0301_5",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研企业限高案件总条数",
					"systemField": "S_N_FM99zgfy_qy_xg_cnt_tot",
					"originalName": "zgfy_qy_xg_cnt_tot"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "中国法研企业近1年限高案件条数",
			"uuid": "e544e7e14fa5434ea449013064967476",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXCJ0301_6",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研企业近1年限高案件条数",
					"systemField": "S_N_FM99zgfy_qy_xg_cnt_1y",
					"originalName": "zgfy_qy_xg_cnt_1y"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "中国法研企业近5年限高案件条数",
			"uuid": "73c6319ce24f4133ad09efcdde65e52a",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXCJ0301_7",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研企业近5年限高案件条数",
					"systemField": "S_N_FM99zgfy_qy_xg_cnt_5y",
					"originalName": "zgfy_qy_xg_cnt_5y"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "中国法研企业限高是否被高级法院判决",
			"uuid": "e95ccba2e2a54e338f56f730a827d381",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXCJ0301_8",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_中国法研企业限高是否被高级法院判决",
					"systemField": "S_N_FM99zgfy_qy_xg_sfgjfy",
					"originalName": "zgfy_qy_xg_sfgjfy"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "客户命中行政违法名单",
			"uuid": "2987ca5513074125b6aa397c56be9c75",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXFH0301_21",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_客户存在行政违法记录",
					"systemField": "S_S_FM99hfweifa",
					"originalName": "hfweifa"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "企业命中行政违法名单数",
			"uuid": "a2153634ffdb41729c9c569563600317",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXFH0301_22",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_企业命中行政违法名单条数",
					"systemField": "S_N_FM99hfweifanumc",
					"originalName": "hfweifanumc"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "中国法研个人近1年失信被执行案件条数",
			"uuid": "0d1ecc19ef5c4ff8897962cdc62ab7a4",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXCJ0301_10",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研个人近1年失信被执行案件条数",
					"systemField": "S_N_FM99zgfy_gr_sxbzx_cnt_1y",
					"originalName": "zgfy_gr_sxbzx_cnt_1y"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "中国法研个人近5年失信被执行案件条数",
			"uuid": "16eef356ef744e5cb20f14a6673814ec",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXCJ0301_11",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研个人近5年失信被执行案件条数",
					"systemField": "S_N_FM99zgfy_gr_sxbzx_cnt_5y",
					"originalName": "zgfy_gr_sxbzx_cnt_5y"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "中国法研个人失信被执行是否被高级法院判决",
			"uuid": "174afdb93d4241639227f569d76411ea",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXCJ0301_12",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研个人失信被执行是否被高级法院判决",
					"systemField": "S_N_FM99zgfy_gr_sxbzx_sfgjfy",
					"originalName": "zgfy_gr_sxbzx_sfgjfy"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "中国法研个人近1年限高案件条数",
			"uuid": "ac669f8a1319473ba50a4939c515c202",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXCJ0301_14",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研个人近1年限高案件条数",
					"systemField": "S_N_FM99zgfy_gr_xg_cnt_1y",
					"originalName": "zgfy_gr_xg_cnt_1y"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "中国法研个人近5年限高案件条数",
			"uuid": "f73b6484e6a346fd9323705e9dd55f2e",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXCJ0301_15",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研个人近5年限高案件条数",
					"systemField": "S_N_FM99zgfy_gr_xg_cnt_5y",
					"originalName": "zgfy_gr_xg_cnt_5y"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "中国法研个人限高是否被高级法院判决",
			"uuid": "ff79cfed913d494ea82244bc1b8d1ae7",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXCJ0301_16",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研个人限高是否被高级法院判决",
					"systemField": "S_N_FM99zgfy_gr_xg_sfgjfy",
					"originalName": "zgfy_gr_xg_sfgjfy"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "中国法研个人命中重大刑事案件被告名单",
			"uuid": "49b32549c9a644c195ccbf7216ac53de",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXCJ0301_17",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-9998",
					"type": "systemField",
					"description": "富民变量_中国法研个人存在重大刑事案件被告历史",
					"systemField": "S_F_FM99zgfy_gr_is_zd_criminal_beigao",
					"originalName": "zgfy_gr_is_zd_criminal_beigao"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "中国法研企业命中重大刑事案件被告名单",
			"uuid": "5eea30d9e26a4d369aa866ef988294a2",
			"round": "round_6",
			"testRun": 0,
			"customId": "MUFXCJ0301_18",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_中国法研企业存在刑事案件被告历史",
					"systemField": "S_N_FM99zgfy_qy_is_criminal_beigao",
					"originalName": "zgfy_qy_is_criminal_beigao"
				}
			],
			"policyName": "安全网公共模块_本地_外部免费名单_AF100003_B类产品_特定"
		},
		{
			"hit": 0,
			"name": "人行接口调用失败",
			"uuid": "afc8017e729146ef81bd354f49f4c386",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPB1",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VARSRV",
					"data": "1",
					"type": "systemField",
					"description": "接口状态_人行二代征信报告",
					"systemField": "S_N_FM99SRVrh_flag",
					"originalName": "rh_flag"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_人行二要素核验",
					"systemField": "S_N_FM99rh_check",
					"originalName": "rh_check"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2_HC_0001"
		},
		{
			"hit": 0,
			"name": "人行_征信白户",
			"uuid": "ed90b9ef752344b991a7dc404a40b94a",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPB1_001",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_是否人行白户",
					"systemField": "S_S_FM99rh_blank_check",
					"originalName": "rh_blank_check"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2_HC_0001"
		},
		{
			"hit": 0,
			"name": "人行接口调用失败",
			"uuid": "f020899da7134905b17a73072814a2b2",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPB2",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VARSRV",
					"data": "1",
					"type": "systemField",
					"description": "接口状态_人行二代征信报告",
					"systemField": "S_N_FM99SRVrh_flag",
					"originalName": "rh_flag"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_人行二要素核验",
					"systemField": "S_N_FM99rh_check",
					"originalName": "rh_check"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2_HC_0002"
		},
		{
			"hit": 0,
			"name": "人行_存在被追偿记录_RJ_S_KXD",
			"uuid": "aefaf39151ef42548aa2316c9a47b758",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPB2_001",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_被追偿的账户数",
					"systemField": "S_N_FM99rh_recovered_acc_tot",
					"originalName": "rh_recovered_acc_tot"
				},
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_被追偿的余额",
					"systemField": "S_F_FM99rh_recovered_bal_tot",
					"originalName": "rh_recovered_bal_tot"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2_HC_0002"
		},
		{
			"hit": 0,
			"name": "保证人代偿笔数",
			"uuid": "d205376d8719447299e618a15fb7f7be",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPB2_002",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_保证人代偿信息汇总笔数",
					"systemField": "S_N_FM99rh_comp_acc",
					"originalName": "rh_comp_acc"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2_HC_0002"
		},
		{
			"hit": 0,
			"name": "人行接口调用失败",
			"uuid": "aca0f6aa1eb94c77bef29ac5a6699609",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPB3",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VARSRV",
					"data": "1",
					"type": "systemField",
					"description": "接口状态_人行二代征信报告",
					"systemField": "S_N_FM99SRVrh_flag",
					"originalName": "rh_flag"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_人行二要素核验",
					"systemField": "S_N_FM99rh_check",
					"originalName": "rh_check"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2_HC_0003"
		},
		{
			"hit": 0,
			"name": "人行_存在催收状态账户_RJ_H",
			"uuid": "f6436a407abc461197663fa129fd63cf",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPB3_001",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_是否存在催收状态账户",
					"systemField": "S_S_FM99rh_collection_check",
					"originalName": "rh_collection_check"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2_HC_0003"
		},
		{
			"hit": 0,
			"name": "人行接口调用失败",
			"uuid": "003aa7b255884881984b0a5cb0705454",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPB4",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VARSRV",
					"data": "1",
					"type": "systemField",
					"description": "接口状态_人行二代征信报告",
					"systemField": "S_N_FM99SRVrh_flag",
					"originalName": "rh_flag"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_人行二要素核验",
					"systemField": "S_N_FM99rh_check",
					"originalName": "rh_check"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2_HC_0004"
		},
		{
			"hit": 0,
			"name": "人行_存在呆账记录_RJ_H",
			"uuid": "0cddb40db7884a3aa45b298995944615",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPB4_001",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_呆帐信息汇总笔数",
					"systemField": "S_N_FM99rh_baddebt_acc",
					"originalName": "rh_baddebt_acc"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2_HC_0004"
		},
		{
			"hit": 0,
			"name": "人行_贷款_特殊交易类型异常 _富税贷",
			"uuid": "cca9c8ae54dc405f81e21f39cbb77d1c",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPB4_002",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_贷款_特殊交易类型是否异常_富税贷",
					"systemField": "S_S_FM99rh_loan_special_hit_fsd",
					"originalName": "rh_loan_special_hit_fsd"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2_HC_0004"
		},
		{
			"hit": 0,
			"name": "人行_贷记卡_特殊交易类型异常 ",
			"uuid": "ab955661464746aaa911762edc322e22",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPB4_003",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_贷记卡_特殊交易类型是否异常",
					"systemField": "S_S_FM99rh_card_special_hit",
					"originalName": "rh_card_special_hit"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2_HC_0004"
		},
		{
			"hit": 0,
			"name": "人行_准贷记卡_特殊交易类型异常",
			"uuid": "0c704987c102496da113db35853b35d3",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPB4_004",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_准贷记卡_特殊交易类型是否异常",
					"systemField": "S_S_FM99rh_qcard_special_hit",
					"originalName": "rh_qcard_special_hit"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2_HC_0004"
		},
		{
			"hit": 0,
			"name": "人行_贷记卡 & 准贷记卡_账户状态异常",
			"uuid": "fee34dcf9a214a60ad60e257515d34b9",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPB4_005",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_贷记卡和准贷记卡账户状态异常的数量",
					"systemField": "S_N_FM99rh_cargo_acct_quota_abnormal",
					"originalName": "rh_cargo_acct_quota_abnormal"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2_HC_0004"
		},
		{
			"hit": 0,
			"name": "贷款账户状态是否异常",
			"uuid": "a944b81cf8df4a34987d977e87d745ac",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPB4_006",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_贷款账户状态是否异常",
					"systemField": "S_S_FM99rh_loan_acc_status_hit",
					"originalName": "rh_loan_acc_status_hit"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2_HC_0004"
		},
		{
			"hit": 0,
			"name": "贷记卡账户状态是否异常",
			"uuid": "74abc7b837d54618b2d2d121cedc377d",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPB4_007",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_信用卡账户状态是否异常",
					"systemField": "S_S_FM99rh_card_acc_status_hit",
					"originalName": "rh_card_acc_status_hit"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2_HC_0004"
		},
		{
			"hit": 0,
			"name": "人行接口调用失败",
			"uuid": "a2aa3873fb7f4f34b3aa21d4d801470a",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPB5",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VARSRV",
					"data": "1",
					"type": "systemField",
					"description": "接口状态_人行二代征信报告",
					"systemField": "S_N_FM99SRVrh_flag",
					"originalName": "rh_flag"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_人行二要素核验",
					"systemField": "S_N_FM99rh_check",
					"originalName": "rh_check"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2_HC_0005"
		},
		{
			"hit": 0,
			"name": "强制执行记录",
			"uuid": "f0a8fe4d5ab64078b615dbad717dfd0f",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPB5_001",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_强制执行记录",
					"systemField": "S_N_FM99rh_enforce_execution_sum",
					"originalName": "rh_enforce_execution_sum"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2_HC_0005"
		},
		{
			"hit": 0,
			"name": "人行接口调用失败",
			"uuid": "78cc1a7cc9fa46ff811f3ef53bf17de3",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPB6",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VARSRV",
					"data": "1",
					"type": "systemField",
					"description": "接口状态_人行二代征信报告",
					"systemField": "S_N_FM99SRVrh_flag",
					"originalName": "rh_flag"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_人行二要素核验",
					"systemField": "S_N_FM99rh_check",
					"originalName": "rh_check"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2_HC_0006"
		},
		{
			"hit": 0,
			"name": "人行_贷款_五级分类异常_RJ_H",
			"uuid": "5d140ac754714eda903a15865b5e39b7",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPB6_001",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_五级分类是否异常",
					"systemField": "S_S_FM99rh_five_level_hit",
					"originalName": "rh_five_level_hit"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2_HC_0006"
		},
		{
			"hit": 0,
			"name": "人行_对外担保五级分类为关注、次级、可疑、损失 _RJ_S_KXD",
			"uuid": "1d8a87d77d5c4caf9116a98cfa166687",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPB6_002",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_对外贷款担保五级分类验证",
					"systemField": "S_N_FM99rh_rel_lia_ass2to5_money_count",
					"originalName": "rh_rel_lia_ass2to5_money_count"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2_HC_0006"
		},
		{
			"hit": 0,
			"name": "人行接口调用失败",
			"uuid": "f48cf583a81749a9a24eec163b8b640b",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPB7",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VARSRV",
					"data": "1",
					"type": "systemField",
					"description": "接口状态_人行二代征信报告",
					"systemField": "S_N_FM99SRVrh_flag",
					"originalName": "rh_flag"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_人行二要素核验",
					"systemField": "S_N_FM99rh_check",
					"originalName": "rh_check"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2_HC_0007"
		},
		{
			"hit": 0,
			"name": "贷记卡+准贷记卡当前逾期",
			"uuid": "0a9c0dd218d0477e9616439cccfcc96e",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPB7_001",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_（贷记卡+准贷记卡）当前逾期金额",
					"systemField": "S_F_FM99rh_r2r3_overdue_amount_tot",
					"originalName": "rh_r2r3_overdue_amount_tot"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2_HC_0007"
		},
		{
			"hit": 0,
			"name": "贷款当前逾期",
			"uuid": "e8f529fb3e7a4f4aae6902ac25e544d6",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPB7_002",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_贷款当前逾期金额",
					"systemField": "S_F_FM99rh_od_loan_amt_curr",
					"originalName": "rh_od_loan_amt_curr"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2_HC_0007"
		},
		{
			"hit": 0,
			"name": "贷款24个月出现的最严重逾期",
			"uuid": "8f732675f05e443588d90b1c5676f15f",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPB7_003",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_贷款24个月出现的最严重逾期期数",
					"systemField": "S_N_FM99rh_loan_odmax_24m",
					"originalName": "rh_loan_odmax_24m"
				},
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_贷记卡24个月出现的最严重逾期期数",
					"systemField": "S_N_FM99rh_card_odmax_24m",
					"originalName": "rh_card_odmax_24m"
				},
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_贷记卡24个月出现1及以上逾期次数总计",
					"systemField": "S_N_FM99rh_card_od_1more_24m_tot",
					"originalName": "rh_card_od_1more_24m_tot"
				},
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_准贷记卡24个月出现的最严重逾期期数",
					"systemField": "S_F_FM99rh_semicard_odmax_24m",
					"originalName": "rh_semicard_odmax_24m"
				},
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_贷款24个月出现1及以上逾期次数总计",
					"systemField": "S_N_FM99rh_loan_od_1more_24m_tot",
					"originalName": "rh_loan_od_1more_24m_tot"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2_HC_0007"
		},
		{
			"hit": 0,
			"name": "贷款12个月出现的最严重逾期",
			"uuid": "deed8e8d9bf94175a160e743abc8f4ef",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPB7_004",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_准贷记卡12个月出现的最严重逾期期数",
					"systemField": "S_F_FM99rh_semicard_odmax_12m",
					"originalName": "rh_semicard_odmax_12m"
				},
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_贷款12个月出现的最严重逾期期数",
					"systemField": "S_N_FM99rh_loan_odmax_12m",
					"originalName": "rh_loan_odmax_12m"
				},
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_贷记卡12个月出现的最严重逾期期数",
					"systemField": "S_N_FM99rh_card_odmax_12m",
					"originalName": "rh_card_odmax_12m"
				},
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_贷记卡12个月出现1及以上贷款逾期次数总计",
					"systemField": "S_N_FM99rh_card_od_1more_12m_tot",
					"originalName": "rh_card_od_1more_12m_tot"
				},
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_贷款12个月出现1及以上贷款逾期次数总计",
					"systemField": "S_N_FM99rh_loan_od_1more_12m_tot",
					"originalName": "rh_loan_od_1more_12m_tot"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2_HC_0007"
		},
		{
			"hit": 0,
			"name": "贷款6个月出现的最严重逾期",
			"uuid": "1ab5576cb04b4ca08fd6255f83a55ba0",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPB7_005",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_贷记卡6个月出现1及以上贷款逾期次数总计",
					"systemField": "S_N_FM99rh_card_od_1more_6m_tot",
					"originalName": "rh_card_od_1more_6m_tot"
				},
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_贷记卡6个月出现的最严重逾期期数",
					"systemField": "S_N_FM99rh_card_odmax_6m",
					"originalName": "rh_card_odmax_6m"
				},
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_贷款6个月出现1及以上贷款逾期次数总计",
					"systemField": "S_N_FM99rh_loan_od_1more_6m_tot",
					"originalName": "rh_loan_od_1more_6m_tot"
				},
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_贷款6个月出现的最严重逾期期数",
					"systemField": "S_N_FM99rh_loan_odmax_6m",
					"originalName": "rh_loan_odmax_6m"
				},
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_准贷记卡6个月出现的最严重逾期期数",
					"systemField": "S_F_FM99rh_semicard_odmax_6m",
					"originalName": "rh_semicard_odmax_6m"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2_HC_0007"
		},
		{
			"hit": 0,
			"name": "人行接口调用失败",
			"uuid": "4b552980360b478f8bfb97eaf91d7cb3",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPBNHC1",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VARSRV",
					"data": "1",
					"type": "systemField",
					"description": "接口状态_人行二代征信报告",
					"systemField": "S_N_FM99SRVrh_flag",
					"originalName": "rh_flag"
				},
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_人行二要素核验",
					"systemField": "S_N_FM99rh_check",
					"originalName": "rh_check"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2__NHC_0001"
		},
		{
			"hit": 0,
			"name": "人行_近3个月查询机构数过多（贷款审批+信用卡审批）",
			"uuid": "fc0b97c99d7645449feabb044dc0530e",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPBNHC1_001",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "4",
					"type": "systemField",
					"description": "富民变量_近3个月不同机构贷款审批查询数",
					"systemField": "S_N_FM99rh_loan_queryorg_3m",
					"originalName": "rh_loan_queryorg_3m"
				},
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_近3个月不同机构贷记卡审批查询数",
					"systemField": "S_N_FM99rh_card_queryorg_3m",
					"originalName": "rh_card_queryorg_3m"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2__NHC_0001"
		},
		{
			"hit": 0,
			"name": "人行_近6个月查询机构数过多（贷款审批+信用卡审批）",
			"uuid": "c5eb33bb1eb049e19726abe642e0d21b",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPBNHC1_002",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "6",
					"type": "systemField",
					"description": "富民变量_近6个月不同机构贷款审批查询数",
					"systemField": "S_N_FM99rh_loan_queryorg_6m",
					"originalName": "rh_loan_queryorg_6m"
				},
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_近6个月不同机构贷记卡审批查询数",
					"systemField": "S_N_FM99rh_card_queryorg_6m",
					"originalName": "rh_card_queryorg_6m"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2__NHC_0001"
		},
		{
			"hit": 0,
			"name": "人行数字解读分数",
			"uuid": "bd6c6d213b3c4b6fab15b3846d2c11db",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPBNHC1_004",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "840",
					"type": "systemField",
					"description": "富民变量_人行数字解读分数",
					"systemField": "S_N_FM99rh_digital_unscr",
					"originalName": "rh_digital_unscr"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2__NHC_0001"
		},
		{
			"hit": 0,
			"name": "近6个月出现经营类型贷款逾期",
			"uuid": "9cdeab7194af40e6a03ec35efad6946e",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPBNHC1_005",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_经营类贷款6个月出现1及以上贷款逾期次数总计",
					"systemField": "S_N_FM99rh_busloan_od_1more_6m_tot",
					"originalName": "rh_busloan_od_1more_6m_tot"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2__NHC_0001"
		},
		{
			"hit": 0,
			"name": "未结清经营性贷款笔数较多",
			"uuid": "2268a0dd32bb4994b1ed6d4488004028",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPBNHC1_006",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "3",
					"type": "systemField",
					"description": "富民变量_未结清经营性贷款笔数",
					"systemField": "S_N_FM99rh_bus_curloan_cnt",
					"originalName": "rh_bus_curloan_cnt"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2__NHC_0001"
		},
		{
			"hit": 0,
			"name": "近24个月贷款审批查询机构总数",
			"uuid": "82ede0035afa41b7b8d5cd0a5cc9b903",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPBNHC1_007",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "13",
					"type": "systemField",
					"description": "富民变量_近24个月贷款审批查询机构总数",
					"systemField": "S_N_FM99rh_m24_lnaprv_allorgcnt",
					"originalName": "rh_m24_lnaprv_allorgcnt"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2__NHC_0001"
		},
		{
			"hit": 0,
			"name": "最近12个月内所有贷款累计逾期次数过多",
			"uuid": "9c1fe9932d154000a5f95ebf04085ae2",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPBNHC1_008",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_最近12个月内所有贷款累计逾期次数",
					"systemField": "S_N_FM99rh_loan_12m_overdue",
					"originalName": "rh_loan_12m_overdue"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2__NHC_0001"
		},
		{
			"hit": 0,
			"name": "近3个月非银机构查询次数过多",
			"uuid": "565e741d28d24282b4dcf82787ac3345",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPBNHC1_009",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_近3个月非银机构查询次数",
					"systemField": "S_N_FM99rh_nbank_3m_querycnt",
					"originalName": "rh_nbank_3m_querycnt"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2__NHC_0001"
		},
		{
			"hit": 0,
			"name": "近6个月非银机构查询次数",
			"uuid": "9234a9647d504e928b47966da3c54366",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPBNHC1_010",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_近6个月非银机构查询次数",
					"systemField": "S_N_FM99rh_nbank_6m_querycnt",
					"originalName": "rh_nbank_6m_querycnt"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2__NHC_0001"
		},
		{
			"hit": 0,
			"name": "人行近12个月发放贷款逾期总机构数过多",
			"uuid": "8533c227aebc418e80ad493d1dc8a337",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPBNHC1_014",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_近12个月发放贷款逾期总机构数",
					"systemField": "S_N_FM99rh_m12_ovedue_tot_orgcnt",
					"originalName": "rh_m12_ovedue_tot_orgcnt"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2__NHC_0001"
		},
		{
			"hit": 0,
			"name": "近12个月贷款审批和信用卡审批查询机构总数",
			"uuid": "3579c12a266241d6acaf6a5032933610",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPBNHC1_015",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "13",
					"type": "systemField",
					"description": "富民变量_近12个月贷款审批和信用卡审批查询机构总数",
					"systemField": "S_N_FM99rh_m12_crdtcrd_lnaprv_allorgcnt",
					"originalName": "rh_m12_crdtcrd_lnaprv_allorgcnt"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2__NHC_0001"
		},
		{
			"hit": 0,
			"name": "人行类白户",
			"uuid": "ef65a3e5fd374e6ab6073c3b0ef5678a",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPBNHC1_016",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "6.0",
					"type": "systemField",
					"description": "富民变量_用户其他贷款笔数",
					"systemField": "S_F_FM99rh_account_xhaf_tmc",
					"originalName": "rh_account_xhaf_tmc"
				},
				{
					"src": "VAR",
					"data": "10.0",
					"type": "systemField",
					"description": "富民变量_所有信贷交易账户合计",
					"systemField": "S_F_FM99rh_account_xhah_tmc",
					"originalName": "rh_account_xhah_tmc"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2__NHC_0001"
		},
		{
			"hit": 0,
			"name": "人行_近3个月信用卡审批查询机构数过多",
			"uuid": "3d742a56949f43b8bc002567e10347a5",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPBNHC1_017",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_近3个月不同机构贷记卡审批查询数",
					"systemField": "S_N_FM99rh_card_queryorg_3m",
					"originalName": "rh_card_queryorg_3m"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2__NHC_0001"
		},
		{
			"hit": 0,
			"name": "人行_近6个月贷款审批查询机构数过多",
			"uuid": "95fa1dc608c346258379a1b25fe83713",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPBNHC1_018",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "6",
					"type": "systemField",
					"description": "富民变量_近6个月不同机构贷款审批查询数",
					"systemField": "S_N_FM99rh_loan_queryorg_6m",
					"originalName": "rh_loan_queryorg_6m"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2__NHC_0001"
		},
		{
			"hit": 0,
			"name": "最近24个月内发放贷款逾期总机构数过多",
			"uuid": "d433474e58dc443f856fb09db23e14f4",
			"round": "round_7",
			"testRun": 0,
			"customId": "FSDMUCXPBNHC1_019",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_近24个月发放贷款逾期总机构数",
					"systemField": "S_N_FM99rh_m24_ovedue_tot_orgcnt",
					"originalName": "rh_m24_ovedue_tot_orgcnt"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_PBOC2__NHC_0001"
		},
		{
			"hit": 0,
			"name": "设置一条通过规则",
			"uuid": "66328847cb684ac0bb3ceb870673e6a9",
			"round": "round_8",
			"testRun": 1,
			"customId": "66328847",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"data": "Thu Jan 12 14:56:26 GMT+08:00 2023",
					"type": "systemField",
					"description": "进件时间",
					"systemField": "S_D_EVENTOCCURTIME"
				}
			],
			"policyName": "安全网公共模块_外数变量_AF100006"
		},
		{
			"hit": 1,
			"name": "产品种类为B",
			"uuid": "e99fc2d453324b3fb0239efe28089ec6",
			"round": "round_8",
			"testRun": 0,
			"customId": "MUFXAP0501_1",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "B",
					"type": "systemField",
					"description": "富民变量_信贷产品类型",
					"systemField": "S_S_FM99af_producttype",
					"originalName": "af_producttype"
				}
			],
			"policyName": "安全网公共模块_外数收费名单_AF100005_B类产品"
		},
		{
			"hit": 0,
			"name": "企业经营是否存续_鹏元",
			"uuid": "b3d697e47b3d441d82d753d412cc94e2",
			"round": "round_8",
			"testRun": 0,
			"customId": "MUFXPY0501_1",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_鹏元企业信用报告经营状态是否正常",
					"systemField": "S_N_FM99py_regi_qy_status_id",
					"originalName": "py_regi_qy_status_id"
				}
			],
			"policyName": "安全网公共模块_外数收费名单_AF100005_B类产品"
		},
		{
			"hit": 0,
			"name": "企业经营期限是否到期",
			"uuid": "2a6735eaeefd463b921d613cbb228a55",
			"round": "round_8",
			"testRun": 0,
			"customId": "MUFXPY0501_2",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_鹏元企业信用报告经营期限是否到期",
					"systemField": "S_N_FM99py_regi_qy_run_staus",
					"originalName": "py_regi_qy_run_staus"
				}
			],
			"policyName": "安全网公共模块_外数收费名单_AF100005_B类产品"
		},
		{
			"hit": 0,
			"name": "申请人非企业法人_鹏元",
			"uuid": "6dd60ab9d5594dacbfbf6077d460dd12",
			"round": "round_8",
			"testRun": 0,
			"customId": "MUFXPY0501_3",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_鹏元企业信用报告授信申请人为法人",
					"systemField": "S_N_FM99py_regi_qy_artificial_name",
					"originalName": "py_regi_qy_artificial_name"
				}
			],
			"policyName": "安全网公共模块_外数收费名单_AF100005_B类产品"
		},
		{
			"hit": 0,
			"name": "申请人是否为股东_鹏元",
			"uuid": "08a2a3e49fbb4e9f891ce3bd6db3bc91",
			"round": "round_8",
			"testRun": 0,
			"customId": "MUFXPY0501_4",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_鹏元企业信用报告申请人为股东",
					"systemField": "S_N_FM99py_regi_qy_share_name",
					"originalName": "py_regi_qy_share_name"
				}
			],
			"policyName": "安全网公共模块_外数收费名单_AF100005_B类产品"
		},
		{
			"hit": 0,
			"name": "申请人非企业高管_鹏元",
			"uuid": "643775303af74adf80a0aba557a7015f",
			"round": "round_8",
			"testRun": 0,
			"customId": "MUFXPY0501_11",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_鹏元申请人为高管",
					"systemField": "S_F_FM99py_regi_qy_gaoguan_name",
					"originalName": "py_regi_qy_gaoguan_name"
				}
			],
			"policyName": "安全网公共模块_外数收费名单_AF100005_B类产品"
		},
		{
			"hit": 0,
			"name": "特有产品申请人非企业法人_鹏元",
			"uuid": "8b70eadf49704f7fa661b9f2b97f574c",
			"round": "round_8",
			"testRun": 0,
			"customId": "MUFXPY0501_9",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"data": "8010110066",
					"type": "systemField",
					"description": "产品编码",
					"systemField": "S_S_PRODUCTNO"
				},
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_鹏元企业信用报告授信申请人为法人",
					"systemField": "S_N_FM99py_regi_qy_artificial_name",
					"originalName": "py_regi_qy_artificial_name"
				}
			],
			"policyName": "安全网公共模块_外数收费名单_AF100005_B类产品"
		},
		{
			"hit": 1,
			"name": "申请人持股比例_鹏元",
			"uuid": "d82bd57d246946c990a54da64aa9bc93",
			"round": "round_8",
			"testRun": 0,
			"customId": "MUFXPY0501_5",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "90.000000",
					"type": "systemField",
					"description": "富民变量_鹏元企业信用报告申请人持股比例",
					"systemField": "S_F_FM99py_regi_qy_share_contributive_percent",
					"originalName": "py_regi_qy_share_contributive_percent"
				}
			],
			"policyName": "安全网公共模块_外数收费名单_AF100005_B类产品"
		},
		{
			"hit": 0,
			"name": "申请人身份不符合要求_网商小贷",
			"uuid": "c7c4df1df3f940fab63d9d450106e70f",
			"round": "round_8",
			"testRun": 0,
			"customId": "MUFXPY0501_6",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "90.000000",
					"type": "systemField",
					"description": "富民变量_鹏元企业信用报告申请人持股比例",
					"systemField": "S_F_FM99py_regi_qy_share_contributive_percent",
					"originalName": "py_regi_qy_share_contributive_percent"
				},
				{
					"type": "systemField",
					"description": "申请人类型",
					"systemField": "C_S_applicantType"
				},
				{
					"data": "8010110066",
					"type": "systemField",
					"description": "产品编码",
					"systemField": "S_S_PRODUCTNO"
				},
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_鹏元企业信用报告授信申请人为法人",
					"systemField": "S_N_FM99py_regi_qy_artificial_name",
					"originalName": "py_regi_qy_artificial_name"
				}
			],
			"policyName": "安全网公共模块_外数收费名单_AF100005_B类产品"
		},
		{
			"hit": 1,
			"name": "申请人身份不符合要求",
			"uuid": "9127568690254d6a90d86b8ac0d3c96e",
			"round": "round_8",
			"testRun": 0,
			"customId": "MUFXPY0501_10",
			"riskType": "antiFraudRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_鹏元企业信用报告申请人为股东",
					"systemField": "S_N_FM99py_regi_qy_share_name",
					"originalName": "py_regi_qy_share_name"
				},
				{
					"data": "8010110066",
					"type": "systemField",
					"description": "产品编码",
					"systemField": "S_S_PRODUCTNO"
				},
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_鹏元企业信用报告授信申请人为法人",
					"systemField": "S_N_FM99py_regi_qy_artificial_name",
					"originalName": "py_regi_qy_artificial_name"
				}
			],
			"policyName": "安全网公共模块_外数收费名单_AF100005_B类产品"
		},
		{
			"hit": 0,
			"name": "百融接口调用失败或返回无数据",
			"uuid": "d78727796b6140819cf88e4974770664",
			"round": "round_9",
			"testRun": 0,
			"customId": "FSDMUCXBRNHC1",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VARSRV",
					"data": "1",
					"type": "systemField",
					"description": "接口状态_借贷意向验证",
					"systemField": "S_N_FM99SRVbr_apply_loan_str_flag",
					"originalName": "br_apply_loan_str_flag"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_BR_NHC_0001"
		},
		{
			"hit": 0,
			"name": "近三个月申请贷款次数过多(RJ)",
			"uuid": "ec2d2940df294037a3c4b282cfa5c5ab",
			"round": "round_9",
			"testRun": 0,
			"customId": "FSDMUCXBRNHC1_002",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "3",
					"type": "systemField",
					"description": "富民变量_百融近3个月申请贷款机构数（按身份证查询）",
					"systemField": "S_N_FM99br_apply3m_id_orgnum",
					"originalName": "br_apply3m_id_orgnum"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_BR_NHC_0001"
		},
		{
			"hit": 0,
			"name": "近六个月申请贷款次数过多(RJ)",
			"uuid": "10dede401ab74defa68413935aec366a",
			"round": "round_9",
			"testRun": 0,
			"customId": "FSDMUCXBRNHC1_003",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "6",
					"type": "systemField",
					"description": "富民变量_百融近6个月申请贷款机构数（按身份证查询）",
					"systemField": "S_N_FM99br_apply6m_id_orgnum",
					"originalName": "br_apply6m_id_orgnum"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_BR_NHC_0001"
		},
		{
			"hit": 0,
			"name": "按身份证号查询，近12个月在非银机构-p2p申请机构过多",
			"uuid": "aebf00e6cdca4dc09663ebf4f4c87996",
			"round": "round_9",
			"testRun": 0,
			"customId": "FSDMUCXBRNHC1_004",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_百融按身份证号查询近12个月在非银机构-改制机构申请机构数",
					"systemField": "S_N_FM99br_als_m12_id_nbank_p2p_orgnum",
					"originalName": "br_als_m12_id_nbank_p2p_orgnum"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_BR_NHC_0001"
		},
		{
			"hit": 0,
			"name": "按身份证号查询，近12个月在非银机构-p2p申请次数过多",
			"uuid": "40de6050d4dd43ee947f373179b5e133",
			"round": "round_9",
			"testRun": 0,
			"customId": "FSDMUCXBRNHC1_005",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "-999",
					"type": "systemField",
					"description": "富民变量_百融按身份证号查询近12个月在非银机构-改制机构申请次数",
					"systemField": "S_N_FM99br_als_m12_id_nbank_p2p_allnum",
					"originalName": "br_als_m12_id_nbank_p2p_allnum"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_BR_NHC_0001"
		},
		{
			"hit": 0,
			"name": "联洋国融数据调用失败或返回无数据",
			"uuid": "6e28dc2bf3c347308dbb23bb23fe38c8",
			"round": "round_9",
			"testRun": 0,
			"customId": "ORCNLY01",
			"riskType": "risk_default",
			"ruleData": [
				{
					"src": "VARSRV",
					"data": "1",
					"type": "systemField",
					"description": "接口状态_多重借贷",
					"systemField": "S_N_FM99SRVlymultiplelend_flag",
					"originalName": "lymultiplelend_flag"
				}
			],
			"policyName": "轮次9_2_联洋国融"
		},
		{
			"hit": 0,
			"name": "最近1月的逾期频度",
			"uuid": "32fb07f3e4da414680f8869e63aae7fc",
			"round": "round_9",
			"testRun": 0,
			"customId": "ORCYLY01_001",
			"riskType": "risk_default",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_联洋国融最近1月的逾期频度",
					"systemField": "S_F_FM99lygr_dcjd_cc1o_wwwwwwwwwww_m1",
					"originalName": "lygr_dcjd_cc1o_wwwwwwwwwww_m1"
				}
			],
			"policyName": "轮次9_2_联洋国融"
		},
		{
			"hit": 0,
			"name": "最近3月的逾期频度",
			"uuid": "36368efa791d48dea3925b924416b588",
			"round": "round_9",
			"testRun": 0,
			"customId": "ORCYLY01_002",
			"riskType": "risk_default",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_联洋国融最近3月的逾期频度",
					"systemField": "S_F_FM99lygr_dcjd_cc1o_wwwwwwwwwww_m3",
					"originalName": "lygr_dcjd_cc1o_wwwwwwwwwww_m3"
				}
			],
			"policyName": "轮次9_2_联洋国融"
		},
		{
			"hit": 0,
			"name": "最近6月的逾期频度",
			"uuid": "e41de062819f45d09d146b5df0b701b9",
			"round": "round_9",
			"testRun": 0,
			"customId": "ORCYLY01_003",
			"riskType": "risk_default",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_联洋国融最近6个月逾期频度",
					"systemField": "S_F_FM99lygr_dcjd_cc1o_wwwwwwwwwww_m6",
					"originalName": "lygr_dcjd_cc1o_wwwwwwwwwww_m6"
				}
			],
			"policyName": "轮次9_2_联洋国融"
		},
		{
			"hit": 0,
			"name": "发票数据调用失败",
			"uuid": "fe53a3cffec94290bc2f8a47c7da6de3",
			"round": "round_11",
			"testRun": 0,
			"customId": "FSDMUCXFP1",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VARSRV",
					"data": "1",
					"type": "systemField",
					"description": "接口状态_票据分析",
					"systemField": "S_N_FM99SRVweifeng_invoice_flag",
					"originalName": "weifeng_invoice_flag"
				},
				{
					"src": "VARSRV",
					"data": "1",
					"type": "systemField",
					"description": "接口状态_票据分析BASIC",
					"systemField": "S_N_FM99SRVweifeng_invoice_basic_flag",
					"originalName": "weifeng_invoice_basic_flag"
				},
				{
					"data": "Thu Jan 12 14:56:26 GMT+08:00 2023",
					"type": "systemField",
					"description": "进件时间",
					"systemField": "S_D_EVENTOCCURTIME"
				},
				{
					"data": "Thu Jan 12 14:56:24 GMT+08:00 2023",
					"type": "systemField",
					"description": "业务发生时间",
					"systemField": "C_D_riskDate"
				}
			],
			"policyName": "富税贷_贷前模块_FSD_DQ_FP_HC_0001"
		},
		{
			"hit": 1,
			"name": "进行发票专家评分卡模型分",
			"uuid": "362ec2e0a235499c99c88cd4cd100002",
			"round": "round_11",
			"testRun": 0,
			"customId": "FSDMUCXFP1_001",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"data": "56",
					"type": "systemField",
					"description": "进行发票专家评分卡模型",
					"systemField": "C_F_model_jinxingfapiaoZJScore"
				}
			],
			"policyName": "富税贷_贷前模块_FSD_DQ_FP_HC_0001"
		},
		{
			"hit": 0,
			"name": "税务数据调用失败",
			"uuid": "f1bc103ead6e46ba84482b377509bcc9",
			"round": "round_11",
			"testRun": 0,
			"customId": "ORCYSW01",
			"riskType": "risk_default",
			"ruleData": [
				{
					"src": "VARSRV",
					"data": "1",
					"type": "systemField",
					"description": "接口状态_税务数据详情",
					"systemField": "S_N_FM99SRVsw_flag",
					"originalName": "sw_flag"
				}
			],
			"policyName": "轮次11_1_税务数据"
		},
		{
			"hit": 0,
			"name": "历史纳税逾期次数过多",
			"uuid": "4a4c494e70c54b0d902ccf231cf5db41",
			"round": "round_11",
			"testRun": 0,
			"customId": "ORCYSW01_001",
			"riskType": "risk_default",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_近12个月纳税累计逾期月份数",
					"systemField": "S_N_FM99month12_overdue_cnt",
					"originalName": "month12_overdue_cnt"
				},
				{
					"src": "VAR",
					"data": "一般纳税人",
					"type": "systemField",
					"description": "富民变量_纳税人类型",
					"systemField": "S_S_FM99nslxmc",
					"originalName": "nslxmc"
				},
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_近24个月纳税累计逾期月份数",
					"systemField": "S_N_FM99month24_overdue_cnt",
					"originalName": "month24_overdue_cnt"
				}
			],
			"policyName": "轮次11_1_税务数据"
		},
		{
			"hit": 0,
			"name": "近两年任一一年增值税纳税额为0_fp",
			"uuid": "09a129d841fe43fd9bd3a7727a808441",
			"round": "round_11",
			"testRun": 0,
			"customId": "ORCYFP01_003",
			"riskType": "risk_default",
			"ruleData": [
				{
					"src": "VARSRV",
					"data": "1",
					"type": "systemField",
					"description": "接口状态_票据分析",
					"systemField": "S_N_FM99SRVweifeng_invoice_flag",
					"originalName": "weifeng_invoice_flag"
				},
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_近两年任一一年增值税纳税额为0",
					"systemField": "S_N_FM99addtax_any0_2year",
					"originalName": "addtax_any0_2year"
				},
				{
					"src": "VAR",
					"data": "13598103.17",
					"type": "systemField",
					"description": "富民变量_微风企票据分析近12 月开票总金额",
					"systemField": "S_F_FM99wf_invoice_fpprev12mthstotamt",
					"originalName": "wf_invoice_fpprev12mthstotamt"
				},
				{
					"src": "VAR",
					"data": "16129412.92",
					"type": "systemField",
					"description": "富民变量_微风企票据分析近24 月开票总金额",
					"systemField": "S_F_FM99wf_invoice_fpprev24mthstotamt",
					"originalName": "wf_invoice_fpprev24mthstotamt"
				}
			],
			"policyName": "轮次11_1_税务数据"
		},
		{
			"hit": 0,
			"name": "近24个月纳税最大连续逾期月份数较长",
			"uuid": "2655880f319f42e1b7edc647edab6bb6",
			"round": "round_11",
			"testRun": 0,
			"customId": "ORCYSW01_003",
			"riskType": "risk_default",
			"ruleData": [
				{
					"src": "VAR",
					"data": "1",
					"type": "systemField",
					"description": "富民变量_近24个月纳税最大连续逾期月份数",
					"systemField": "S_N_FM99continu_24month_cnt",
					"originalName": "continu_24month_cnt"
				},
				{
					"src": "VAR",
					"data": "一般纳税人",
					"type": "systemField",
					"description": "富民变量_纳税人类型",
					"systemField": "S_S_FM99nslxmc",
					"originalName": "nslxmc"
				}
			],
			"policyName": "轮次11_1_税务数据"
		},
		{
			"hit": 0,
			"name": "近一年纳税额过低",
			"uuid": "88544577fabd41fe8b674f3c1e7de391",
			"round": "round_11",
			"testRun": 0,
			"customId": "ORCYSW01_004",
			"riskType": "risk_default",
			"ruleData": [
				{
					"src": "VARSRV",
					"data": "1",
					"type": "systemField",
					"description": "接口状态_票据分析",
					"systemField": "S_N_FM99SRVweifeng_invoice_flag",
					"originalName": "weifeng_invoice_flag"
				},
				{
					"src": "VAR",
					"data": "13598103.17",
					"type": "systemField",
					"description": "富民变量_微风企票据分析近12 月开票总金额",
					"systemField": "S_F_FM99wf_invoice_fpprev12mthstotamt",
					"originalName": "wf_invoice_fpprev12mthstotamt"
				},
				{
					"src": "VAR",
					"data": "17168.98",
					"type": "systemField",
					"description": "富民变量_近12个月预缴税额",
					"systemField": "S_F_FM99alltax_yjse_12month",
					"originalName": "alltax_yjse_12month"
				},
				{
					"src": "VAR",
					"data": "402507.70",
					"type": "systemField",
					"description": "富民变量_近12个月增值税纳税额",
					"systemField": "S_F_FM99addtax_se_12month",
					"originalName": "addtax_se_12month"
				},
				{
					"src": "VAR",
					"data": "17916.71",
					"type": "systemField",
					"description": "富民变量_近12个月企业所得税纳税额",
					"systemField": "S_F_FM99incometax_se_12month",
					"originalName": "incometax_se_12month"
				},
				{
					"src": "VAR",
					"data": "125390.14",
					"type": "systemField",
					"description": "富民变量_近12个月减免税额",
					"systemField": "S_F_FM99alltax_jmse_12month",
					"originalName": "alltax_jmse_12month"
				}
			],
			"policyName": "轮次11_1_税务数据"
		},
		{
			"hit": 0,
			"name": "近期应税销售收入为0_fp",
			"uuid": "7fefe39f5caf44c496b207747d080fcd",
			"round": "round_11",
			"testRun": 0,
			"customId": "ORCYFP01_005",
			"riskType": "risk_default",
			"ruleData": [
				{
					"src": "VARSRV",
					"data": "1",
					"type": "systemField",
					"description": "接口状态_票据分析",
					"systemField": "S_N_FM99SRVweifeng_invoice_flag",
					"originalName": "weifeng_invoice_flag"
				},
				{
					"src": "VAR",
					"data": "8062951.41",
					"type": "systemField",
					"description": "富民变量_微风企票据分析近6月开票总金额",
					"systemField": "S_F_FM99wf_invoice_fpprev6mthstotamt",
					"originalName": "wf_invoice_fpprev6mthstotamt"
				},
				{
					"src": "VAR",
					"data": "8062951.71",
					"type": "systemField",
					"description": "富民变量_近6个月应税销售收入和",
					"systemField": "S_F_FM99ysxssr_amt_total_6",
					"originalName": "ysxssr_amt_total_6"
				}
			],
			"policyName": "轮次11_1_税务数据"
		},
		{
			"hit": 0,
			"name": "应税销售收入0申报次数校验_fp",
			"uuid": "c0ed516dcc04485f8b7514a0c7579db5",
			"round": "round_11",
			"testRun": 0,
			"customId": "ORCYFP01_006",
			"riskType": "risk_default",
			"ruleData": [
				{
					"src": "VARSRV",
					"data": "1",
					"type": "systemField",
					"description": "接口状态_票据分析",
					"systemField": "S_N_FM99SRVweifeng_invoice_flag",
					"originalName": "weifeng_invoice_flag"
				},
				{
					"src": "VAR",
					"data": "3",
					"type": "systemField",
					"description": "富民变量_应税销售收入近12个月0申报次数",
					"systemField": "S_N_FM99ysxssr_12_0_report_cnt",
					"originalName": "ysxssr_12_0_report_cnt"
				},
				{
					"src": "VAR",
					"data": "1.0",
					"type": "systemField",
					"description": "富民变量_微风企票据分析近12个月月开票金额为0的月份数",
					"systemField": "S_F_FM99wf_invoice_fpprev12mthsmthsofamteq0",
					"originalName": "wf_invoice_fpprev12mthsmthsofamteq0"
				},
				{
					"src": "VAR",
					"data": "一般纳税人",
					"type": "systemField",
					"description": "富民变量_纳税人类型",
					"systemField": "S_S_FM99nslxmc",
					"originalName": "nslxmc"
				}
			],
			"policyName": "轮次11_1_税务数据"
		},
		{
			"hit": 0,
			"name": "一般纳税人纳税异常校验",
			"uuid": "bc8b1332d95a47fda90348a3771c7d69",
			"round": "round_11",
			"testRun": 0,
			"customId": "ORCYSW01_013",
			"riskType": "risk_default",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0.0288957176",
					"type": "systemField",
					"description": "富民变量_历史增值税税负率",
					"systemField": "S_F_FM99addtax_rate",
					"originalName": "addtax_rate"
				},
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_近24个月纳税申报日期异常次数",
					"systemField": "S_F_FM99addtax_applydate_abnormal_cnt",
					"originalName": "addtax_applydate_abnormal_cnt"
				},
				{
					"src": "VAR",
					"data": "一般纳税人",
					"type": "systemField",
					"description": "富民变量_纳税人类型",
					"systemField": "S_S_FM99nslxmc",
					"originalName": "nslxmc"
				}
			],
			"policyName": "轮次11_1_税务数据"
		},
		{
			"hit": 0,
			"name": "税务数据调用失败",
			"uuid": "49faa05dcb084722a0e4c8b79c8c5544",
			"round": "round_11",
			"testRun": 0,
			"customId": "FSDMUCXSW1",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VARSRV",
					"data": "1",
					"type": "systemField",
					"description": "接口状态_税务数据详情",
					"systemField": "S_N_FM99SRVsw_flag",
					"originalName": "sw_flag"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_SW_HC_0001"
		},
		{
			"hit": 0,
			"name": "税务评级不符",
			"uuid": "2cff40d0d0704cf9ba0bf0c6ac76d60c",
			"round": "round_11",
			"testRun": 0,
			"customId": "FSDMUCXSW1_001",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "B",
					"type": "systemField",
					"description": "富民变量_税务评级",
					"systemField": "S_S_FM99nspj",
					"originalName": "nspj"
				},
				{
					"src": "VAR",
					"data": "-9999",
					"type": "systemField",
					"description": "富民变量_上一年度信用评级",
					"systemField": "S_S_FM99nspj_last1",
					"originalName": "nspj_last1"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_SW_HC_0001"
		},
		{
			"hit": 0,
			"name": "当前欠税",
			"uuid": "26a3d0271807413695dc7aa516fd5f9e",
			"round": "round_11",
			"testRun": 0,
			"customId": "FSDMUCXSW1_002",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_当前欠税(税款状态)",
					"systemField": "S_N_FM99skzt_current_mark",
					"originalName": "skzt_current_mark"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_SW_HC_0001"
		},
		{
			"hit": 0,
			"name": "近24个月出现重大违法违章",
			"uuid": "e03159a95840404b846da8335bdbd5bf",
			"round": "round_11",
			"testRun": 0,
			"customId": "FSDMUCXSW1_003",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "0",
					"type": "systemField",
					"description": "富民变量_存在重大违法违章",
					"systemField": "S_N_FM99is_zdwfwz",
					"originalName": "is_zdwfwz"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_SW_HC_0001"
		},
		{
			"hit": 0,
			"name": "企业所处行业为高风险（税务）",
			"uuid": "e3bfa4bee7df4e2eb254eb3951ec3d47",
			"round": "round_11",
			"testRun": 0,
			"customId": "FSDMUCXSW1_004",
			"riskType": "admitRisk",
			"ruleData": [
				{
					"src": "VAR",
					"data": "5090",
					"type": "systemField",
					"description": "富民变量_所属行业",
					"systemField": "S_S_FM99sshy",
					"originalName": "sshy"
				},
				{
					"src": "VAR",
					"data": "7263",
					"type": "systemField",
					"description": "富民变量_鹏元企业信用所属行业代码",
					"systemField": "S_S_FM99py_regi_qy_trade_code",
					"originalName": "py_regi_qy_trade_code"
				}
			],
			"policyName": "富税贷_授信_FSD_DQ_SW_HC_0001"
		},
		{
			"hit": 1,
			"name": "法定代表人身份校验策略1",
			"uuid": "99a4a32080e141e2895b2fa9004834d9",
			"round": "round_11",
			"testRun": 0,
			"customId": "SFJY001",
			"riskType": "risk_default",
			"ruleData": [
				{
					"src": "VAR",
					"data": "145",
					"type": "systemField",
					"description": "富民变量_申请人身份证号码后3位",
					"systemField": "S_S_FM99cust_id_card_last3",
					"originalName": "cust_id_card_last3"
				},
				{
					"src": "VAR",
					"data": "145",
					"type": "systemField",
					"description": "富民变量_税务法定代表人证件号码后三位",
					"systemField": "S_S_FM99sw_frzjhm_l3",
					"originalName": "sw_frzjhm_l3"
				}
			],
			"policyName": "轮次11_7_1身份校验1"
		},
		{
			"hit": 0,
			"name": "人行模型分值过低-XW_PBOC_012",
			"uuid": "f2c9e76b2152499ca79a76b8a4590ab7",
			"round": "round_11",
			"testRun": 0,
			"customId": "MPCYPB001",
			"riskType": "risk_default",
			"ruleData": [
				{
					"data": "559",
					"type": "systemField",
					"description": "XW_PBOC_012",
					"systemField": "C_F_modelXWPBOC012Score"
				}
			],
			"policyName": "轮次11_2_模型评分卡规则"
		},
		{
			"hit": 0,
			"name": "人行模型分值过低-XW_A_FSD_PBOC_2203_001",
			"uuid": "6b23b0f1384d4db7b3343bc2dbfad14d",
			"round": "round_11",
			"testRun": 0,
			"customId": "MPCYPB002",
			"riskType": "risk_default",
			"ruleData": [
				{
					"data": "532",
					"type": "systemField",
					"description": "XW_A_FSD_PBOC_2203_001",
					"systemField": "C_F_C_F_modelXWAFSDPBOC2203001Score"
				}
			],
			"policyName": "轮次11_2_模型评分卡规则"
		},
		{
			"hit": 0,
			"name": "人行多头模型分值过低",
			"uuid": "35b2bd806d3f48de9d307560bf63125b",
			"round": "round_11",
			"testRun": 0,
			"customId": "MPCYPB006",
			"riskType": "risk_default",
			"ruleData": [
				{
					"data": "552",
					"type": "systemField",
					"description": "XW_A_FSD_PBOC_2205_001模型分",
					"systemField": "C_F_model_XW_A_FSD_PBOC_2205_001"
				}
			],
			"policyName": "轮次11_2_模型评分卡规则"
		},
		{
			"hit": 0,
			"name": "百融多头模型分值过低",
			"uuid": "934c95e8283d43c1bff649d07b04f50b",
			"round": "round_11",
			"testRun": 0,
			"customId": "MPCYPB007",
			"riskType": "risk_default",
			"ruleData": [
				{
					"data": "517",
					"type": "systemField",
					"description": "XW_A_FSD_BR_2205_001分数",
					"systemField": "C_F_modelXW_A_FSD_BR_2205_001_Score"
				}
			],
			"policyName": "轮次11_2_模型评分卡规则"
		},
		{
			"hit": 0,
			"name": "税务模型分值过低-XW_A_FSD_SW_2206_001",
			"uuid": "5ac4625e54214fa1905010664e659d1e",
			"round": "round_11",
			"testRun": 0,
			"customId": "MPCYPB008",
			"riskType": "risk_default",
			"ruleData": [
				{
					"data": "618",
					"type": "systemField",
					"description": "XW_A_FSD_SW_2206_001评分",
					"systemField": "C_F_modelXW_A_FSD_SW_2206_001Score"
				}
			],
			"policyName": "轮次11_2_模型评分卡规则"
		},
		{
			"hit": 1,
			"name": "人行融合模型得分过低-XW_A_FSD_RH_2207_001",
			"uuid": "83f5eb136ca54031b53cc80d7661f023",
			"round": "round_11",
			"testRun": 0,
			"customId": "MPCYPB010",
			"riskType": "risk_default",
			"ruleData": [
				{
					"data": "525",
					"type": "systemField",
					"description": "XW_A_FSD_RH_2207_001模型分",
					"systemField": "C_F_model_XW_A_FSD_RH_2207_001"
				}
			],
			"policyName": "轮次11_2_模型评分卡规则"
		}
	]
}
        store_id =   getseq_id(i)
        store_type = getapply_type()
        h = "%d\001%s\001%s\001%s\001%s\001%d\001%s\001%s\001%d\001100001\0011673597049000\001100001\0011673597049000\n"%(id,seq_id,apply_id,product_no,scene_no,apply_type,rule_data,store_id,store_type)
        f.write(h)
        i+=1
    f.close()