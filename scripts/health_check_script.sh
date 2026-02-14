#!/bin/bash
#
#
# health check (example1)
#
#  date:- 5th feb 3:50pm

LOG="/home/raj/logs/health_check.log"
DATE=$(date)

CPU_LOAD=$(uptime | awk -F"load average:" '{ print $2 }' | cut -d, -f1 )
MEM_AVAIL=$(free -m | awk '/Mem:/ { print $7 }')
DISK_USE=$(df / | awk 'NR==2 { print $5 }' | tr -d '%')

echo "[$DATE] CPU LOAD:$CPU_LOAD | MEMORY AVAILABLE:${MEM_AVAIL}Mb | DISK_USAGE:${DISK_USE}%" >> $LOG

if (( $(echo "$CPU_LOAD > 1.5" | bc -l) )); then
	echo "High CPU load!" >> $LOG
fi

if [ "$MEM_AVAIL" -le 500 ]; then
	echo "low memory!" >> $LOG
fi

if [ "$DISK_USE" -gt 80 ]; then
	echo "disk usage critical"
fi
