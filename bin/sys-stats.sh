#!/bin/bash
# sys-stats.sh - ANJANA OS system monitoring script

LOGFILE="/var/log/anjana/sys-stats.log"
DATA=$(date + "%Y-%m-%d %H:%M:%S")

CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print $2 + $4}')
MEM=$(free -m | awk '/Mem:/ {printf "%s/%sMB (%.2f%%)", $3, $2, $3*100/$2 }')
DISK=$(df -h / | awk '/\//{print $3 " used / " $2 " total (" $5 " used)"}')

echo "[$DATE] CPU: $CPU% | MEM: $MEM | DISK: $DISK" >> $LOGFILE
