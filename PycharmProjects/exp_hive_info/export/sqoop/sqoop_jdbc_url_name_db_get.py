import os
import re
import shutil
import pandas as pd

def list_files_and_folders(directory):
    results = []
    for root, dirs, files in os.walk(directory):
        for file_name in files:
            full_file_path = os.path.join(root, file_name)
            results.append(full_file_path)
    return results
def sum_files(directory):
    file_count = 0
    for root, dirs, files in os.walk(directory):
        file_count += len(files)
    return file_count

def contains_ipv4(text):
    # 定义 IPv4 正则表达式
    ipv4_pattern = r'\b(?:[0-9]{1,3}\.){3}[0-9]{1,3}\b'
    # 查找所有匹配项
    matches = re.findall(ipv4_pattern, text)
    # 进一步验证每个找到的 IP 是否合法（确保每段都在 0-255 之间）
    valid_ips = []
    for ip in matches:
        parts = [int(part) for part in ip.split('.')]
        if all(0 <= part <= 255 for part in parts):
            valid_ips.append(ip)
    return len(valid_ips) > 0, valid_ips

def read_file_content(file_path):
    try:
        with open(file_path, 'r', encoding='utf-8') as file:
            content = file.read()
            return content
    except Exception as e:
        print(f"Error reading file {file_path}: {e}")
        return None
def create_text_files( path,content):
        file_path = path
        try:
            with open(file_path, 'w') as file:
                file.write(content)
        except Exception as e:
            print(f"eroor: {e}")


def extract_host_and_path_regex(url):
    """
    使用正则表达式从给定的 JDBC URL 中提取主机名和路径部分。
    :param url: 原始数据库连接字符串
    :return: 提取的主机名和路径部分
    """
    if 'jdbc:mysql:'in url:
        pattern = rf'(?<=//)([^?]+)'
    if 'jdbc:oracle:' in url:
        pattern = r'@([^/]+/.+)'
    match = re.search(pattern, url)
    if match:
        return match.group(1)
    else:
        raise ValueError("The provided URL does not match the expected pattern.")
def replace_jdbc(sqoop_path,sc_jdbc_url,sc_jdbc_password,uat_jdbc_password,uat_jdbc_url):
                password_ts = {'Findb123!','Loandb123!','frontdb123!','6KHR)xe]Ie5)yDZcDssa)3{smhn(enIy'}
                if os.path.isfile(sqoop_path):
                    try:
                        jdbc_url_new = extract_host_and_path_regex(sc_jdbc_url)
                        print(f"Extracted Part: {jdbc_url_new}")
                    except ValueError as e:
                        print(e)
                    content = read_file_content(sqoop_path)
                    if sc_jdbc_url in content:
                        content = content.replace(jdbc_url_new, uat_jdbc_url)
                        if uat_jdbc_password.strip().lower()  in 'password'.lower() :
                            new_path = str(sqoop_path).replace('sqoops_sh', 'sqoop_uat')
                            os.makedirs(os.path.dirname(new_path), exist_ok=True)
                        else:
                            content = content.replace(sc_jdbc_password.strip(), uat_jdbc_password.strip())
                            if uat_jdbc_url in content:
                                new_path = str(sqoop_path).replace('sqoops_sh', 'sqoop_uat')
                                os.makedirs(os.path.dirname(new_path), exist_ok=True)
                            else:
                                print(sqoop_path,"未修改成功！")
                        for password in password_ts:
                            if password in content:
                                if '3306' in content or '5000' in content:
                                    content = content.replace(password,'dpro')
                                if '15065' in content:
                                    content = content.replace(password, 'Dpro1!@#')
                                if '1521' in content:
                                    content = content.replace(password, 'dwro')

                        create_text_files(new_path, content)

def formatted_output(sqoop_path):
    formatted_output = []
    password = ''
    for path in sqoop_path:
        path.replace('\\','/')
        if os.path.isfile(path):
            file_name = os.path.basename(path)
            content = read_file_content(path)
            pattern = r'--connect\s+(jdbc:[^ ]+)'
            match = re.search(pattern, content)
            if match:
                url = match.group(1)
            match_password = re.search(r'--password (\S+)', content)
            if match_password:
                password = match_password.group(1)
            match_password_file = re.search(r'--password-file (\S+)', content)
            if match_password_file:
                password = match_password_file.group(1)
            if 'jdbc:mysql:' in content:
                match_dir = re.search(r'--target-dir (\S+)', content)
                if match:
                    target_dir = match_dir.group(1)

                #db_f = target_dir.replace('/dw/dv/stage/', '').split('/')[0]
                #db_name = target_dir.replace('/dw/dv/stage/', '').split('/')[1]
                # 性能测试
                db_f = target_dir.replace('/dw/dv/test/stage/', '').split('/')[0]
                db_name = target_dir.replace('/dw/dv/test/stage/', '').split('/')[1]
            elif 'jdbc:oracle:thin:' in content:
                if 'sqoop_sym_fm_document_type.sh' in file_name:
                    match = re.search(r'FROM\s+(\w+\.\w+)', content)
                    if match:
                        table_name = match.group(1)
                        db_name = table_name.split(".")[0]
                elif '--query' in content or "--columns" in content:
                    match = re.search(r'--target-dir (\S+)', content)
                    if match:
                        target_dir = match.group(1)
                        #db_f = target_dir.replace('/dw/dv/stage/','').split('/')[0]
                        #db_name = target_dir.replace('/dw/dv/stage/','').split('/')[1]
                        # 性能测试
                        db_f = target_dir.replace('/dw/dv/test/stage/','').split('/')[0]
                        db_name = target_dir.replace('/dw/dv/test/stage/','').split('/')[1]
            formatted_output.append([db_f,db_name,url,path,password])
    return formatted_output

def write_to_existing_excel(data_to_write, output_file):
    df = pd.DataFrame(data_to_write)
    df.to_excel(output_file,index= False)

def main():
    directory = 'E:/tools/doris/sqoops_sh/sqoop/0'
    output_file = 'E:/tools/doris/sqoops_sh/sqoop_db_out.xlsx'
    file_path = 'E:/tools/doris/sqoops_sh/sqoop_db_password.xlsx'
    sqoop_out = 'E:/tools/doris/sqoops_uat/sqoop/0'
    formatted_com_out = []
    files_and_dirs = list_files_and_folders(directory)
    formatted_outputs = formatted_output(files_and_dirs)
    df = pd.read_excel(file_path)
    for scirpt in formatted_outputs:
        for index, row in df.iterrows():
            replace_db_nme = row[0]
            sc_jdbc_url = row[1]
            sc_jdbc_password = row[2]
            uat_jdbc_url = row[3]
            uat_jdbc_password = row[4]
            if str(uat_jdbc_url).lower()not in 'jdbc':
                if str(replace_db_nme).lower() in str(scirpt[1]).lower() :
                    replace_jdbc(scirpt[3],str(sc_jdbc_url),str(sc_jdbc_password),str(uat_jdbc_password),str(uat_jdbc_url))
    files_and_dirs = list_files_and_folders(sqoop_out)
    print('uat_0:',files_and_dirs)
    formatted_outputs = formatted_output(files_and_dirs)
    for item in formatted_outputs:
        exists=contains_ipv4(item[2])
        if 'com' in item[2] or exists[0] == True  :
            formatted_com_out.append(item)
    write_to_existing_excel(formatted_com_out,output_file)
    files = sum_files(directory)
    print(f"文件个数为： {files}")
    files1 = sum_files('E:/tools/doris/sqoops_sh/sqoop/0')
    files2 = sum_files('E:/tools/doris/sqoop_uat/sqoop/0')
    print(f"文件个数为： {files1}")
    print(f"文件个数为： {files2}")

if __name__ == "__main__":
    main()
