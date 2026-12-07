import os, time
import zipfile
from split.fileEdit import filedel
from _log.log import logger

def splitFile(hqlName):
    flag = 1
    tb_num = 0
    agr_path = os.path.join(os.path.dirname(__file__), 'testfile')
    agr_path = agr_path.replace('\\', '/')
    temp_file_path = os.path.join(agr_path, hqlName[hqlName.find('create_') + 7:hqlName.find('.hql')])
    temp_file_path = temp_file_path.replace('\\', '/')
    if os.path.exists(temp_file_path):
        filedel.delOldFile(temp_file_path)
    else:
        os.mkdir(temp_file_path)
    table_list = []
    if hqlName in os.listdir(agr_path):
        for f in os.listdir(agr_path):

            if f == hqlName:  # 只执行指定hql文件
                logger.info("被拆分的文件是:{0}".format(f))
                local_file = os.path.join(agr_path, f)
                local_file = local_file.replace('\\', '/')
                db_name = f[f.find('create_') + 7:f.find('.hql')]
                with open(local_file, 'r+', encoding='UTF-8') as fs:
                    str = fs.read()
                    hql_info = str.split(';\n')
                    if '\n' in hql_info:
                        hql_info.remove('\n')

                    for hql in hql_info:
                        if len(hql) > 10:
                            hql_inf = hql.replace(r';', ' ')
                            table_name = hql_inf[hql_inf.find('.') + 1:hql_inf.find('(') - 1]

                            extra_table = ["bh_bankcard_4ele_record","bh_idcard_2check_record","bh_merchant_credit_report_legalpersonmerchant_record","bh_merchant_credit_report_merchantdetail_record","bh_merchant_credit_report_otherrelatedmerchant_record","bh_merchant_credit_report_record","bh_merchant_credit_report_settlemerchant_record","bh_mobile_duration_record","bj_hui_yan_fen_22_record","br_anti_fraud_record","br_apply_feature_int_record","br_apply_loan_str_record","br_apply_loan_usury_record","br_biz_af_score_record","br_debt_repay_stress_record","br_scorecust8_record","br_special_list_c_record","dxm_factor_consc_record","dxm_factor_norm_record","dxm_jiebei_customized_model_record","dxm_mult_loan_info_record","dxm_small_full_score_v101_record","dz_port_risk_report_st_record","fh_ent_bgt_grid_list","fh_ent_bgt_other","fh_ent_cpws_detail_list","fh_ent_cpws_detail_other","fh_ent_cpws_partys","fh_ent_sxgg_grid_list","fh_ent_sxgg_other","fh_ent_zxgg_detail_list","fh_ent_zxgg_detail_other","fh_ent_zxgg_partys","fh_pe_ajlc_grid_list","fh_pe_bgt_detail_grid_list","fh_pe_bgt_detail_list","fh_pe_bgt_grid_list","fh_pe_bgt_partys","fh_pe_cpws_detail_grid_list","fh_pe_cpws_detail_list","fh_pe_cpws_grid_list","fh_pe_cpws_partys","fh_pe_fygg_detail_grid_list","fh_pe_fygg_detail_list","fh_pe_fygg_grid_list","fh_pe_fygg_partys","fh_pe_ktgg_detail_grid_list","fh_pe_ktgg_detail_list","fh_pe_ktgg_grid_list","fh_pe_ktgg_partys","fh_pe_pmgg_detail_grid_list","fh_pe_pmgg_detail_list","fh_pe_pmgg_grid_list","fh_pe_satparty_chufa_detail_list","fh_pe_satparty_chufa_grid_list","fh_pe_sfcd_detail_grid_list","fh_pe_sfcd_detail_list","fh_pe_sfcd_grid_list","fh_pe_sfss_detail_other","fh_pe_sfss_other","fh_pe_sxgg_detail_grid_list","fh_pe_sxgg_detail_list","fh_pe_sxgg_grid_list","fh_pe_sxgg_partys","fh_pe_zxgg_detail_grid_list","fh_pe_zxgg_detail_list","fh_pe_zxgg_grid_list","fh_pe_zxgg_partys","hzph_credit_score_b1_record","lygr_credit_score_record","morse_shield_risk_brain_insight_record","morse_shield_risk_brain_insight_v2_record","pd_bankcard4ele_record","pd_numbe_score_dz04_record","pd_port_apply_st_record","pd_port_risk_lp_info_lite_st_record","pd_un_if_integrate_dev_score_ex_record","py_ent_registrationlnfo_corp_info_record","py_ent_registrationlnfo_corp_shareholder_info_record","py_ent_registrationlnfo_corp_top_manager_record","py_ent_registrationlnfo_register_info_record","py_ent_registrationlnfo_saic_alert_record","py_ent_registrationlnfo_saic_case_record","py_legal_query_conditions_record","py_person_artificial_check_record","py_person_base_record","py_person_shareholder_check_record","py_person_top_manager_check_record","rh_ent_acct_loan_basic_record","rh_ent_acct_loan_repay_record","rh_ent_acct_loan_spec_record","rh_ent_basic_info_eiaa_act_contro_info_record","rh_ent_basic_info_eicc_con_info_record","rh_ent_basic_info_eipm_men_info_record","rh_ent_basic_record","rh_ent_court_info_eecc_civil_judg_inf_record","rh_ent_court_info_eeru_unit_record","rh_ent_credit_agr_sun_inform_record","rh_ent_credit_agreement_info_record","rh_ent_debit_account_inform_edii_interest_info_record","rh_ent_debit_account_inform_esdu_discount_unit_record","rh_ent_etaa_adm_san_info_record","rh_ent_finan_balance_sheet_seven_record","rh_ent_finan_balance_sheet_two_record","rh_ent_finan_contr_enff_financ_control_record","rh_ent_finan_efab_busine_2002_record","rh_ent_finan_efab_busine_2007_record","rh_ent_finan_efmc_company_profit_2002_record","rh_ent_finan_efmc_company_profit_2007_record","rh_ent_finan_efpb_basic_1997_record","rh_ent_finan_efpb_basic_2013_record","rh_ent_finan_efsa_ass_liabily_1997_record","rh_ent_finan_efsa_ass_liabily_2013_record","rh_ent_get_inf_ejax_xk_record","rh_ent_get_inf_enaa_authenticate_record","rh_ent_get_inf_enpp_patent_record","rh_ent_get_inf_enqq_qual_record","rh_ent_get_inf_enrr_reward_record","rh_ent_guar_acco_info_record","rh_ent_house_info_record","rh_ent_loan_trans_ebbc_close_loan_transa_record","rh_ent_loan_trans_ebbl_liabihi_record","rh_ent_loan_trans_ebbu_unloan_transa_record","rh_ent_pub_uti_bill_acco_part_record","rh_ent_rat_inform_errr_rating_record","rh_ent_re_pay_inform_unit_esrs_lr_transaction_record","rh_ent_re_pay_inform_unit_esrs_sr_transaction_record","rh_ent_rela_repay_reson_ecll_loan_account_record","rh_ent_rela_repay_reson_ecsg_guaract_record","rh_ent_rela_repay_reson_escu_corr_unit_record","rh_ent_relev_inf_enee_entry_green_chann_record","rh_ent_relev_inf_enme_exemp_record","rh_ent_relev_inf_entt_test_sort_supe_record","rh_ent_rephead_record","rh_ent_sec_trans_inform_essc_clear_inform_record","rh_ent_sec_trans_inform_essu_un_clear_inform_record","rh_ent_state_inform_ekay_yi_record","rh_ent_summa_basic_record","rh_ent_summa_loan_record","rh_ent_tax_arrear_rec_inf_record","rh_person_score_single_record","sw_bgdj_record","sw_jcaj_record","sw_jcxx_record","sw_lrxx_record","sw_lsxypj_record","sw_sbxx_record","sw_sbzzs_xgm_record","sw_sbzzs_ybr_record","sw_tzfxx_record","sw_wfwz_record","sw_zcfz_record","sw_zsxx_record","szr_bad_people_record","tc_perform_score_record","td_loan_assistance_score_record","tx_anti_fraud_vip_record","tx_ikun_anti_fraud_record","tx_query_anti_fraud_record","tx_score_fraud_eva_other_model_scores_record","tx_score_fraud_eva_risk_info_record","ty_mobile_online_status_record","volcengine_net_integrate_action_record","weifeng_basic_customer_information_record","weifeng_basic_input_invoice_statistics_record","weifeng_basic_sales_status","weifeng_basic_top20_las12m_cusname_taxid_businc_ratval_record","weifeng_basic_top20_las24m_cusname_taxid_businc_ratval_record","weifeng_basic_top20_las6m_cusname_taxid_businc_ratval_record","weifeng_basic_top20_las_12m_supname_taxid_businc_ratval_record","weifeng_basic_top20_las_24m_supname_taxid_businc_ratval_record","weifeng_basic_top20_las_3y_cusname_taxid_businc_ratval_record","weifeng_basic_top20_las_3y_supname_taxid_businc_ratval_record","weifeng_basic_top20_las_6m_supname_taxid_businc_ratval_record","weifeng_basic_top20_sup_name_tax_id_bus_inc_rat_record","weifeng_invoice_record","weifeng_tax_integration_hanhua_apply_record","weifeng_tax_integration_hanhua_commodity_record","weifeng_tax_integration_hanhua_downstream_record","weifeng_tax_integration_hanhua_invoice_record","weifeng_tax_integration_hanhua_main_record","weifeng_tax_integration_hanhua_taxlevy_record","weifeng_tax_integration_hanhua_trade_record","weifeng_tax_integration_hanhua_upstream_record","yl_card_comp_risk_eval_record","yl_card_fraud_risk_eval_record","yl_cert_if_id_comp_risk_eval_record","yl_cert_if_id_fraud_risk_eval_record","yl_common_person_auth_record","yl_fuyidai_module_record","yl_merchant_risk_eval_by_fr_record","yl_mobile_comp_risk_eval_record","yl_mobile_fraud_risk_eval_record","yl_open_account_4ele_record","yl_smart_person_auth_record","yl_smart_portrait98_record","yl_tqs_person_score_record","yl_uptq_0003_record","yl_uptq_0004_record","yzx_device_portrait_record","zgfy_dishonest_executor_org_record","zgfy_dishonest_executor_people_record","zgfy_limit_consume_executor_org_record","zgfy_limit_consume_executor_people_record","zgfy_litigation_info_org_administrative_record","zgfy_litigation_info_org_bankrupt_record","zgfy_litigation_info_org_cases_tree_administrative_record","zgfy_litigation_info_org_cases_tree_bankrupt_record","zgfy_litigation_info_org_cases_tree_civil_record","zgfy_litigation_info_org_cases_tree_criminal_record","zgfy_litigation_info_org_cases_tree_implement_record","zgfy_litigation_info_org_cases_tree_preservation_record","zgfy_litigation_info_org_civil_record","zgfy_litigation_info_org_count_record","zgfy_litigation_info_org_criminal_record","zgfy_litigation_info_org_implement_record","zgfy_litigation_info_org_preservation_record","zgfy_litigation_info_people_administrative_record","zgfy_litigation_info_people_bankrupt_record","zgfy_litigation_info_people_cases_tree_administrative_record","zgfy_litigation_info_people_cases_tree_bankrupt_record","zgfy_litigation_info_people_cases_tree_civil_record","zgfy_litigation_info_people_cases_tree_criminal_record","zgfy_litigation_info_people_cases_tree_implement_record","zgfy_litigation_info_people_cases_tree_preservation_record","zgfy_litigation_info_people_civil_record","zgfy_litigation_info_people_count_record","zgfy_litigation_info_people_criminal_record","zgfy_litigation_info_people_implement_record","zgfy_litigation_info_people_preservation_record","zq_mobile_empty_auth_record","zqpx_credit_info_record","zs_beneficial_owner_benficiary_record","zs_beneficial_owner_entinfo_record","zs_beneficial_owner_record","zs_ent_alter","zs_ent_basic","zs_ent_basic_list","zs_ent_breaklaw","zs_ent_case_baseinfo","zs_ent_entinv","zs_ent_exception_list","zs_ent_filiation","zs_ent_frinv","zs_ent_frposition","zs_ent_inspect","zs_ent_judicial_aid","zs_ent_judicial_aid_alter","zs_ent_judicial_aid_detail","zs_ent_liquidation","zs_ent_listed_comp_info","zs_ent_listed_info","zs_ent_listed_manager","zs_ent_listed_shareholder","zs_ent_mortgage_alt","zs_ent_mortgage_basic","zs_ent_mortgage_can","zs_ent_mortgage_ebt","zs_ent_mortgage_pawn","zs_ent_mortgage_per","zs_ent_mortgage_reg","zs_ent_person","zs_ent_pub_case_info","zs_ent_pub_case_upd_info","zs_ent_pub_inv_alter_info","zs_ent_pub_inv_info","zs_ent_pub_inv_upd_info","zs_ent_pub_ip_info","zs_ent_pub_ip_upd_info","zs_ent_pub_permit_info","zs_ent_pub_permit_upd_info","zs_ent_quick_cancel_basic","zs_ent_quick_cancel_dissent","zs_ent_shareholder","zs_ent_stock_pawn","zs_ent_stock_pawn_alt","zs_ent_stock_pawn_rev","zs_ent_year_report","zs_ent_year_report_alter","zs_ent_year_report_alter_stock","zs_ent_year_report_an_assets_info","zs_ent_year_report_forguarantee","zs_ent_year_report_forinv","zs_ent_year_report_paid_sub_capital","zs_ent_year_report_paid_up_capital","zs_ent_year_report_socsec","zs_ent_year_report_website_info","zs_shell_company_abnopt_record","zs_shell_company_anreport_record","zs_shell_company_backdoor_record","zs_shell_company_base_info_record","zs_shell_company_corpse1_record","zs_shell_company_diffmanage_record","zs_shell_company_fivedimensionscan_record","zs_shell_company_inv_info_record","zs_shell_company_noactualopt_record","zs_shell_company_person_info_record","zs_shell_company_puppet_record","zs_shell_company_relate_record","zs_shell_company_shellgang_record","zs_shell_company_suite_record"]
                            if table_name:
                            # if table_name  in extra_table:
                                table_list.append(table_name)
                                if 'bak_' not in table_name and '_bak' not in table_name:
                                    if hql_inf[:6] == 'CREATE':
                                        if hql_inf[:hql_inf.find(db_name) - 1].upper() != 'CREATE VIEW ':
                                            temp_file = os.path.join(temp_file_path,
                                                                     hqlName)
                                            with open(temp_file, mode='a', encoding='utf-8') as temp_file:
                                                hql_del = 'DROP TABLE IF EXISTS ' + db_name + "." + table_name + ";"
                                                hql_inf = hql_inf[
                                                          :hql_inf.find(db_name) - 1] + 'IF NOT EXISTS ' + hql_inf[
                                                                                                           hql_inf.find(
                                                                                                               db_name) - 1:] + ";"

                                                temp_file.write(hql_del.strip())
                                                temp_file.write('\n')
                                                temp_file.write(hql_inf.strip())
                                                temp_file.write('\n')
                                                temp_file.close()
                                                tb_num += 1
        logger.info(table_list)
        return flag,tb_num
    else:

        flag = -1
        return flag,tb_num,table_list
    # with zipfile.ZipFile(os.path.join(temp_file_path, "split.zip"), 'w') as zfile:
    #     for tempfile in os.listdir(temp_file_path):
    #         if tempfile.endswith('.hql'):
    #             print("拆分建表语句写入文件：{0}".format(tempfile))
    #             zfile.write(os.path.join(temp_file_path, tempfile), tempfile)
    #     zfile.close()
