from datetime import datetime,timedelta

import pymysql
from timeloop.app import Timeloop
import time,logging
from export.data_to_hive.dv_sat import hive_truncate_table
tl = Timeloop()

def truncate_table():
    hive_truncate_table()


@tl.job(interval=timedelta(seconds=5))
def sample_job_every_5s():
    truncate_table()

tl.start(block=True)