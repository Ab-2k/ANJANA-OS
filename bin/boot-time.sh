#!/bin/bash 
# boot-time.sh - logs system boot time for ANJANA OS

LOGFILE="/var/log/anjana/boot-time.log"
DATE=$(date +"$Y-%m-%d %H:%M:%S")

echo "Boot Logged at: $DATE" >> $LOGFILE
