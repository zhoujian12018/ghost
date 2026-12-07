from datetime import datetime, timedelta


def generate_hour_strings(a):
    # 获取今天的日期
    today = datetime.now().date() + timedelta(days=-a)

    # 创建一个起始时间点
    start_time = datetime.combine(today, datetime.min.time())

    # 创建一个空列表来存储时间字符串
    hour_strings = []

    # 遍历一天中的每个小时
    for hour in range(24):
        # 格式化时间字符串
        time_string = start_time.strftime('%Y-%m-%d %H:%M:%S')
        hour_strings.append(time_string)

        # 增加一个小时
        start_time += timedelta(hours=1)

    return hour_strings




def remove_chars(s, chars_to_remove):
    # 创建一个翻译表，将要删除的字符映射为空字符
    translation_table = str.maketrans('', '', chars_to_remove)

    # 使用 translate 方法应用翻译表
    result = s.translate(translation_table)

    return result
str_info = "-: "
a = remove_chars('2024-07-29 09:08:40',str_info)
print(a)
