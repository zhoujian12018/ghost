import functools
import json
import threading

import requests


def concurrent(users=10):
    """  同时用 users 个线程并发执行这个测试函数  任何一个线程失败，整体标记为失败  """
    def decorator(func):
        @functools.wraps(func)
        def wrapper(*args, **kwargs):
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
                raise AssertionError(f"{len(errors)}/{users}个并发请求失败：\n"+"\n".join(errors[:5])        )
            print(f"[并发测试]{users}个并发全部通过")
        return wrapper
    return decorator
# ---- 使用示例 ----
@concurrent(users=10)
def test_search_api_concurrent():
    # 方案1: 使用真实请求（取消注释）
    # resp = requests.get("http://example.com/api/search", params={"q":"python"})

    # 方案2: 使用模拟的Response对象（保持示例可运行）
    class MockResponse:
        def __init__(self):
            self.status_code = 200
            self._json = {"status_code": 200, "results": {}}

        def json(self):
            return self._json

    resp = MockResponse()

    assert resp.status_code == 200
    assert "results" in resp.json()


test_search_api_concurrent()  # 输出: [并发测试] 10 个并发全部通过