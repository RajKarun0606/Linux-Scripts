#!/bin/bash
#
# backup(example1)
#
# date:- 29th jan 2026 2:41pm


SRC="/home/raj/data"
DEST="/home/raj/backup"
DATE="$(date +%F_%H-%M)"

mkdir -p $DEST

tar -czf $DEST/data_backup_$DATE.tar.gz $SRC

if [ $? -eq 0 ]
then
	echo "Backup is succesfull at $DATE"
else
	echo "Backup is failed at $DATE"
fi
