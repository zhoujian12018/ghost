import hashlib
import json
import random
import time
import pymysql
import string
import datetime
from person_name import create_name
from _log.log import logger
from mysql_Pool import MySQLConnection
import random


# 随机生成本年度时间（）
def generate_random_datetime_within_current_year():
    # 获取当前时间
    now = datetime.datetime.now()
    current_year = now.year

    # 定义本年度的第一天
    start_of_year = datetime.datetime(current_year, 1, 1)

    # 计算从年初到当前时间的总秒数
    total_seconds = int((now - start_of_year).total_seconds())

    # 随机选择一个秒数偏移量
    random_seconds = random.randint(0, total_seconds)

    # 生成随机日期时间
    random_datetime = start_of_year + datetime.timedelta(seconds=random_seconds)

    return random_datetime.strftime("%Y-%m-%d %H:%M:%S")


# 自增数字
def getauto_num(data, n):
    macCount = int(data) + int(n)
    return macCount


# 根据输入参数取随机值
def getRandom(data):
    try:
        b = data.split(',')
        for data in b:
            if data == ',':
                b.remove(data)
        return random.choice(b)
    except Exception as e:
        logger.error(e)


# 根据输入参数取MD5
def getMd5data(data, n):
    try:
        data_incre = int(data) + n
        data = str(data_incre).encode("utf8")
        b = hashlib.md5(data).hexdigest()
        return b.upper()
    except Exception as e:
        logger.error(e)


# 随机手机号
def getproduct_no(n):
    try:
        num_start = ['134', '135', '136', '137', '138', '139', '150', '151', '152', '158', '159', '157', '182', '187',
                     '188', '147', '130', '131', '132', '155', '156', '185', '186', '133', '153', '180', '189', '170',
                     '171', '173', '177', '175', '178', '176', '198', '148', '166', '146', '199']
        phone_start = random.choice(num_start)
        phone_end = ''.join(random.sample(string.digits, 8))
        phoneNumber = phone_start + phone_end
        return str(phoneNumber)
    except Exception as e:
        logger.error(e)


# 创建时间
def getcreate_date():
    try:
        time_now = datetime.datetime.now()
        time_info = time_now.strftime('%Y-%m-%d %H:%M:%S')
        return time_info
    except Exception as e:
        logger.error(e)


# 创建时间
def getcrement_date():
    try:
        time_now = datetime.datetime.now()
        year = int(time_now.strftime('%Y'))
        month = random.randint(1, 12)
        day = random.randint(1, 28)
        date = datetime.date(year, month, day)
        return str(date)
    except Exception as e:
        logger.error(e)


conn = MySQLConnection('master')
conn1 = MySQLConnection('testdb')


def getscene_Param(id, num, db_name, tb_name, data_column, target_tb, task_id, do_truncate):
    global result

    for column_info in data_column:
        if column_info["COLUMN_KEY"] == 'PRI':
            query_sql = "select count(1) from {0}.{1} where {2} >={3}".format(db_name, tb_name,
                                                                              column_info["COLUMN_NAME"],
                                                                              column_info["data_value"])
            tar_num = conn1.get_one(query_sql)[0]
            if int(tar_num) <= 10000:
                # 删除造数表大于当前id的值
                del_sql = "delete from {0}.{1} where {2} >={3}".format(db_name, tb_name, column_info["COLUMN_NAME"],
                                                                       column_info["data_value"])
                conn1.delete(del_sql)
            else:
                truncate_sql = "truncate table {0}.{1}".format(db_name, tb_name)
                conn1.truncate(truncate_sql)
    logger.info("本轮构造数据条数:{0}条".format(num))

    if num > 10000:
        try:
            flag = 0
            err_msg = ''
            count = 5000
            logger.info('每次插入条数为{0}'.format(count))
            j = 0
            rec_num = int(num / count)
            colum_list = []
            parm_list = []
            colum_num = len(data_column)
            for column_info in data_column:
                colum_list.append(column_info["COLUMN_NAME"])
            colum_list = "(" + ','.join(colum_list) + ")"
            for col_num in range(colum_num):
                parm_list.append('%s')
            parm_list = "(" + ','.join(parm_list) + ")"

            for a in range(0, rec_num):  # 定义循环次数
                start = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
                logger.info('开始时间：%s' % start)
                i = 0
                param = []
                while i < count:
                    data_list = []  # 存储每组字段值
                    for column_info in data_column:
                        method = int(column_info["method"])
                        if method == 1:
                            data_info = getcreate_date()
                            data_list.append(data_info)
                        elif method == 2:
                            data = column_info["data_value"]
                            if j == 0:
                                if column_info["COLUMN_KEY"] == 'PRI':
                                    sql = 'select max({0}) from {1}.{2}'.format(column_info["COLUMN_NAME"], db_name,
                                                                                tb_name)
                                    row = conn1.get_one(sql)
                                    data_orign = row[0]
                                    if type(data_orign) is not str:
                                        data = int(data)
                                    if data_orign is not None:
                                        if data <= data_orign:
                                            err_msg = '主键字段值不能小于数据库已存在的最大值:{0}，重新编辑后开始造数'.format(data_orign)
                                            logger.error("失败原因：{0}".format(err_msg))
                                            end_time = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
                                            sql = "update mongqi.scene_menu set status=0,msg='%s',update_time='%s' where id=%d " % (
                                                err_msg, end_time, task_id)
                                            conn.update(sql)
                                            flag = 0
                                            return flag, err_msg
                                        else:
                                            data_info = str(getauto_num(data, j))
                                            data_list.append(data_info)
                                    else:
                                        data_info = str(getauto_num(data, j))
                                        data_list.append(data_info)
                                else:
                                    data_info = str(getauto_num(data, j))
                                    data_list.append(data_info)
                            else:
                                data_info = str(getauto_num(data, j))
                                data_list.append(data_info)
                        elif method == 3:
                            if len(column_info) < 5:
                                data = ''
                                data_info = str(data)
                                data_list.append(data_info)
                            else:
                                data = column_info["data_value"]
                                if j == 0:
                                    if column_info["COLUMN_KEY"] == 'PRI':
                                        sql = 'select max({0}) from {1}.{2}'.format(column_info["COLUMN_NAME"], db_name,
                                                                                    tb_name)
                                        row = conn1.get_one(sql)
                                        data_orign = row[0]
                                        if type(data_orign) is not str:
                                            data = int(data)
                                        if data_orign is not None:
                                            if data <= data_orign:
                                                err_msg = '主键字段值不能小于数据库已存在的最大值:{0}，重新编辑后开始造数'.format(data_orign)
                                                logger.error("失败原因：{0}".format(err_msg))
                                                end_time = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
                                                sql = "update mongqi.scene_menu set status=0,msg='%s',update_time='%s' where id=%d " % (
                                                    err_msg, end_time, task_id)
                                                conn.update(sql)
                                                flag = 0
                                                return flag, err_msg

                                            else:
                                                data_info = str(data)
                                                data_list.append(data_info)
                                        else:
                                            data_info = str(data)
                                            data_list.append(data_info)
                                    else:
                                        data_info = str(data)
                                        data_list.append(data_info)
                                else:
                                    data_info = str(data)
                                    data_list.append(data_info)
                        elif method == 4:
                            data_info = create_name()
                            data_list.append(data_info)
                        elif method == 5:
                            data = column_info["data_value"]
                            data_info = getRandom(data)
                            data_list.append(data_info)
                        elif method == 6:
                            data_info = getcrement_date()
                            data_list.append(data_info)
                        elif method == 7:
                            data_info = generate_random_datetime_within_current_year()
                            data_list.append(data_info)
                        elif method == 8:
                            data = column_info["data_value"]
                            data_info = getMd5data(data, j)
                            data_list.append(data_info)
                    i += 1
                    j += 1
                    param.append(tuple(data_list))
                logger.info("开始插入第%s批数据,条数为：%s" % (a + 1, count))
                sql_insert = "INSERT INTO %s.%s %s  VALUES %s" % (db_name, tb_name, colum_list, parm_list)
                result, err_msg = conn1.execute_many(sql_insert, param)
                if result == 0:
                    err_msg = "%s.%s造数异常：" % (db_name, tb_name) + str(err_msg)
                    end_time = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
                    sql = "update mongqi.scene_menu set status=0,msg='{0}',update_time='{1}' where id={2} ".format(
                        str(err_msg).replace("'", '"'),
                        end_time,
                        task_id)
                    test = conn.update(sql)
                    flag = 0
                    return flag, err_msg
                end = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
            logger.info("结束时间：%s" % end)
            msg = "执行成功！！共向mysql表{0}.{1}构造{2}条数据".format(db_name, tb_name, num)
            logger.info("执行结束：{0}\n".format(msg))
            end_time = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
            # sql = "update mongqi.scene_menu set status=1,msg='%s',update_time='%s' where id=%d " % (
            #     msg, end_time,task_id)
            # cur.execute(sql)
        except Exception as e:
            result = 0
            logger.error(e)
            err_msg = e
            end_time = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
            sql = "update mongqi.scene_menu set status=0,msg='%s',update_time='%s' where id=%d " % (
                str(e).replace("'", '"'), end_time, task_id)
            conn.update(sql)
        finally:
            if result == 0:
                flag = 0
            else:
                flag = 1
            return flag, err_msg
    else:
        try:
            colum_list = []
            for column_info in data_column:
                colum_list.append(column_info["COLUMN_NAME"])
            colum_list = "(" + ','.join(colum_list) + ")"
            start = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
            logger.info('开始时间：%s' % start)
            i = 0
            j = 0
            flag = 0
            err_msg = ''
            logger.info("开始插入表%s.%s数据,条数为：%s" % (db_name, tb_name, num))
            while i < num:
                data_list = []  # 存储每组字段值
                for column_info in data_column:
                    method = int(column_info["method"])
                    if method == 1:
                        data_info = getcreate_date()
                        data_list.append(data_info)
                    elif method == 2:
                        data = column_info["data_value"]
                        if i == 0:
                            if column_info["COLUMN_KEY"] == 'PRI':
                                sql = 'select max({0}) from {1}.{2};'.format(column_info["COLUMN_NAME"], db_name,
                                                                             tb_name)
                                row = conn1.get_one(sql)
                                data_orign = row[0]
                                if type(data_orign) is not str:
                                    data = int(data)
                                if data_orign is not None:
                                    if data <= data_orign:
                                        err_msg = '主键字段值不能小于数据库已存在的最大值:{0}，重新编辑后开始造数'.format(data_orign)
                                        logger.error("失败原因：{0}".format(err_msg))
                                        end_time = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
                                        sql = "update mongqi.scene_menu set status=0,msg='%s',update_time='%s' where id=%d " % (
                                            err_msg, end_time, task_id)
                                        conn.update(sql)
                                        flag = 0
                                        return flag, err_msg
                                    else:
                                        data_info = str(getauto_num(data, j))
                                        data_list.append(data_info)
                                else:
                                    data_info = str(getauto_num(data, j))
                                    data_list.append(data_info)
                            else:
                                data_info = str(getauto_num(data, j))
                                data_list.append(data_info)
                        else:
                            data_info = str(getauto_num(data, j))
                            data_list.append(data_info)
                    elif method == 3:
                        if len(column_info) < 5:
                            data = ''
                            data_info = str(data)
                            data_list.append(data_info)
                        else:
                            data = column_info["data_value"]
                            if i == 0:
                                if column_info["COLUMN_KEY"] == 'PRI':
                                    sql = 'select max({0}) from {1}.{2}'.format(column_info["COLUMN_NAME"], db_name,
                                                                                tb_name)
                                    row = conn.get_one(sql)
                                    data_orign = row[0]
                                    if type(data_orign) is not str:
                                        data = int(data)
                                    if data_orign is not None:
                                        if data <= data_orign:
                                            err_msg = '主键字段值不能小于数据库已存在的最大值:{0}，重新编辑后开始造数'.format(data_orign)
                                            logger.error("失败原因：{0}".format(err_msg))
                                            end_time = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
                                            sql = "update mongqi.scene_menu set status=0,msg='%s',update_time='%s' where id=%d " % (
                                                err_msg, end_time, task_id)
                                            cur.execute(sql)
                                            conn.commit()
                                            flag = 0
                                            return flag, err_msg

                                        else:
                                            data_info = str(data)
                                            data_list.append(data_info)
                                    else:
                                        data_info = str(data)
                                        data_list.append(data_info)
                                else:
                                    data_info = str(data)
                                    data_list.append(data_info)
                            else:
                                data_info = str(data)
                                data_list.append(data_info)
                    elif method == 4:
                        data_info = create_name()
                        data_list.append(data_info)
                    elif method == 5:
                        data = column_info["data_value"]
                        data_info = getRandom(data)
                        data_list.append(data_info)
                    elif method == 6:
                        data_info = getcrement_date()
                        data_list.append(data_info)
                    elif method == 7:
                        data_info = generate_random_datetime_within_current_year()
                        data_list.append(data_info)
                    elif method == 8:
                        data = column_info["data_value"]
                        data_info = getMd5data(data, j)
                        data_list.append(data_info)
                i += 1
                j += 1
                sql_insert = "INSERT INTO %s.%s %s  VALUES %s" % (db_name, tb_name, colum_list, tuple(data_list))
                result, err_msg = conn1.insert(sql_insert)
                if result == 0:
                    err_msg = "'%s'.'%s'造数异常：" % (db_name, tb_name) + str(err_msg)
                    end_time = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
                    sql = "update mongqi.scene_menu set status=0,msg='{0}',update_time='{1}' where id={2} ".format(
                        str(err_msg).replace("'", '"'),
                        end_time,
                        task_id)
                    test = conn.update(sql)
                    flag = 0
                    return flag, err_msg
                end = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
            logger.info("结束时间：%s" % end)
            msg = "执行成功！！共向mysql表{0}.{1}构造{2}条数据".format(db_name, tb_name, num)
            logger.info("执行结束：{0}\n".format(msg))
            end_time = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
            # sql = "update mongqi.scene_menu set status=1,msg='%s',update_time='%s' where id=%d " % (
            #     msg, end_time,task_id)
            # cur.execute(sql)
        except Exception as e:
            result = 0
            logger.error(e)
            err_msg = e
            end_time = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
            sql = "update mongqi.scene_menu set status=0,msg='%s',update_time='%s' where id=%d " % (
                str(e).replace("'", '"'), end_time, task_id)
            conn.update(sql)
        finally:
            if result == 0:
                flag = 0
            else:
                flag = 1
            return flag, err_msg


def getbig_Param(subtask_id_list, task_id, target_tb, do_truncate):
    global result, err_msg, flag, msg, reslt_msg
    flag = 1
    err_msg = ''
    msg = ''
    if do_truncate == 1:
        # 清空目标表数据
        truncate_table = "truncate table fmrealtimedb.{0}".format(target_tb)
        conn.truncate(truncate_table)
    sql_status = "update mongqi.scene_menu set status=2,msg='' where id={0} ".format(task_id)
    conn.update(sql_status)
    for id in subtask_id_list:
        sql_json = "select db_type,data_json from mongqi.data_menu  where id=%d " % id
        data = conn.get_all(sql_json)
        data_json = json.loads(data[0][1])
        num = data_json["num"]
        db_name = data_json["db_name"]
        tb_name = data_json["tb_name"]
        data_column = data_json["dataList"]

        for column_info in data_column:
            if column_info["COLUMN_KEY"] == 'PRI':
                query_sql = "select count(1) from {0}.{1} where {2} >={3}".format(db_name, tb_name,
                                                                                  column_info["COLUMN_NAME"],
                                                                                  column_info["data_value"])
                tar_num = conn1.get_one(query_sql)[0]
                if int(tar_num) <= 10000:
                    # 删除造数表大于当前id的值
                    del_sql = "delete from {0}.{1} where {2} >={3}".format(db_name, tb_name, column_info["COLUMN_NAME"],
                                                                           column_info["data_value"])
                    conn1.delete(del_sql)
                else:
                    truncate_sql = "truncate table {0}.{1}".format(db_name, tb_name)
                    conn1.truncate(truncate_sql)
        logger.info("本轮构造数据条数:{0}条".format(num))
        try:

            count = 5000
            logger.info('每次插入条数为{0}'.format(count))
            j = 0
            rec_num = int(num / count)
            colum_list = []
            parm_list = []
            colum_num = len(data_column)
            for column_info in data_column:
                colum_list.append(column_info["COLUMN_NAME"])
            colum_list = "(" + ','.join(colum_list) + ")"
            for col_num in range(colum_num):
                parm_list.append('%s')
            parm_list = "(" + ','.join(parm_list) + ")"

            for a in range(0, rec_num):  # 定义循环次数
                i = 0
                param = []
                while i < count:
                    data_list = []  # 存储每组字段值
                    for column_info in data_column:
                        method = int(column_info["method"])
                        if method == 1:
                            data_info = getcreate_date()
                            data_list.append(data_info)
                        elif method == 2:
                            data = column_info["data_value"]
                            if j == 0:
                                if column_info["COLUMN_KEY"] == 'PRI':
                                    sql = 'select max({0}) from {1}.{2}'.format(column_info["COLUMN_NAME"], db_name,
                                                                                tb_name)
                                    row = conn1.get_one(sql)
                                    data_orign = row[0]
                                    if type(data_orign) is not str:
                                        data = int(data)
                                    if data_orign is not None:
                                        if data <= data_orign:
                                            err_msg = '主键字段值不能小于数据库已存在的最大值:{0}，重新编辑后开始造数'.format(data_orign)
                                            logger.error("失败原因：{0}".format(err_msg))
                                            end_time = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
                                            sql = "update mongqi.scene_menu set status=0,msg='%s',update_time='%s' where id=%d " % (
                                                err_msg, end_time, task_id)
                                            conn.update(sql)
                                            flag = 0
                                            return flag, err_msg
                                        else:
                                            data_info = str(getauto_num(data, j))
                                            data_list.append(data_info)
                                    else:
                                        data_info = str(getauto_num(data, j))
                                        data_list.append(data_info)
                                else:
                                    data_info = str(getauto_num(data, j))
                                    data_list.append(data_info)
                            else:
                                data_info = str(getauto_num(data, j))
                                data_list.append(data_info)
                        elif method == 3:
                            data = column_info["data_value"]
                            if j == 0:
                                if column_info["COLUMN_KEY"] == 'PRI':
                                    sql = 'select max({0}) from {1}.{2}'.format(column_info["COLUMN_NAME"], db_name,
                                                                                tb_name)
                                    row = conn1.get_one(sql)
                                    data_orign = row[0]
                                    if type(data_orign) is not str:
                                        data = int(data)
                                    if data_orign is not None:
                                        if data <= data_orign:
                                            err_msg = '主键字段值不能小于数据库已存在的最大值:{0}，重新编辑后开始造数'.format(data_orign)
                                            logger.error("失败原因：{0}".format(err_msg))
                                            end_time = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
                                            sql = "update mongqi.scene_menu set status=0,msg='%s',update_time='%s' where id=%d " % (
                                                err_msg, end_time, task_id)
                                            conn.update(sql)
                                            flag = 0
                                            return flag, err_msg

                                        else:
                                            data_info = str(data)
                                            data_list.append(data_info)
                                    else:
                                        data_info = str(data)
                                        data_list.append(data_info)
                                else:
                                    data_info = str(data)
                                    data_list.append(data_info)
                            else:
                                data_info = str(data)
                                data_list.append(data_info)
                        elif method == 4:
                            data_info = create_name()
                            data_list.append(data_info)
                        elif method == 5:
                            data = column_info["data_value"]
                            data_info = getRandom(data)
                            data_list.append(data_info)
                        elif method == 6:
                            data_info = getcrement_date()
                            data_list.append(data_info)
                        elif method == 7:
                            data_info = generate_random_datetime_within_current_year()
                            data_list.append(data_info)
                        elif method == 8:
                            data = column_info["data_value"]
                            data_info = getMd5data(data)
                            data_list.append(data_info)
                    i += 1
                    j += 1
                    param.append(tuple(data_list))
                start = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
                logger.info("开始插入表%s.%s第%s批数据,条数为：%s,时间：%s" % (db_name, tb_name, a + 1, count, start))
                sql_insert = "INSERT INTO %s.%s %s  VALUES %s" % (db_name, tb_name, colum_list, parm_list)
                result, err_msg = conn1.execute_many(sql_insert, param)
                if result == 0:
                    err_msg = "%s.%s造数异常：" % (db_name, tb_name) + str(err_msg)
                    end_time = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
                    sql = "update mongqi.scene_menu set status=0,msg='{0}',update_time='{1}' where id={2} ".format(
                        str(err_msg).replace("'", '"'),
                        end_time,
                        task_id)
                    test = conn.update(sql)
                    flag = 0
                    return flag, err_msg
            end = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
            logger.info("结束时间：%s" % end)
            reslt_msg = "执行成功！！共向mysql表{0}.{1}构造{2}条数据;\n".format(db_name, tb_name, num)
            logger.info("执行结束：{0}\n".format(reslt_msg))

        except Exception as e:
            result = 0
            logger.error(e)
            err_msg = e
            end_time = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
            sql = "update mongqi.scene_menu set status=0,msg='%s',update_time='%s' where id=%d " % (
                str(e).replace("'", '"'), end_time, task_id)
            conn.update(sql)
        finally:
            if result == 0:
                flag = 0
            else:
                flag = 1
        msg += reslt_msg
    if flag == 1:
        end_time = (datetime.datetime.now()).strftime('%Y-%m-%d %H:%M:%S')
        sql = "update mongqi.scene_menu set status=1,msg='%s',update_time='%s' where id=%d " % (
            msg, end_time, task_id)
        conn.update(sql)
    return flag, err_msg
