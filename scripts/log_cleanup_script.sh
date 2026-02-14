#!/bin/bash
#
# logcleanup(example1)
#
# date:- jan29th 2026 4:06pm


LOG_DIR="/home/raj/myapp_logs"

find $LOG_DIR -type f -name "*.log" -mtime +7 -exec rm -f {} \;

echo "Old logs cleaned on $(date)"
