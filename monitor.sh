#!/bin/bash

source config.conf

DATE=$(date)

mkdir -p logs

# CPU Usage
CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}')

# Memory Usage
MEMORY_USAGE=$(free | grep Mem | awk '{print ($3/$2)*100}')

# Disk Usage
DISK_USAGE=$(df / | tail -1 | awk '{print $5}' | sed 's/%//')

echo "$DATE | CPU:$CPU_USAGE% | MEM:$MEMORY_USAGE% | DISK:$DISK_USAGE%" >> $LOG_FILE

# CPU Alert
if (( ${CPU_USAGE%.*} > CPU_THRESHOLD ))
then
    echo "CPU usage is $CPU_USAGE%" | mail -s "CPU ALERT" $EMAIL
fi

# Memory Alert
if (( ${MEMORY_USAGE%.*} > MEMORY_THRESHOLD ))
then
    echo "Memory usage is $MEMORY_USAGE%" | mail -s "MEMORY ALERT" $EMAIL
fi

# Disk Alert
if (( DISK_USAGE > DISK_THRESHOLD ))
then
    echo "Disk usage is $DISK_USAGE%" | mail -s "DISK ALERT" $EMAIL
fi
