#!/bin/bash

####################################################
# Linux Server Monitoring & Auto-Healing Script
# Author: Your Name
####################################################

# Log file location
LOG_FILE="./logs/server_health.log"

# Current Date and Time
DATE=$(date)

####################################################
# CPU CHECK
####################################################

# top = displays Linux processes
# -b = batch mode
# -n1 = run only once

CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print $2}')

####################################################
# MEMORY CHECK
####################################################

# free = displays RAM information
# -m = display in MB

MEMORY_USAGE=$(free -m | awk '/Mem:/ {print $3}')

####################################################
# DISK CHECK
####################################################

# df = disk filesystem
# -h = human readable

DISK_USAGE=$(df -h / | awk 'NR==2 {print $5}')

####################################################
# WRITE LOG
####################################################

echo "==================================" >> $LOG_FILE
echo "Date: $DATE" >> $LOG_FILE
echo "CPU Usage: $CPU_USAGE%" >> $LOG_FILE
echo "Memory Usage: $MEMORY_USAGE MB" >> $LOG_FILE
echo "Disk Usage: $DISK_USAGE" >> $LOG_FILE

####################################################
# NGINX CHECK
####################################################

# systemctl checks service status

systemctl is-active --quiet nginx

# $? stores exit code
# 0 = success
# non-zero = failure

if [ $? -ne 0 ]
then
    echo "Nginx Down - Restarting..." >> $LOG_FILE

    systemctl restart nginx

    echo "Nginx Restarted Successfully" >> $LOG_FILE
else
    echo "Nginx Running Fine" >> $LOG_FILE
fi

echo "==================================" >> $LOG_FILE
echo "" >> $LOG_FILE
