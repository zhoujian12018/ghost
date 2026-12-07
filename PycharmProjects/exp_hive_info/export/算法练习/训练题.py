#Q1：以下代码输出什么？为什么？===================================
a = 256
b = 256
print(a is b)  #True

x = 257
y = 257
print(x is y)  #False（在 CPython 交互式环境中）

'''CPython 对 -5 到 256 的整数做了 小整数缓存，所以 a is b 为 True。但 257 超出范围，每次创建新对象，is 比较的是 内存地址，故为 False。'''
#============================================================
#Q2：如何判断一个变量是否为字符串类型？
var = '111'
isinstance(var, str)
#============================================================
#Q3：如何对字典按值（value）排序？
d = {'a': 3, 'b': 1, 'c': 2}
sorted_d = dict(sorted(d.items(), key=lambda item: item[1]))
# 结果：{'b': 1, 'c': 2, 'a': 3}
#============================================================
#Q4：以下代码有什么问题？如何修复？
def add_to_list(item, target=[]):
    target.append(item)
    return target
#可变默认参数陷阱。修复：
def add_to_list(item, target=None):
    if target is None:
        target = []
    target.append(item)
    return target

#============================================================
#Q5：如何高效合并两个字典？
d1 = {}
d2 = {}
# Python 3.9+
d3 = d1 | d2
# Python 3.5+
d3 = {**d1, **d2}
# 通用方法
d3 = d1.copy()
d3.update(d2)
#============================================================
#Q6：手写一个装饰器，用于打印函数执行时间。
import time
from functools import wraps

def timer(func):
    @wraps(func)
    def wrapper(*args, **kwargs):
        start = time.time()
        result = func(*args, **kwargs)
        print(f"{func.__name__} took {time.time() - start:.4f}s")
        return result
    return wrapper

@timer
def slow():
    time.sleep(0.1)
# ============================================================
# Q7：解释 *args 和 **kwargs 的作用。
'''*args：接收任意数量的 位置参数，打包成 元组
#**kwargs：接收任意数量的 关键字参数，打包成 字典'''
def f(*args, **kwargs):
    print(args)    # (1, 2)
    print(kwargs)  # {'a': 3, 'b': 4}

f(1, 2, a=3, b=4)
# ============================================================
#Q8：实现一个 Singleton（单例模式）类。
class Singleton:
    _instance = None

    def __new__(cls):
        if cls._instance is None:
            cls._instance = super().__new__(cls)
        return cls._instance
# ============================================================
#Q9：什么是 __init__ 和 __new__？区别是什么？
'''__new__：创建对象实例（静态方法，返回实例）
__init__：初始化对象（实例方法，无返回值）
流程：__new__ → 创建实例 → __init__ → 初始化'''
# ============================================================
#Q10：如何安全地读取一个可能不存在的文件？
try:
    with open("file.txt", "r") as f:
        content = f.read()
except FileNotFoundError:
    print("File not found!")
except IOError as e:
    print(f"IO error: {e}")
# ============================================================
'''Q11：一行代码实现列表去重并保持顺序。'''
lst = [1, 2, 2, 3, 1]
unique = list(dict.fromkeys(lst))  # [1, 2, 3]
'''不要用 list(set(lst))（会乱序）！'''
# ============================================================
'''Q12：反转一个字符串。'''
s = "hello"
reversed_s = s[::-1]  # "olleh"
# ============================================================
'''Q13：找出列表中第二大的数（不使用排序）。'''
def second_largest(lst):
    first = second = float('-inf')
    for x in lst:
        if x > first:
            first, second = x, first
        elif x > second and x != first:
            second = x
    return second if second != float('-inf') else None
# ============================================================
'''Q14：统计一段文本中每个单词出现的次数。'''
from collections import Counter
import re

text = "Hello world! Hello Python."
words = re.findall(r'\w+', text.lower())
counter = Counter(words)
print(counter)  # Counter({'hello': 2, 'world': 1, 'python': 1})
# ============================================================
'''Q15：实现斐波那契数列的生成器。'''
def fib():
    a, b = 0, 1
    while True:
        yield a
        a, b = b, a + b

# 使用
f = fib()
[next(f) for _ in range(5)]  # [0, 1, 1, 2, 3]
# ============================================================
'''Q15：变量作用域。'''
msg = "Ni hao"
def outer():
    msg = "Hello"
    def inner():
        # nonlocal msg
        msg = "Hi"
        print(msg)
    inner()
    # print(msg)
print(msg)
outer()

