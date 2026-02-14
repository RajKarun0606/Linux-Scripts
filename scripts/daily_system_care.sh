#!/bin/bash
#
# daily_system_care_check_script(example 1)
#
# date:- 6th feb 10:55

set -e
set -o pipefail

LOG="/home/raj/logs/daily_sys_care.log"
DATE=$(date)

#Logging_starts

echo "======$DATE======" >> $LOG


#Disk_usage

DISK_USE=$(df / | awk 'NR==2 { print $5 }' | tr -d '%')

#Memory_check

MEM_AVAIL=$(free -m | awk '/Mem:/ { print $7 }')

#CPU_LOAD_CHECK

CPU_LOAD=$(uptime | awk -F'load average:' '{ print $2 }' | cut -d, -f1)



#Alerts

if [ "$DISK_USE" -gt 80 ]; then
       echo "Disk usage high!" >> $LOG
fi

if [ "$MEM_AVAIL" -le 500 ]; then
	echo "Memory is low!" >> $LOG
fi

if (( $(echo "$CPU_LOAD > 1.5" | bc -l) )); then
	echo "High CPU_LOAD!" >> $LOG
fi

echo "Cleanup done." >> $LOG
echo " " >> $LOG
