
"""
自定义异常类
"""

class WindowNotFoundError(Exception):
    """窗口未找到异常"""
    def __init__(self, message="窗口未找到"):
        self.message = message
        super().__init__(self.message)

class TargetNotFoundError(Exception):
    """目标未找到异常"""
    def __init__(self, message="目标未找到"):
        self.message = message
        super().__init__(self.message)

class OperationFailedError(Exception):
    """操作失败异常"""
    def __init__(self, message="操作失败"):
        self.message = message
        super().__init__(self.message)

class TimeoutError(Exception):
    """超时异常"""
    def __init__(self, message="操作超时"):
        self.message = message
        super().__init__(self.message)