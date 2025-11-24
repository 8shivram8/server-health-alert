#!/bin/bash

RECEIVER="your-email@gmail.com"

# Get CPU usage (percentage)
CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print $2 + $4}')

# Get Memory usage (percentage)
MEM=$(free | awk '/Mem/ {printf("%.2f"), $3/$2 * 100}')

# Get Disk usage (root partition %)
DISK=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

# Thresholds
THRESHOLD_CPU=80
THRESHOLD_MEM=85
THRESHOLD_DISK=90

# Check CPU
if (( $(echo "$CPU > $THRESHOLD_CPU" | bc -l) )); then
    echo "CPU usage critical: $CPU%" | mail -s "⚠ CPU Alert on $(hostname)" "$RECEIVER"
fi

# Check Memory
if (( $(echo "$MEM > $THRESHOLD_MEM" | bc -l) )); then
    echo "Memory usage critical: $MEM%" | mail -s "⚠ Memory Alert on $(hostname)" "$RECEIVER"
fi

# Check Disk
if [ "$DISK" -gt "$THRESHOLD_DISK" ]; then
    echo "Disk usage critical: $DISK%" | mail -s "⚠ Disk Alert on $(hostname)" "$RECEIVER"
fi
