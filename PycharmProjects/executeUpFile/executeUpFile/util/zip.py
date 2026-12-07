#! /usr/bin/env python
#coding=utf-8
import os
import zipfile
#解压ZiP文件
def zip_file_all (init_out,vsion_no):
    #判断目录是否为空
    if  os.listdir(init_out["agr_path"]):
        file_list = os.listdir(init_out["agr_path"])
        for file_name in file_list:
            if os.path.splitext(file_name)[0][:-4] in vsion_no:
                if os.path.splitext(file_name)[1] == '.zip':
                    file_zip = zipfile.ZipFile(init_out["agr_path"]+'/'+file_name, 'r')
                    for file in file_zip.namelist():
                        file_zip.extract(file, init_out["agr_path"])
                    file_zip.close()
                    os.remove(init_out["agr_path"]+'/'+file_name)
                else:
                    print("版本文件已存在，无需解压！")
            else:
                print('需要解压的版本不存在！')
        return True
    else:
        return False
