#!/bin/bash
#
# improved log cleanup script(example 2)
#
# date: 30th jan 2026 1:03


set -e

LOG_DIR="/home/raj/myapp"
LOG="/home/raj/logs/cleanup.log"
DATE="$(date +%F_%H-%M)"

echo "Cleanup started at $DATE" >> $LOG

if [ ! -d "$LOG_DIR" ];
then
	echo "LOG_DIR directory not found" >> $LOG
	exit 1
fi

find "$LOG_DIR" -type f -name "*.log" -mtime +7 -print -delete >> $LOG 2>&1

echo "Cleanup completed successfully at $DATE" >> $LOG

