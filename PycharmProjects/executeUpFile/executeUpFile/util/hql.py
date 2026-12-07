#! /usr/bin/env python
#coding=utf-8
import os
import time
import shutil
from pyhdfs import HdfsClient

#获取本地文件
def local_file_sql(init_out):
    local_file =[]
    local_path ={}
    for root, dirs, files in os.walk(init_out["agr_path"]):
        for f in files:
            if f.endswith(".sql"):
                print(f +"sql文件，不符合规范！")
            if f.endswith(".hql"):   #只检查.hql文
                local_files = os.path.join(root,f)
#
#获取指定文件下的路径及文件
def local_filename_sql(init_out,file_name):
    for root, dirs, files in os.walk(init_out["agr_path"]+'/'+file_name):
        for f in files:
            if f.endswith(".sql"):
                print(f +"sql文件，不符合规范！")
            if f.endswith(".hql"):   #只检查.hql文
                local_file = os.path.join(root,f)
                return local_file,root,f
#上传覆盖hql脚本
def upload_hql(local_file,root,init_out):
    file_exists = False
    if 'hql' in local_file:
        new_local_file = local_file.replace('/hql', '/sql')
        local_path = root.replace('/hql', '/sql')
        remote_path = local_path[local_path.rfind('/sql'):].splitlines()[0]
        remote_file = new_local_file[new_local_file.rfind('/sql'):].splitlines()[0]
    if 'sql' in local_file:
        #remote_path = root[root.rfind('/sql'):].splitlines()[0]
        #remote_file = local_file[local_file.rfind('/sql'):].splitlines()[0]
        remote_path = root[root.rfind('\sql'):].splitlines()[0] # win
        remote_file = local_file[local_file.rfind('\sql'):].splitlines()[0] # win
        remote_path = init_out["initpath"] + remote_path
        remote_file = init_out["initpath"] + remote_file
        print(remote_file)
    if len(remote_file) != 0 and len(remote_path) !=0 :
        print("--------开始上传HQL脚本-----")
        client = HdfsClient(hosts=init_out["hdfs_url"], user_name=init_out["user"])
        while not file_exists:
            if (client.exists(remote_path)) == False:
                client.mkdirs(remote_path)
            else:
                if client.exists(remote_file) == False:
                    client.copy_from_local(local_file, remote_file)
                    print(remote_file + "：-----文件上传成功！")
                else:
                    client.delete(remote_file)
                    print(remote_file + "：----原文件已存在,需删除更新！")
            if client.exists(remote_file) == True:
                file_exists = True
            else:
                file_exists = False
        print("--------完成上传HQL脚本-----")
    return file_exists
#执行hql脚本
def execute_hive_hql(local_file):
        print(local_file)
        hive_cmd ="hive -f " + local_file
        print(hive_cmd)
        os.system(hive_cmd)
        time.sleep(3)
def execute_rm_hql_file(agr_path):
        shutil.rmtree(agr_path)
        os.mkdir(agr_path)
