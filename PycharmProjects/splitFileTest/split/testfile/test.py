import os,time
import zipfile
from split.fileEdit import filedel
def splitFile():
    with open('kylindb_create_table_20211214.hql',mode='r',encoding='utf-8') as f:
        parm = []
        for line in f:
            str = line.split(' ')
            # print(str)
            parm.extend(str)
        print(parm)
splitFile()