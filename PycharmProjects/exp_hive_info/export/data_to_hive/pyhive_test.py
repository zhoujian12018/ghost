# -*- coding:utf8 -*-
import sys, os
from io import StringIO

from numpy import unicode
from pyhive import  hive
from datetime import datetime
import pandas as pd

conn = hive.Connection(host='',port=10000,username='etl',database='default')
cursor = conn.cursor()
#
# filepath = 'cr_302549061873213440_20230627_1.hql'
# etl_date = '2024-07-18'
# sqls = []
# with open(filepath,'r',encoding='utf-8') as f:
#     content = f.read()
#
# sqls = content.replace('${etl_date}',etl_date).split(';')
# for sql in sqls:
#     cursor.execute(sql)


# now = datetime.now().strftime('%Y%m%d,%H%M%S')
#
# tempfile = filepath + '.temp' + now
# with open(tempfile,'w') as fw:
#     fw.write(content.replace('${hivevar:load_dat}',etl_date))
# beeline = "beenline -u jdbc:hive2://192.168.214.59:10000 -f " + tempfile
# os.system(beeline)
# os.remove(tempfile)
import subprocess
# 读取hive表
def get_info():
    sql = "select * from cdp.cr_302549061873213440_20230627_1"
    cmd = 'hive -e"""' + sql.replace('"',"\'") + ' -hiveconf mapreduce.job.queuename=xxxxx"""'
    p = subprocess.Popen(cmd, shell=True, stdout=subprocess.PIPE)
    (out,err) = p.communicate()
    if out != "":
        output = bytes.decode(out)
    return output.splitlines()
