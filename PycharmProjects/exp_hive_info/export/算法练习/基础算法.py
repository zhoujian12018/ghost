from collections import Counter

# def find_truly_unique_characters(input_string):
#     # 统计每个字符的出现次数
#     char_count = Counter(input_string)
#     print(char_count)
#     # 筛选出只出现一次的字符
#     result = [char for char in input_string if char_count[char] == 1]
#     return ''.join(result)
#
# # 测试用例
# input_string = "hello world"
# output_string = find_truly_unique_characters(input_string)
# print("Truly Unique Characters:", output_string)

# ========================================================================

# def find_exclusive_elements(list1, list2):
#     # 使用集合的对称差集操作
#     set1 = set(list1)
#     set2 = set(list2)
#     exclusive_elements = set1.symmetric_difference(set2)
#     return list(exclusive_elements)
#
# # 测试用例
# list1 = ["apple", "banana", "cherry"]
# list2 = ["banana", "orange", "apple", "grape"]
#
# exclusive_list = find_exclusive_elements(list1, list2)
# print("Exclusive Elements:", exclusive_list)
#输出 Exclusive Elements: ['grape', 'cherry', 'orange']
# ==========================union去重==============================================

#
# def find_unique_elements_optimized(list1, list2):
#     # 使用集合去重
#     unique_set = set(list1).union(set(list2))
#     # 转换为列表
#     return list(unique_set)
#
# # 测试用例
# list1 = ["apple", "banana", "cherry"]
# list2 = ["banana", "orange", "apple", "grape"]
#
# unique_list = find_unique_elements_optimized(list1, list2)
# print("Unique Elements (Optimized):", unique_list)
# =========================================================================

#========================&保留重复元素=======================================
# def find_unique_elements_optimized(list1, list2):
#     # 使用集合求交集
#     unique_set = set(list1)&(set(list2))
#     # 转换为列表
#     return list(unique_set)
#
# # 测试用例
# list1 = ["apple", "banana", "cherry"]
# list2 = ["banana", "orange", "apple", "grape"]
#
# unique_list = find_unique_elements_optimized(list1, list2)
# print("Unique Elements (Optimized):", unique_list)
#输出Unique Elements (Optimized): ['banana', 'apple']
# =========================================================================

'''题目描述：给定一个整数数组nums和一个整数目标值target，请你在该数组中找出和为目标值target的那两个整数，并返回它们的数组下标。
你可以假设每种输入只会对应一个答案，并且数组中同一个元素不能使用两遍'''

#
# def two_sum(nums, target):
#     """
#   找出数组中和为目标值的两个数的下标
#
#   Args:
#     nums: 整数数组
#     target: 目标值
#
#   Returns:
#     包含两个下标的列表，如果不存在则返回 None
# """
#     num_map = {}  # 创建一个空字典用于存储数字和它们的下标
#     for index, num in enumerate(nums):
#         complement = target - num  # 计算与当前数字配对的另一个数字
#         if complement in num_map:  # 检查complement是否已在字典中
#             return [num_map[complement], index]  # 如果在，返回complement的下标和当前数字的下标
#         num_map[num] = index  # 如果不在，将当前数字和它的下标存入字典
#     return None  # 如果遍历完数组没有找到符合条件的两个数，返回 None
#
#
# # 案例
# nums = [2, 7, 11, 15]
# target = 9
# result = two_sum(nums, target)
# print(f"数组：{nums}，目标值：{target}，结果：{result}")  # 输出：数组：[2, 7, 11, 15]，目标值：9，结果：[0, 1]
# # =========================================================================
# '''
# 二分法查找列表中的元素
# '''
#
#
# def binary_search(nums, target):
#     """
#   在有序数组中查找目标值
#
#   Args:
#     nums: 有序整数数组
#     target: 目标值
#
#   Returns:
#     目标值的下标，如果不存在则返回 -1
#   """
#     left, right = 0, len(nums) - 1  # 初始化左右指针
#     while left <= right:
#         mid = (left + right) // 2  # 计算中间元素的下标
#         if nums[mid] == target:
#             return mid  # 找到目标值，返回下标
#         elif nums[mid] < target:
#             left = mid + 1  # 目标值在右半部分，移动左指针
#         else:
#             right = mid - 1  # 目标值在左半部分，移动右指针
#     return -1  # 如果循环结束没有找到目标值，返回 -1
#
#
# # 案例
# nums = [-1, 0, 3, 5, 9, 12]
# target = 9
# result = binary_search(nums, target)
# print(f"数组：{nums}，目标值：{target}，结果：{result}")  # 输出：数组：[-1, 0, 3, 5, 9, 12]，目标值：9，结果：4
# # =========================================================================
# '''
# 二分法查找列表中的元素
# '''
#
#
# def is_valid(s):
#     """
#     判断字符串中的括号是否有效
#
#     Args:
#     s: 包含括号的字符串
#
#     Returns:
#     True 如果字符串有效，False 否则
#     """
#     stack = []  # 创建一个空栈
#     mapping = {")": "(", "]": "[", "}": "{"}  # 定义右括号和对应的左括号
#
#     for char in s:
#         if char in mapping:  # 如果是右括号
#             top_element = stack.pop() if stack else '#'  # 如果栈为空，pop会报错，用 '#' 代替
#             if mapping[char] != top_element:
#                 return False  # 栈顶元素与当前右括号不匹配，返回 False
#         else:
#             stack.append(char)
#
#     return not stack  # 如果栈为空，说明所有括号都正确闭合，返回 True
#
#
# # 案例
# s = "()"
# result = is_valid(s)
# print(f"字符串：'{s}'，是否有效：{result}")  # 输出：字符串：'()'，是否有效：True
#
# # s ="()[]{}"
# # result = is_valid(s)
# # print(f"字符串：'{s}'，是否有效：{result}") # 输出：字符串：'()[]{}'，是否有效：True
#
# dict1 = {"a": 1, "b": 2}
# dict2 = {"b": 3, "c": 4}
#
# merged_dict = {**dict1, **dict2}
# print(merged_dict)  # 输出: {'a': 1, 'b': 3, 'c': 4}
#
#
#
# dict1 = {"a": 1, "b": 2, "c": 3}
# dict2 = {"b": 20, "c": 30, "d": 40}
# common_keys = set(dict1.keys()) & set(dict2.keys())
# print(common_keys)  # 输出: {'b', 'c'}
#


# d = {'a': 3, 'b': 1, 'c': 2}
# sorted_d = set(dict.values(d))
# print(sorted_d)
lst = [1, 2, 2, 3, 1]
print(list(set(lst)))