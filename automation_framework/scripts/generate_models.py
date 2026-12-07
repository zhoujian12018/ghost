"""
数据库模型生成脚本
使用 sqlacodegen 从现有数据库生成 SQLAlchemy 模型代码
"""

import subprocess
import sys
import os

# 数据库配置
DB_CONFIG = {
    'drivername': 'mysql',  # 或 postgresql, mssql, oracle 等
    'username': 'root',
    'password': 'Jtv4NE1l',
    'host': '10.1.48.203',
    'port': 3306,
    'database': 'fmrealtimedb'
}

# 输出文件路径
OUTPUT_FILE = 'automation_framework/models/db_models.py'

def build_connection_string(config):
    """构建数据库连接字符串"""
    drivername = config['drivername']
    username = config['username']
    password = config['password']
    host = config['host']
    port = config['port']
    database = config['database']
    
    return f"{drivername}://{username}:{password}@{host}:{port}/{database}"

def generate_models():
    """生成数据库模型"""
    connection_string = build_connection_string(DB_CONFIG)
    output_file = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), OUTPUT_FILE)
    
    # 确保输出目录存在
    os.makedirs(os.path.dirname(output_file), exist_ok=True)
    
    command = [
        sys.executable, '-m', 'sqlacodegen',
        connection_string,
        f'--outfile={output_file}'
    ]
    
    print(f"执行命令: {' '.join(command)}")
    
    try:
        result = subprocess.run(command, check=True, capture_output=True, text=True)
        print("模型生成成功！")
        print(result.stdout)
    except subprocess.CalledProcessError as e:
        print(f"模型生成失败: {e.stderr}")
        sys.exit(1)

if __name__ == '__main__':
    generate_models()