import hashlib
import random
import string
import datetime


def generate_random_datetime_within_current_year():
    now = datetime.datetime.now()
    current_year = now.year
    start_of_year = datetime.datetime(current_year, 1, 1)
    total_seconds = int((now - start_of_year).total_seconds())
    random_seconds = random.randint(0, total_seconds)
    random_datetime = start_of_year + datetime.timedelta(seconds=random_seconds)
    return random_datetime.strftime("%Y-%m-%d %H:%M:%S")


def getauto_num(data, n):
    return int(data) + int(n)


def get_random_choice(data):
    try:
        items = [item for item in data.split(',') if item != ',']
        return random.choice(items)
    except Exception:
        return None


def get_md5(data, n):
    try:
        data_incre = int(data) + n
        data_bytes = str(data_incre).encode("utf8")
        return hashlib.md5(data_bytes).hexdigest().upper()
    except Exception:
        return None


def generate_phone_number():
    num_start = ['134', '135', '136', '137', '138', '139', '150', '151', '152', '158', '159', '157', '182', '187',
                 '188', '147', '130', '131', '132', '155', '156', '185', '186', '133', '153', '180', '189', '170',
                 '171', '173', '177', '175', '178', '176', '198', '148', '166', '146', '199']
    phone_start = random.choice(num_start)
    phone_end = ''.join(random.sample(string.digits, 8))
    return phone_start + phone_end


def get_current_datetime():
    return datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S')


def get_random_date():
    now = datetime.datetime.now()
    year = now.year
    month = random.randint(1, 12)
    day = random.randint(1, 28)
    return datetime.date(year, month, day).strftime('%Y-%m-%d')


METHOD_MAP = {
    1: 'get_current_datetime',
    2: 'getauto_num',
    3: 'custom',
    4: 'create_name',
    5: 'get_random_choice',
    6: 'get_random_date',
    7: 'generate_random_datetime_within_current_year',
    8: 'get_md5',
}


def generate_value(method, data_value=None, index=0, column_info=None):
    method = int(method)
    if method == 1:
        return get_current_datetime()
    elif method == 2:
        return str(getauto_num(data_value, index))
    elif method == 3:
        return str(data_value) if data_value else ''
    elif method == 4:
        from utils.person_name import create_name
        return create_name()
    elif method == 5:
        return get_random_choice(data_value) or ''
    elif method == 6:
        return get_random_date()
    elif method == 7:
        return generate_random_datetime_within_current_year()
    elif method == 8:
        return get_md5(data_value, index) or ''
    return ''
