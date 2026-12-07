import logging
import os
from datetime import datetime

_current_project = None


def set_project_name(project_name):
    """设置当前项目名称（由 conftest 调用）"""
    global _current_project
    _current_project = project_name


def _get_effective_project():
    """获取有效的项目名"""
    return _current_project


class DynamicLogger:
    """动态 logger，每次 logging 时检查当前项目名"""
    
    def __init__(self):
        self.logger = logging.getLogger(__name__)
        self.logger.setLevel(logging.DEBUG)
        
        formatter = logging.Formatter(
            '%(asctime)s - %(name)s - %(levelname)s - %(message)s'
        )
        
        ch = logging.StreamHandler()
        ch.setLevel(logging.INFO)
        ch.setFormatter(formatter)
        self.logger.addHandler(ch)
        
        self._update_file_handler(formatter)
    
    def _update_file_handler(self, formatter):
        """更新文件 handler 到正确的目录"""
        effective_project = _get_effective_project()
        
        log_base_dir = "logs"
        if effective_project:
            log_dir = os.path.join(log_base_dir, effective_project)
        else:
            log_dir = log_base_dir
        
        if not os.path.exists(log_dir):
            os.makedirs(log_dir)
        
        log_file = os.path.join(log_dir, f"test_{datetime.now().strftime('%Y%m%d')}.log")
        
        # 移除旧的文件 handler
        self.logger.handlers = [h for h in self.logger.handlers if not isinstance(h, logging.FileHandler)]
        
        fh = logging.FileHandler(log_file, encoding='utf-8')
        fh.setLevel(logging.DEBUG)
        fh.setFormatter(formatter)
        self.logger.addHandler(fh)
    
    def _ensure_file_handler(self, formatter):
        """确保有正确的文件 handler"""
        effective_project = _get_effective_project()
        
        log_base_dir = "logs"
        if effective_project:
            log_dir = os.path.join(log_base_dir, effective_project)
        else:
            log_dir = log_base_dir
        
        if not os.path.exists(log_dir):
            os.makedirs(log_dir)
        
        log_file = os.path.join(log_dir, f"test_{datetime.now().strftime('%Y%m%d')}.log")
        
        # 检查是否已有文件 handler 指向正确路径
        has_correct_handler = False
        for h in self.logger.handlers:
            if isinstance(h, logging.FileHandler) and log_file in h.baseFilename:
                has_correct_handler = True
                break
        
        if not has_correct_handler:
            self._update_file_handler(formatter)
    
    def info(self, msg, *args, **kwargs):
        self._ensure_file_handler(logging.Formatter('%(asctime)s - %(name)s - %(levelname)s - %(message)s'))
        self.logger.info(msg, *args, **kwargs)
    
    def debug(self, msg, *args, **kwargs):
        self._ensure_file_handler(logging.Formatter('%(asctime)s - %(name)s - %(levelname)s - %(message)s'))
        self.logger.debug(msg, *args, **kwargs)
    
    def warning(self, msg, *args, **kwargs):
        self._ensure_file_handler(logging.Formatter('%(asctime)s - %(name)s - %(levelname)s - %(message)s'))
        self.logger.warning(msg, *args, **kwargs)
    
    def error(self, msg, *args, **kwargs):
        self._ensure_file_handler(logging.Formatter('%(asctime)s - %(name)s - %(levelname)s - %(message)s'))
        self.logger.error(msg, *args, **kwargs)
    
    def critical(self, msg, *args, **kwargs):
        self._ensure_file_handler(logging.Formatter('%(asctime)s - %(name)s - %(levelname)s - %(message)s'))
        self.logger.critical(msg, *args, **kwargs)


class Logger:
    @classmethod
    def get_logger(cls, project_name=None):
        effective_project = project_name or _get_effective_project()
        logger_name = f"project_{effective_project}" if effective_project else __name__
        logger_obj = logging.getLogger(logger_name)
        
        if not logger_obj.handlers:
            logger_obj.setLevel(logging.DEBUG)
            
            formatter = logging.Formatter(
                '%(asctime)s - %(name)s - %(levelname)s - %(message)s'
            )
            
            ch = logging.StreamHandler()
            ch.setLevel(logging.INFO)
            ch.setFormatter(formatter)
            logger_obj.addHandler(ch)
            
            log_dir = cls._get_log_dir(effective_project)
            if not os.path.exists(log_dir):
                os.makedirs(log_dir)
            
            log_file = os.path.join(log_dir, f"test_{datetime.now().strftime('%Y%m%d')}.log")
            fh = logging.FileHandler(log_file, encoding='utf-8')
            fh.setLevel(logging.DEBUG)
            fh.setFormatter(formatter)
            logger_obj.addHandler(fh)
        
        return logger_obj
    
    @classmethod
    def _get_log_dir(cls, project_name=None):
        """获取日志目录"""
        effective_project = project_name or _get_effective_project()
        log_base_dir = "logs"
        if effective_project:
            return os.path.join(log_base_dir, effective_project)
        return log_base_dir


logger = DynamicLogger()
