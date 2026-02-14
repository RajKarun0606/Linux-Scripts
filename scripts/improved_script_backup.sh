#!/bin/bash
#
# Improved script backup(example2)
#
# date:- 30 jan 2026 11:59am

set -e
set -o pipefail

SRC="/home/raj/data"
DEST="/home/raj/backup"
LOG="/home/raj/logs/backup.log"
DATE=$(date +%F_%H_%M)

echo "Backup started at $DATE" >> $LOG

if [ ! -d "$SRC" ]
then
	echo "Directory not found" >> $LOG
	exit 1
fi

mkdir -p $DEST

tar -czf "$DEST/backup_data_$DATE.tar.gz" "$SRC" >> $LOG 2>&1

echo "Backup completed successfully at $DATE" >> $LOG

