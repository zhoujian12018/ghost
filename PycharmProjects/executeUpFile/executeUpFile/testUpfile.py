#! /usr/bin/env python
#coding=utf-8
import os
#import sys
#sys.path.append(os.path.abspath('./util/'))
#import config as config
#import zip as zip
#import hql as hql
#import check_specification as cs
import executeUpFile.util.config as config
import executeUpFile.util.zip as zip
import executeUpFile.util.hql as hql
import executeUpFile.util.check_specification as cs
import executeUpFile.util.copy_files as cpf
import flask,json
from flask import request

server = flask.Flask(__name__)
#执行检测上传
#执行主流程
@server.route('/exehql',methods=['post','get'])
def execute_up_frile():
    file_exists = False
    vsion_no = request.json.get('no')
    init_out = config.read_init_config()
    vsion_no_path = init_out["agr_path"] + '/' + vsion_no
    if not os.path.isdir(vsion_no_path):
        resu = {'code': 10003, 'message': '待检测目录为空！'}
        return json.dumps(resu, ensure_ascii=False)
    else:
        for root, dirs, files in os.walk(vsion_no_path):

            for f in files:
                if f.endswith(".sql"):
                    print(f + "sql文件，不符合规范！")
                if f.endswith(".hql"):  # 只检查.hql文
                    #开始执行检测hql
                    local_file = os.path.join(root, f)
                    check_file = cs.check_specification(local_file,f,init_out)
                    if check_file == True:
                        if 'init' in local_file and 'create' in local_file:
                            print("--------开始执行建表脚本-----" +f)
                            hql.execute_hive_hql(local_file)
                            print("--------完成建表脚本执行-----" + f)
                        file_exists= hql.upload_hql(local_file,root,init_out)
        if file_exists == True:
            cpf.deleteFiles(vsion_no)
        resu = {'code': 200, 'message': 'hql上传提交成功'}
        return json.dumps(resu, ensure_ascii=False)
#启动程序
@server.route('/exezip',methods=['post','get'])
def main_file():
    vsion_date = request.json.get('date')
    vsion_no = request.json.get('no')
    if vsion_date:
        #初始化配置文件
        init_out =config.read_init_config()
        #解压zip文件
        ok =  zip.zip_file_all(init_out,vsion_no)
        if ok == True:
            oldpath = os.path.abspath('./zipfile/')+vsion_no
            newpath = os.path.abspath('./vsionfile/')+vsion_date+'/'+vsion_no
            if os.path.exists(newpath) == False:
                os.makedirs(newpath)
                cpf.copyFiles(oldpath, newpath) #win
            else:
                cpf.copyFiles(oldpath, newpath)#win
            resu = {'code':200,'message':'解压完成,并移动至上线目录'}
            return json.dumps(resu,ensure_ascii=False)
        else:
            resu = {'code':10002,'message':'解压失败，请检查压缩文件'}
            return json.dumps(resu,ensure_ascii=False)
    else:
        resu = {'code': 10001, 'message': '参数不能为空!'}
        return json.dumps(resu, ensure_ascii=False)
if __name__ == "__main__":
    server.run(debug=True,port=9999,host='0.0.0.0')
    #main_file()
    #execute_up_frile()
    #vsion_no ='bigdata_yjq_extinfo_dy_jiguang_jmm_factors_f_20211207_build1'
    #init_out = config.read_init_config()
    # 解压zip文件
    #ok = zip.zip_file_all(init_out, vsion_no)
    #print(ok)