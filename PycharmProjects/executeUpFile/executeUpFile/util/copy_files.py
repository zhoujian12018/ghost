#! /usr/bin/env python
#coding=utf-8
import os
import time
import shutil
copyFileCounts =0
def copyFiles(sourceDir, targetDir):
    global copyFileCounts
    print (u"%s 当前处理文件夹%s已处理%s 个文件" %(time.strftime('%Y-%m-%d %H:%M:%S',time.localtime(time.time())), sourceDir,copyFileCounts))
    for f in os.listdir(sourceDir):
        sourceF = os.path.join(sourceDir, f)
        targetF = os.path.join(targetDir, f)
        if os.path.isfile(sourceF):
            #创建目录
            if not os.path.exists(targetDir):
                os.makedirs(targetDir)
                copyFileCounts += 1
            #文件不存在，或者存在但是大小不同，覆盖
            if not os.path.exists(targetF) or (os.path.exists(targetF) and (os.path.getsize(targetF) != os.path.getsize(sourceF))):
                #2进制文件
                open(targetF, "wb").write(open(sourceF, "rb").read())
                print (u"%s %s 复制完毕" %(time.strftime('%Y-%m-%d %H:%M:%S',time.localtime(time.time())), targetF))
            else:
                print (u"%s %s 已存在，不重复复制" %(time.strftime('%Y-%m-%d %H:%M:%S',time.localtime(time.time())), targetF))
        if os.path.isdir(sourceF):
            copyFiles(sourceF, targetF)
#
def deleteFiles(delvVsionDir):
    deldir = os.path.abspath('./zipfile/'+delvVsionDir)
    if os.path.exists(deldir):
        del_list = os.listdir(deldir)
        for f in del_list:
            file_path = os.path.join(deldir, f)
            if os.path.isfile(file_path):
                os.remove(file_path)
            elif os.path.isdir(file_path):
                shutil.rmtree(file_path)
        if not os.listdir(deldir):
            os.rmdir(deldir)
    else:
        print("版本路径不存在！")

#if __name__ == "__main__":
    #delvVsionDir= 'bigdata_wyl_edw_cust_corp_info_20211207_build3'
    #deleteFiles(delvVsionDir)