"""
微信群自动接龙项目结构
"""
import os

PROJECT_STRUCTURE = {
    "wechat_dragon": {
        "__init__.py": "# 包初始化文件",
        "config": {
            "__init__.py": "",
            "settings.py": "# 配置文件",
            "constants.py": "# 常量定义"
        },
        "wechat": {
            "__init__.py": "",
            "wechat_controller.py": "# 微信自动化控制模块",
            "message_handler.py": "# 消息处理模块"
        },
        "dragon": {
            "__init__.py": "",
            "dragon_parser.py": "# 接龙内容解析器",
            "dragon_manager.py": "# 接龙管理器"
        },
        "database": {
            "__init__.py": "",
            "models.py": "# 数据模型",
            "db_handler.py": "# 数据库操作"
        },
        "utils": {
            "__init__.py": "",
            "logger.py": "# 日志工具",
            "helpers.py": "# 辅助函数"
        },
        "main.py": "# 主程序入口"
    }
}

def create_project_structure():
    """创建项目目录结构"""
    base_path = "C:/Users/zhoujianren/PycharmProjects/exp_hive_info/wechat_dragon"
    
    for path, content in PROJECT_STRUCTURE.items():
        if isinstance(content, dict):
            # 创建目录
            dir_path = os.path.join(base_path, path)
            os.makedirs(dir_path, exist_ok=True)
            # 创建子文件和目录
            for sub_path, sub_content in content.items():
                if sub_path.endswith('.py'):
                    file_path = os.path.join(dir_path, sub_path)
                    with open(file_path, 'w', encoding='utf-8') as f:
                        f.write(sub_content if isinstance(sub_content, str) else "# 空文件")
        else:
            # 创建文件
            file_path = os.path.join(base_path, path)
            with open(file_path, 'w', encoding='utf-8') as f:
                f.write(content if isinstance(content, str) else "# 空文件")

if __name__ == "__main__":
    create_project_structure()