import functools
import time
import threading
import inspect
from typing import Any, Callable, Dict, List, Optional
from jsonschema import validate, ValidationError
from automation_framework.utils.logger import logger

class TestDecorators:
    """测试装饰器集合"""
    
    @staticmethod
    def retry(max_attempts: int = 3, delay: float = 1.0, 
              exceptions: tuple = (Exception,)):
        """
        接口偶发超时，自动重试
        
        Args:
            max_attempts: 最大重试次数
            delay: 重试间隔(秒)
            exceptions: 需要重试的异常类型
        """
        def decorator(func: Callable) -> Callable:
            @functools.wraps(func)
            def wrapper(*args, **kwargs) -> Any:
                last_exception = None
                for attempt in range(max_attempts):
                    try:
                        result = func(*args, **kwargs)
                        if attempt > 0:
                            logger.info(f"{func.__name__} 第{attempt + 1}次重试成功")
                        return result
                    except exceptions as e:
                        last_exception = e
                        if attempt < max_attempts - 1:
                            wait_time = delay * (2 ** attempt)  # 指数退避
                            logger.warning(
                                f"{func.__name__} 第{attempt + 1}次失败: {e}, "
                                f"{wait_time}秒后重试..."
                            )
                            time.sleep(wait_time)
                        else:
                            logger.error(f"{func.__name__} 重试{max_attempts}次后失败")
                raise last_exception
            return wrapper
        return decorator
    
    @staticmethod
    def timeit(func: Callable) -> Callable:
        """
        接口耗时统计，性能问题一目了然
        """
        @functools.wraps(func)
        def wrapper(*args, **kwargs) -> Any:
            start_time = time.time()
            try:
                result = func(*args, **kwargs)
                return result
            finally:
                end_time = time.time()
                duration = end_time - start_time
                logger.info(f"{func.__name__} 耗时: {duration:.3f}秒")
                
                # 如果耗时过长，发出警告
                if duration > 5.0:  # 超过5秒认为性能有问题
                    logger.warning(f"{func.__name__} 执行时间过长: {duration:.3f}秒")
        return wrapper

    @staticmethod
    def with_token(token_func: Callable, token_param: str = 'token'):
        """
        自动登录注入token，多个用例不用反复写登录逻辑

        Args:
            token_func: 获取token的函数
            token_param: token参数名，默认为'token'
        """

        def decorator(func: Callable) -> Callable:
            @functools.wraps(func)
            def wrapper(*args, **kwargs) -> Any:
                # 获取token
                token = token_func()

                # 检查函数签名，确定如何注入token
                sig = inspect.signature(func)
                params = sig.parameters

                # 如果函数需要token参数，自动注入
                if token_param in params:
                    kwargs[token_param] = token
                    logger.info(f"自动注入token到参数: {token_param}")

                # 如果函数需要headers参数，自动添加Authorization头
                elif 'headers' in params:
                    headers = kwargs.get('headers', {})
                    headers['Authorization'] = f'Bearer {token}'
                    kwargs['headers'] = headers
                    logger.info("自动注入token到headers")

                # 调用原函数
                return func(*args, **kwargs)

            return wrapper

        return decorator



    
    @staticmethod
    def log_on_failure(func: Callable) -> Callable:
        """
        失败时自动打出详细堆栈，不用盲猜为什么挂
        """
        @functools.wraps(func)
        def wrapper(*args, **kwargs) -> Any:
            try:
                return func(*args, **kwargs)
            except Exception as e:
                logger.error(f"测试失败: {func.__name__}")
                logger.error(f"错误类型: {type(e).__name__}")
                logger.error(f"错误信息: {str(e)}")
                logger.error("详细堆栈:", exc_info=True)
                raise
        return wrapper
    
    @staticmethod
    def skip_in_env(environments: List[str]):
        """
        破坏性测试绝不跑到生产，人工误操作的最后一道门
        
        Args:
            environments: 需要跳过的环境列表
        """
        def decorator(func: Callable) -> Callable:
            @functools.wraps(func)
            def wrapper(*args, **kwargs) -> Any:
                # 从配置获取当前环境
                current_env = kwargs.get('env', 'test')
                if current_env in environments:
                    logger.warning(f"跳过测试 {func.__name__}，当前环境 {current_env} 在跳过列表中")
                    return None
                return func(*args, **kwargs)
            return wrapper
        return decorator
    
    @staticmethod
    def validate_schema(schema: Dict[str, Any]):
        """
        状态码200不代表结构对了，字段级别的校验
        
        Args:
            schema: JSON Schema验证规则
        """
        def decorator(func: Callable) -> Callable:
            @functools.wraps(func)
            def wrapper(*args, **kwargs) -> Any:
                result = func(*args, **kwargs)
                
                # 如果结果是Response对象，验证其JSON
                if hasattr(result, 'json'):
                    try:
                        json_data = result.json()
                        validate(instance=json_data, schema=schema)
                        logger.info(f"{func.__name__} 响应结构验证通过")
                    except ValidationError as e:
                        logger.error(f"{func.__name__} 响应结构验证失败: {e}")
                        raise
                # 如果结果是字典，直接验证
                elif isinstance(result, dict):
                    try:
                        validate(instance=result, schema=schema)
                        logger.info(f"{func.__name__} 数据结构验证通过")
                    except ValidationError as e:
                        logger.error(f"{func.__name__} 数据结构验证失败: {e}")
                        raise
                
                return result
            return wrapper
        return decorator
    
    @staticmethod
    def timeout(seconds: float):
        """
        防止用例卡死，线程级强制超时
        
        Args:
            seconds: 超时时间(秒)
        """
        def decorator(func: Callable) -> Callable:
            @functools.wraps(func)
            def wrapper(*args, **kwargs) -> Any:
                result = [None]
                exception = [None]
                
                def target():
                    try:
                        result[0] = func(*args, **kwargs)
                    except Exception as e:
                        exception[0] = e
                
                thread = threading.Thread(target=target)
                thread.daemon = True
                thread.start()
                thread.join(seconds)
                
                if thread.is_alive():
                    logger.error(f"{func.__name__} 执行超时(>{seconds}秒)，强制终止")
                    raise TimeoutError(f"函数执行超过 {seconds} 秒")
                
                if exception[0] is not None:
                    raise exception[0]
                
                return result[0]
            return wrapper
        return decorator
    
    @staticmethod
    def cleanup(cleanup_func: Callable):
        """
        测试完自动清理脏数据，finally保证一定执行
        
        Args:
            cleanup_func: 清理函数
        """
        def decorator(func: Callable) -> Callable:
            @functools.wraps(func)
            def wrapper(*args, **kwargs) -> Any:
                try:
                    result = func(*args, **kwargs)
                    return result
                except Exception as e:
                    raise e
                finally:
                    try:
                        cleanup_func(*args, **kwargs)
                        logger.info(f"{func.__name__} 清理完成")
                    except Exception as e:
                        logger.error(f"{func.__name__} 清理失败: {e}")
            return wrapper
        return decorator

# 创建便捷的装饰器实例
retry = TestDecorators.retry
timeit = TestDecorators.timeit
with_token = TestDecorators.with_token
log_on_failure = TestDecorators.log_on_failure
skip_in_env = TestDecorators.skip_in_env
validate_schema = TestDecorators.validate_schema
timeout = TestDecorators.timeout
cleanup = TestDecorators.cleanup

# 需要额外安装的装饰器
try:
    from requests_mock import Mocker
except ImportError:
    Mocker = None

if Mocker:
    class HTTPRecorder:
        """HTTP请求记录器"""
        def __init__(self):
            self.requests = []
        
        def record_http(self, func: Callable) -> Callable:
            """
            拦截所有请求自动记录，测试报告直接拿走
            """
            @functools.wraps(func)
            def wrapper(*args, **kwargs) -> Any:
                with Mocker() as m:
                    # 记录所有请求
                    def custom_matcher(request):
                        record = {
                            'method': request.method,
                            'url': request.url,
                            'headers': dict(request.headers),
                            'body': request.body,
                            'timestamp': time.time()
                        }
                        self.requests.append(record)
                        return None  # 继续正常处理
                    
                    m.add_matcher(custom_matcher)
                    return func(*args, **kwargs)
            return wrapper
    
    http_recorder = HTTPRecorder()
    record_http = http_recorder.record_http
else:
    # 简化版本
    def record_http(func: Callable) -> Callable:
        """简化版HTTP记录装饰器"""
        @functools.wraps(func)
        def wrapper(*args, **kwargs) -> Any:
            logger.info(f"记录HTTP请求: {func.__name__}")
            return func(*args, **kwargs)
        return wrapper

# 并发装饰器（复用之前的实现）
def concurrent(users: int = 10):
    """
    快速并发压测，不装专门的工具也能用
    """
    def decorator(func: Callable) -> Callable:
        @functools.wraps(func)
        def wrapper(*args, **kwargs) -> Any:
            import threading
            errors = []
            lock = threading.Lock()
            
            def run():
                try:
                    func(*args, **kwargs)
                except Exception as e:
                    with lock:
                        errors.append(str(e))
            
            threads = [threading.Thread(target=run) for _ in range(users)]
            for t in threads:
                t.start()
            for t in threads:
                t.join()
            
            if errors:
                raise AssertionError(f"{len(errors)}/{users}个并发请求失败")
            
            logger.info(f"[并发测试] {users}个并发全部通过")
        
        return wrapper
    return decorator
