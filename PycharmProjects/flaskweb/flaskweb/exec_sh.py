import datetime
import os
import subprocess
import pymysql


def exec_sh(id, file_name,tb_num):

    dir_name = file_name[file_name.find('create_') + 7:file_name.find('.hql')]
    # 要执行的命令
    #command = "sh /home/etl/mongqi/flaskweb/flaskweb/splitFile.sh " + dir_name + ' ' + str(tb_num) + " > ./_log/" + file_name + "_log.out 2>&1 "
    command = "sh /home/etl/mongqi/flaskweb/flaskweb/splitFile.sh " + dir_name + ' ' + str(tb_num)
    # 执行命令
    process = subprocess.Popen(command, shell=True, stdout=subprocess.PIPE, stderr=subprocess.PIPE)

    # 等待命令执行完成
    process.wait()
    process.kill()
    conn = pymysql.connect(
        host='10.1.48.203',
        port=3306,
        user='root',
        password='Jtv4NE1l',
        db='mongqi',
        charset='utf8'
    )
    cur = conn.cursor()
    agr_path = os.path.join(os.path.dirname(__file__), '_log')
    log_file = os.path.join(agr_path, file_name + "_log.out")
    update_time = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
    with open(log_file, 'r+', encoding='UTF-8') as fs:
        log_info = fs.read()
        if 'FAILED' in log_info or 'ERROR' in log_info:
            sql = "update mongqi.filelist set status=0,msg='hive报错异常，详情查看日志',update_time='{0}' where id={1} ".format(update_time,id)
            cur.execute(sql)
            conn.commit()
            conn.close()
        else:

            try:
                sql_status = "update mongqi.filelist set status=1,msg='',update_time='{0}' where id={1} ".format(update_time,id)
                cur.execute(sql_status)
                conn.commit()
                conn.close()
            except Exception as e:
                print(e)
                sql = "update mongqi.filelist set status=0,msg='%s' where id=%d " % (
                    str(e).replace("'", '"'), id)
                cur.execute(sql)
                conn.commit()
                conn.close()
    # #获取命令的输出和错误信息
    # output = process.stdout.read()
    # error = process.stderr.read()
    #
    # #将输出和错误信息解码为字符串
    # output = output.decode("utf-8")
    # error = error.decode("utf-8")
    #
    # #返回命令的输出和错误信息
    # result = {"output": output, "error": error}
    # print(result)