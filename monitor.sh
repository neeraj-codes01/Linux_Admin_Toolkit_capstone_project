
#!/bin/bash

# Linux System Monitoring Dashboard

# Thresholds
CPU_LIMIT=80
MEM_LIMIT=80
DISK_LIMIT=80

# Project directory
PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"

# Get CPU usage using /proc/stat
get_cpu_usage() {
    read -r cpu user nice system idle iowait irq softirq steal _ < /proc/stat
    idle1=$((idle + iowait))
    total1=$((user + nice + system + idle + iowait + irq + softirq + steal))

    sleep 1

    read -r cpu user nice system idle iowait irq softirq steal _ < /proc/stat
    idle2=$((idle + iowait))
    total2=$((user + nice + system + idle + iowait + irq + softirq + steal))

    total_diff=$((total2 - total1))
    idle_diff=$((idle2 - idle1))

    if [ "$total_diff" -gt 0 ]; then
        cpu_usage=$(( (100 * (total_diff - idle_diff)) / total_diff ))
    else
        cpu_usage=0
    fi

    echo "$cpu_usage"
}

# Get memory information
MEM_TOTAL=$(free -m | awk '/Mem:/ {print $2}')
MEM_USED=$(free -m | awk '/Mem:/ {print $3}')
MEM_AVAILABLE=$(free -m | awk '/Mem:/ {print $7}')

if [ "$MEM_TOTAL" -gt 0 ]; then
    MEM_PERCENT=$((MEM_USED * 100 / MEM_TOTAL))
else
    MEM_PERCENT=0
fi

# Get disk information for root filesystem
read -r DISK_TOTAL DISK_USED DISK_AVAILABLE DISK_PERCENT < <(
    df -h / | awk 'NR==2 {
        print $2, $3, $4, $5
    }'
)

DISK_PERCENT=${DISK_PERCENT%\%}

# Get system information
HOSTNAME=$(hostname)
KERNEL=$(uname -r)
UPTIME=$(uptime -p)

# CPU measurement
CPU_PERCENT=$(get_cpu_usage)

# Display dashboard
clear
echo "=========================================="
echo "       LINUX SYSTEM MONITOR"
echo "=========================================="

echo "Hostname          : $HOSTNAME"
echo "Linux Kernel      : $KERNEL"
echo "Uptime            : $UPTIME"

echo "------------------------------------------"
echo "CPU Usage         : $CPU_PERCENT%"
echo "Memory Total      : $MEM_TOTAL MB"
echo "Memory Used       : $MEM_USED MB"
echo "Memory Available  : $MEM_AVAILABLE MB"
echo "Memory Usage      : $MEM_PERCENT%"

echo "Disk Total        : $DISK_TOTAL"
echo "Disk Used         : $DISK_USED"
echo "Disk Available    : $DISK_AVAILABLE"
echo "Disk Usage        : $DISK_PERCENT%"

echo "------------------------------------------"
echo "                 WARNINGS"
echo "------------------------------------------"

STATUS="NORMAL"

if [ "$CPU_PERCENT" -ge "$CPU_LIMIT" ]; then
    echo "WARNING: CPU usage is high!"
    STATUS="WARNING"
fi

if [ "$MEM_PERCENT" -ge "$MEM_LIMIT" ]; then
    echo "WARNING: Memory usage is high!"
    STATUS="WARNING"
fi

if [ "$DISK_PERCENT" -ge "$DISK_LIMIT" ]; then
    echo "WARNING: Disk usage is high!"
    STATUS="WARNING"
fi

if [ "$STATUS" = "NORMAL" ]; then
    echo "No warnings. System is running normally."
fi

echo "------------------------------------------"
echo "Overall Status    : $STATUS"
echo "=========================================="
