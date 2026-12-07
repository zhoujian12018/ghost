import os
from typing import Dict, Any

class DatabaseConfig:
    """数据库配置管理类"""
    
    # 默认数据库配置
    DEFAULT_CONFIG = {
        'dataquery': {
            'host': '10.1.48.203',
            'port': 3306,
            'user': 'root',
            'password': 'Jtv4NE1l',
            'database': 'dataquery',
            'charset': 'utf8mb4',
            'autocommit': True
        },
        'user_db': {
            'host': 'localhost',
            'port': 3306,
            'user': 'user_db_user',
            'password': 'user_db_password',
            'database': 'user_management',
            'charset': 'utf8mb4',
            'autocommit': True
        },
        'log_db': {
            'host': 'localhost',
            'port': 3306,
            'user': 'log_db_user',
            'password': 'log_db_password',
            'database': 'log_analysis',
            'charset': 'utf8mb4',
            'autocommit': True
        }
    }
    
    @classmethod
    def get_config(cls, db_alias: str = 'default') -> Dict[str, Any]:
        """获取数据库配置"""
        # 优先从环境变量获取配置
        config = cls._get_config_from_env(db_alias) or cls.DEFAULT_CONFIG.get(db_alias)
        
        if not config:
            raise ValueError(f"数据库配置不存在: {db_alias}")
        
        return config
    
    @classmethod
    def _get_config_from_env(cls, db_alias: str) -> Dict[str, Any]:
        """从环境变量获取数据库配置"""
        prefix = f"DATABASE_{db_alias.upper()}_"
        env_config = {}
        
        env_keys = {
            'host': f'{prefix}HOST',
            'port': f'{prefix}PORT', 
            'user': f'{prefix}USER',
            'password': f'{prefix}PASSWORD',
            'database': f'{prefix}DATABASE',
            'charset': f'{prefix}CHARSET'
        }
        
        for key, env_key in env_keys.items():
            value = os.getenv(env_key)
            if value:
                if key == 'port':
                    env_config[key] = int(value)
                else:
                    env_config[key] = value
        
        return env_config if env_config else None
    
    @classmethod
    def add_config(cls, db_alias: str, config: Dict[str, Any]):
        """添加新的数据库配置"""
        cls.DEFAULT_CONFIG[db_alias] = config