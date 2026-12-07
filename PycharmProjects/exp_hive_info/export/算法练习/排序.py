def bubble_sort(arr):
    """
    冒泡排序算法

    Args:
        arr: 待排序的列表

    Returns:
        排序后的列表
    """
    n = len(arr)
    # 创建副本，避免修改原列表
    sorted_arr = arr.copy()

    for i in range(n - 1):
        # 标记是否发生交换，用于优化
        swapped = False

        # 最后 i 个元素已经排好序，不需要再比较
        for j in range(n - 1 - i):
            if sorted_arr[j] > sorted_arr[j + 1]:
                # 交换元素
                sorted_arr[j], sorted_arr[j + 1] = sorted_arr[j + 1], sorted_arr[j]
                swapped = True

        # 如果没有发生交换，说明已经有序，提前退出
        if not swapped:
            break

    return sorted_arr


# 测试
if __name__ == "__main__":
    # 测试用例1：普通列表
    test_arr1 = [64, 34, 25, 12, 22, 11, 90]
    print(f"原始列表: {test_arr1}")
    print(f"排序后: {bubble_sort(test_arr1)}")

    # 测试用例2：已排序列表
    test_arr2 = [1, 2, 3, 4, 5]
    print(f"\n已排序列表: {test_arr2}")
    print(f"排序后: {bubble_sort(test_arr2)}")

    # 测试用例3：逆序列表
    test_arr3 = [5, 4, 3, 2, 1]
    print(f"\n逆序列表: {test_arr3}")
    print(f"排序后: {bubble_sort(test_arr3)}")

    # 测试用例4：包含重复元素
    test_arr4 = [3, 1, 4, 1, 5, 9, 2, 6, 5, 3, 5]
    print(f"\n含重复元素: {test_arr4}")
    print(f"排序后: {bubble_sort(test_arr4)}")

    # 测试用例5：空列表
    test_arr5 = []
    print(f"\n空列表: {test_arr5}")
    print(f"排序后: {bubble_sort(test_arr5)}")

    # 测试用例6：单元素列表
    test_arr6 = [42]
    print(f"\n单元素列表: {test_arr6}")
    print(f"排序后: {bubble_sort(test_arr6)}")
