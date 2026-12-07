import os, time
import zipfile
from split.fileEdit import filedel


def splitFile(hqlName):
    flag = 1
    agr_path = os.path.join(os.path.dirname(__file__), 'testfile')
    agr_path = agr_path.replace('\\', '/')
    temp_file_path = os.path.join(agr_path, hqlName[hqlName.find('create_') + 7:hqlName.find('.hql')])
    temp_file_path = temp_file_path.replace('\\', '/')
    print(temp_file_path)
    if os.path.exists(temp_file_path):
        filedel.delOldFile(temp_file_path)
    else:
        os.mkdir(temp_file_path)

    if hqlName in os.listdir(agr_path):
        for f in os.listdir(agr_path):

            if f == hqlName:  # 只执行指定hql文件
                print("被拆分的文件是:{0}".format(f))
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
                            extra_table = ["stage_metadata_oracle_col_comments", "stage_metadata_oracle_columns",
                                           "stage_metadata_oracle_cons_columns", "stage_metadata_oracle_constraints",
                                           "stage_metadata_oracle_databases", "stage_metadata_oracle_ind_columns",
                                           "stage_metadata_oracle_indexes", "stage_metadata_oracle_tab_comments",
                                           "stage_metadata_oracle_tables", "stage_metadata_oracle_views",
                                           "stage_metadata_mysql_columns", "stage_metadata_mysql_databases",
                                           "stage_metadata_mysql_key_column_usage", "stage_metadata_mysql_statistics",
                                           "stage_metadata_mysql_tables", "sat_metadata_hive_columns_new",
                                           "sat_metadata_hive_databases_new", "sat_metadata_hive_partition_keys_new",
                                           "sat_metadata_hive_sds_new", "sat_metadata_hive_table_params_new",
                                           "sat_metadata_hive_tables_new", "sat_metadata_mysql_columns_new",
                                           "sat_metadata_mysql_databases_new", "sat_metadata_mysql_key_column_usage_new",
                                           "sat_metadata_mysql_statistics_new", "sat_metadata_mysql_tables_new",
                                           "sat_metadata_oracle_col_comments_new", "sat_metadata_oracle_columns_new",
                                           "sat_metadata_oracle_cons_columns_new", "sat_metadata_oracle_constraints_new",
                                           "sat_metadata_oracle_databases_new", "sat_metadata_oracle_ind_columns_new",
                                           "sat_metadata_oracle_indexes_new", "sat_metadata_oracle_tab_comments_new",
                                           "sat_metadata_oracle_tables_new", "sat_metadata_oracle_views_new",
                                           "sat_metadata_metadata_column_new", "sat_metadata_metadata_index_new",
                                           "sat_metadata_metadata_instance_new", "sat_metadata_metadata_table_new",
                                           "sat_metadata_tb_columns_new", "sat_metadata_tb_instance_new",
                                           "sat_metadata_tb_tables_new", "stage_metadata_metadata_column",
                                           "stage_metadata_metadata_index", "stage_metadata_metadata_table",
                                           "stage_metadata_metadata_instance", "stage_metadata_hive_partition_keys",
                                           "stage_metadata_hive_tables", "stage_metadata_hive_columns",
                                           "stage_metadata_hive_databases", "stage_metadata_hive_sds",
                                           "stage_metadata_hive_table_params"]
                            if table_name not in extra_table:
                                if 'bak_' not in table_name and '_bak' not in table_name:
                                    if hql_inf[:6] == 'CREATE':
                                        if hql_inf[:hql_inf.find(db_name)-1].upper() != 'CREATE VIEW ':
                                            temp_file = os.path.join(temp_file_path,
                                                                     db_name + '_' + table_name.strip() + '.hql')
                                            with open(temp_file, mode='w', encoding='utf-8') as temp_file:
                                                hql_del = 'DROP TABLE IF EXISTS ' + db_name + "." + table_name + ";"
                                                hql_inf = hql_inf[:hql_inf.find(db_name) - 1] + 'IF NOT EXISTS ' + hql_inf[
                                                                                                                   hql_inf.find(
                                                                                                                       db_name) - 1:]

                                                temp_file.write(hql_del.strip())
                                                temp_file.write('\n')
                                                temp_file.write(hql_inf.strip())
                                                temp_file.close()
        return flag
    else:

        flag = -1
        return flag
    # with zipfile.ZipFile(os.path.join(temp_file_path, "split.zip"), 'w') as zfile:
    #     for tempfile in os.listdir(temp_file_path):
    #         if tempfile.endswith('.hql'):
    #             print("拆分建表语句写入文件：{0}".format(tempfile))
    #             zfile.write(os.path.join(temp_file_path, tempfile), tempfile)
    #     zfile.close()
splitFile('create_dv.hql')
