from split.remote_file import Remote_Conn
from split.splitFile import splitFile
from split.fileEdit import filedel
import os,datetime

def run():
    conn = Remote_Conn()
    prex_filename = '*.zip'
    #删除服务器已存在的历史文件
    conn.loginRemoteAndExecCmd(host_ip=conn.host_ip, host_port=conn.host_port, host_username=conn.host_username,
                               host_password=conn.host_password, remote_path=remote_path
                               , prex_filename=prex_filename, flag='rm')
    # 遍历本地生成文件，并上传到指定服务器
    file = os.listdir('split/testfile/temp_file')
    file_num = 0  # 记录文件个数
    for filename in file:
        if filename.endswith('.zip'):
            file_num +=1
            abs_filename = os.path.join(os.path.dirname(__file__), 'split/testfile/temp_file/' + filename)
            # abs_filename = abs_filename.replace('\\','/')
            conn.putFileToRemote(hostftp_ip=conn.host_ip, host_port=conn.host_port, host_name=conn.host_username, host_passwd=conn.host_password,
                                 local_path=abs_filename, remote_path=os.path.join(conn.remote_root_path, filename))
            print("开始上传文件:{0}".format(filename))
    # 监测文件是否上传成功
    flag ,output = conn.checkRemoteFile(host_ip=conn.host_ip, host_port=conn.host_port, host_username=conn.host_username,
                                       host_password=conn.host_password ,remote_path=conn.remote_root_path)
    if flag == 0:
        print("本地文件数量为：{0}".format(file_num))
        if int(output) == file_num:  # 比较服务器上文件个数和本地生成文件个数是否一致
            print("文件上传成功")
        else:
            print("本地文件数和服务器文件数量不一致！！！")
    else:
        print("文件上传失败")

    # 登录服务器执行shell脚本,并记录日志到服务器
    conn.loginRemoteAndExecCmd(host_ip=conn.host_ip, host_port=conn.host_port, host_username=conn.host_username,
                               host_password=conn.host_password ,remote_path=remote_path
                               ,prex_filename=prex_filename,flag='check')

if __name__ == '__main__':
    agr_path = os.path.join(os.path.dirname(__file__), 'split/testfile')
    remote_path = '/home/etl/splitFileTest/testfile/'
    temp_file_path = os.path.join(agr_path, 'temp_file')
    temp_file_path = temp_file_path.replace('\\', '/')
    start = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
    print(start)
    print("============================================")
    print("开始执行文件拆分和上传任务")
    splitFile()
    run()
    filedel.delOldFile(temp_file_path) #删除本地文件
    print("执行执行文件拆分和上传结束")
    print("登录服务器（192.168.214.25）执行'cd /home/etl/splitFileTest/testfile/ ; tail -f log.out' 查看实时日志")
    print("============================================")
    end = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
    print(end)