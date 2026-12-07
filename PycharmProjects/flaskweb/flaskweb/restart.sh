#!/bin/sh
APP_NAME=main.py
PID=`ps -ef |grep $APP_NAME| grep python3 |awk '{print $2}'`
echo "killed Process PID:${PID}"
kill -9 ${PID}
nohup /usr/local/python3/bin/python3 ${APP_NAME}  >app.log 2>&1 &
PID2=`ps -ef  |grep $APP_NAME|grep python3 |awk '{print $2}'`
echo "Process is started! PID:${PID2}"
