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

def read_file_content(file_path):
    # 读取文件内容
    try:
        with open(file_path, 'r', encoding='utf-8') as file:
            content = file.read()
            return content
    except Exception as e:
        print(f"Error reading file {file_path}: {e}")
        return None
def replace_jdbc(sqoop_path,file_path,db_names):
        #print(sqoop_path,file_path,db_names)
        if os.path.isfile(sqoop_path):
            df = pd.read_excel(file_path)
            for index, row in df.iterrows():
                db_nme = row[0]
                sc_jdbc_url = row[1]
                uat_jdbc_url = row[2]
                if str(db_nme).lower() in str(db_names).lower():
                    content = read_file_content(sqoop_path)
                    print(content)
                    content_new = content.replace(str(sc_jdbc_url), str(uat_jdbc_url))
                    print(content_new)
                    new_path = str(sqoop_path).replace('sqoops_sh','sqoop_uat')
                    os.makedirs(os.path.dirname(new_path), exist_ok=True)
                    create_text_files(new_path, content_new)
                    #shutil.copy2(sqoop_path,new_path)
def formatted_output(sqoop_path):
    formatted_output = []
    for path in sqoop_path:
        if os.path.isfile(path):
            file_name = os.path.basename(path)
            content = read_file_content(path)
            if 'jdbc:mysql:' in content:
                pattern = r'--connect\s+(jdbc:[^ ]+)'
                match = re.search(pattern, content)
                if match:
                    url = match.group(1)
                # file_name = file_name.replace('sqoop_', '').replace('.sh', '')
                # first_underscore_index = file_name.find('_') + 1
                # db_name = file_name[:first_underscore_index]
                # table_name = file_name[first_underscore_index:]
                # db_name = str(db_name).replace('_', '')
                match_dir = re.search(r'--target-dir (\S+)', content)
                if match:
                    target_dir = match_dir.group(1)
                db_f = target_dir.replace('/dw/dv/stage/', '').split('/')[0]
                db_name = target_dir.replace('/dw/dv/stage/', '').split('/')[1]
                formatted_output.append([ db_f,db_name, url,path])
            elif 'jdbc:oracle:thin:' in content:
                pattern_url = r'--connect\s+(jdbc:[^ ]+)'
                match = re.search(pattern_url, content)
                if match:
                    url = match.group(1)
                if 'sqoop_sym_fm_document_type.sh' in file_name:
                    match = re.search(r'FROM\s+(\w+\.\w+)', content)
                    if match:
                        table_name = match.group(1)
                        db_name = table_name.split(".")[0]
                elif '--query' in content or "--columns" in content:
                    match = re.search(r'--target-dir (\S+)', content)
                    if match:
                        target_dir = match.group(1)
                        db_f = target_dir.replace('/dw/dv/stage/','').split('/')[0]
                        db_name = target_dir.replace('/dw/dv/stage/','').split('/')[1]
                        #print(db_f,db_name_out)
                formatted_output.append([db_f,db_name, url,path])
    return formatted_output
def write_to_existing_excel(data_to_write, output_file):
    df = pd.DataFrame(data_to_write)
    df.to_excel(output_file,index= False)
def main():
    directory = 'E:/tools/doris/sqoops_sh/sqoop'
    output_file = 'E:/tools/doris/sqoops_sh/sqoop_db_out3.xlsx'
    file_path = 'E:/tools/doris/sqoops_sh/12234.xlsx'
    formatted_com_out = []
    files_and_dirs = list_files_and_folders(directory)
    formatted_outputs = formatted_output(files_and_dirs)
    for db_name in formatted_outputs:
        replace_jdbc(db_name[3],file_path,db_name[1])
    for item in formatted_outputs:
        exists=contains_ipv4(item[2])
        if 'com' in item[2] or exists[0] == True  :
            formatted_com_out.append(item)
    write_to_existing_excel(formatted_com_out,output_file)
    files = sum_files(directory)
    print(f"文件个数为： {files}")
if __name__ == "__main__":
    main()
