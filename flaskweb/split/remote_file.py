# coding: UTF-8
import subprocess
import paramiko
import os,time

class Remote_Conn():
    def __init__(self):
        # 服务器信息
        self.host_ip = '192.168.214.25'
        self.host_username = 'etl'
        self.host_password = 'etl'
        self.remote_root_path = r'/home/etl/splitFileTest/testfile/temp_file/'
        self.host_port = 22
        self.basepath = os.path.dirname(os.path.abspath(__file__))

    # 上传待解析的文件到指定目录(/home/iotest/ck)
    def putFileToRemote(self, hostftp_ip, host_port, host_name, host_passwd, local_path, remote_path):
        flag = 0
        t = paramiko.Transport(hostftp_ip,host_port)
        try:
            t.connect(username=host_name, password=host_passwd)
        except Exception as e:
            print('error: %s connection time' % str(e))
            flag = -1
            return flag
        sftp = paramiko.SFTPClient.from_transport(t)
        sftp.put(local_path, remote_path)
        sftp.close()
        return flag


    # 检测文件是否上传成功
    def checkRemoteFile(self,host_ip, host_port, host_username, host_password, remote_path):
        flag = 0
        cmd = 'cd ' + remote_path + ';' + 'ls | grep zip | wc -l'
        ssh = paramiko.SSHClient()
        ssh.set_missing_host_key_policy(paramiko.AutoAddPolicy())
        ssh.connect(host_ip, host_port, host_username, host_password)
        stdin, stdout, stderr = ssh.exec_command(cmd)
        str_recv = stdout.readlines()
        output = str_recv[0]
        output = output[:-1]  #服务器文件实际个数
        print("服务器检测存在的文件个数为:{0}".format(output))
        if output == '0':
            flag = -1
        return flag,output

    #登录服务器执行脚本
    def loginRemoteAndExecCmd(self, host_ip, host_port, host_username, host_password, remote_path,prex_filename,flag):
        ssh = paramiko.SSHClient()
        ssh.set_missing_host_key_policy(paramiko.AutoAddPolicy())  # 加上这句话不用担心选yes的问题，会自动选上（用ssh连接远程主机时，第一次连接时会提示是否继续进行远程连接，选择yes）
        ssh.connect(host_ip, host_port, host_username, host_password)
        if flag.lower() == 'check':
            print("切换目录到服务器文件存放目录")
            ssh.exec_command('cd ' + remote_path + '\n')
            print("执行脚本")
            ssh.exec_command('sh'+ ' ' + remote_path + 'splitFile.sh ' + '>' + remote_path + 'log.out 2>&1'+ '\n')
        elif flag.lower() == 'rm':
            ssh.exec_command('rm -rf' + ' '+remote_path + '/temp_file/' + '*'  + '\n')
        ssh.close()



    # ##登录服务器执行脚本
    # def loginRemoteAndExecHiveCmd(self, host_ip, host_port, host_username, host_password, remote_path,prex_filename,flag):
    #     ssh = paramiko.SSHClient()
    #     ssh.set_missing_host_key_policy(paramiko.AutoAddPolicy())  # 加上这句话不用担心选yes的问题，会自动选上（用ssh连接远程主机时，第一次连接时会提示是否继续进行远程连接，选择yes）
    #     ssh.connect(host_ip, host_port, host_username, host_password)
    #     if flag.lower() == 'hive':
    #         print("切换用户到root")
    #         ssh.exec_command('su - hdfs' + '\n')
    #         time.sleep(2)
    #         ssh.exec_command('su - hdfs' + '\n')
    #
    #         print("执行脚本")

