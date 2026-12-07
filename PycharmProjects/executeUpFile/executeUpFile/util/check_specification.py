#! /usr/bin/env python
#coding=utf-8

import datetime
#检查指定的hql脚本规范
def check_specification(local_file,f,init_out):
    '''
    :param local_file: 文件路径
    :param f: 被执行文件名
    :param init_out: 配置文件信息
    :return:
    '''
    check_out = False
    with open(local_file, 'r+', encoding='UTF-8') as fs:
        print(f + "------文件规范检查开始")
        str = fs.read()
        if str.rfind('-- 创建时间:') != -1:
            if len(str) != 0:
                timestr = (str[str.rfind('-- 创建时间:'):str.rfind('-- 跑批方式')].splitlines()[0]).split(': ')[1].strip()
                inittime = datetime.datetime.strptime(init_out["startime"], '%Y-%m-%d')
                fileTime = datetime.datetime.strptime(timestr, '%Y-%m-%d')
                if int(((fileTime - inittime).days)) < 0:
                    print(f, '...文件在', init_out["startime"], '之前 ---属于旧版本不在检测范围内！')
                    check_out = True
                else:
                    for TestStr in eval(init_out["TestStrS"]):
                        index = str.find(TestStr)
                        if index != -1:
                            print(f + "...文件存在不符合关键字大写的规范...:" + TestStr)
                    check_out = True
        else:
            check_out = True
        print(f + " ------文件规范检查完成")
    return check_out
