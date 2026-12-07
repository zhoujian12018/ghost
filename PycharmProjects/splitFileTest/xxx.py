import os,time
import zipfile
from split.fileEdit import filedel
def splitFile():
    agr_path =os.path.join(os.path.dirname(__file__), 'testfile')
    agr_path = agr_path.replace('\\', '/')
    temp_file_path = os.path.join(agr_path, 'temp_file')
    temp_file_path = temp_file_path.replace('\\', '/')
    filedel.delOldFile(temp_file_path)
    for f in os.listdir(agr_path):
        if f.endswith(".hql"):  # 只执行hql文件
            local_file = os.path.join(agr_path, f)
            local_file = local_file.replace('\\','/')
            db_name = f[:f.find('_create')]
            with open(local_file, 'r+', encoding='UTF-8') as fs:
                str = fs.read()
                hql_info = str.split(';\n')
                if '\n' in hql_info:
                    hql_info.remove('\n')
                for hql in hql_info:
                    if len(hql)>10:
                        hql_inf  = hql.replace(r';',' ')
                        table_name = hql_inf[hql_inf.find('.')+1:hql_inf.find('(')]
                        if hql_inf[:6] == 'create':
                            if hql_inf[:hql_inf.find(db_name)] != 'create view ':
                                temp_file =os.path.join(temp_file_path,db_name + '_' + table_name.strip() + '.hql')
                                with open(temp_file,mode='w',encoding='utf-8') as temp_file:
                                    hql_inf = hql_inf[:hql_inf.find(db_name)] + 'IF NOT EXISTS ' + hql_inf[hql_inf.find(db_name):]
                                    temp_file.write(hql_inf.strip())
                                    temp_file.close()

    for tempfile in os.listdir(temp_file_path):
        if tempfile.endswith('.hql'):
            hive_cmd = "hive -f " + os.path.join(temp_file_path, tempfile)
            os.system(hive_cmd)
        print("--------完成建表脚本执行-----" + tempfile)
splitFile()
