import subprocess

import pymysql


def exec_sh(id):
    # 要执行的命令
    command = "sh /home/etl/mongqi/truncate_table/splitFile.sh > ./log.out 2>&1 &"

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
    try:
        sql_status = "update mongqi.filelist set status=1,msg='' where id={0} ".format(id)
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
    # 获取命令的输出和错误信息
    output = process.stdout.read()
    error = process.stderr.read()

    # 将输出和错误信息解码为字符串
    output = output.decode("utf-8")
    error = error.decode("utf-8")

    # 返回命令的输出和错误信息
    result = {"output": output, "error": error}
    print(result)
