
#!/bin/bash

# Linux Process, Service and Disk Monitor

PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
REPORT_DIR="$PROJECT_DIR/reports"
mkdir -p "$REPORT_DIR"

REPORT_FILE="$REPORT_DIR/system_analysis_$(date +%Y%m%d_%H%M%S).txt"

# Function: Display all running processes
show_processes() {
    echo ""
    echo "========== RUNNING PROCESSES =========="
    ps -eo pid,user,comm,%cpu,%mem --sort=-%cpu | head -n 16
}

# Function: Search process by name
search_process() {
    echo ""
    read -rp "Enter process name to search: " PROCESS_NAME

    if [ -z "$PROCESS_NAME" ]; then
        echo "ERROR: Process name cannot be empty."
        return
    fi

    echo ""
    if pgrep -af "$PROCESS_NAME"; then
        echo "Process found."
    else
        echo "Process not found: $PROCESS_NAME"
    fi
}

# Function: Check service status
check_service() {
    echo ""
    read -rp "Enter service name: " SERVICE_NAME

    if [ -z "$SERVICE_NAME" ]; then
        echo "ERROR: Service name cannot be empty."
        return
    fi

    echo ""

    if ! command -v systemctl >/dev/null 2>&1; then
        echo "Service status: NOT AVAILABLE"
    elif ! systemctl list-unit-files "${SERVICE_NAME}.service" --no-legend 2>/dev/null | grep -q .; then
        echo "Service status: NOT AVAILABLE"
    else
        SERVICE_STATUS=$(systemctl is-active "$SERVICE_NAME" 2>/dev/null || true)

        case "$SERVICE_STATUS" in
            active)
                echo "Service status: ACTIVE"
                ;;
            inactive)
                echo "Service status: INACTIVE"
                ;;
            failed)
                echo "Service status: FAILED"
                ;;
            *)
                echo "Service status: NOT AVAILABLE"
                ;;
        esac
    fi
}

# Function: Disk usage analysis
disk_analysis() {
    echo ""
    echo "========== DISK UTILIZATION =========="
    df -h /

    DISK_PERCENT=$(df / | awk 'NR==2 {gsub("%","",$5); print $5}')

    if [ "$DISK_PERCENT" -ge 80 ]; then
        echo "WARNING: Disk usage is above 80%!"
    else
        echo "Disk usage is within the configured limit."
    fi

    echo ""
    echo "Largest items inside project directory:"
    du -ah "$PROJECT_DIR" 2>/dev/null | sort -hr | head -n 10
}

# Function: Save system findings
save_report() {
    {
        echo "LINUX SYSTEM ANALYSIS REPORT"
        echo "Generated: $(date)"
        echo ""
        echo "TOP 5 CPU-CONSUMING PROCESSES:"
        ps -eo pid,user,comm,%cpu,%mem --sort=-%cpu | head -n 6
        echo ""
        echo "DISK UTILIZATION:"
        df -h /
        echo ""
        echo "LARGEST PROJECT ITEMS:"
        du -ah "$PROJECT_DIR" 2>/dev/null | sort -hr | head -n 10
    } > "$REPORT_FILE"

    echo ""
    echo "Report saved successfully:"
    echo "$REPORT_FILE"
}

# Main menu
while true
do
    echo ""
    echo "======================================"
    echo "     PROCESS AND SYSTEM ANALYSIS"
    echo "======================================"
    echo "1. Show Running Processes and Top 5"
    echo "2. Search Process by Name"
    echo "3. Check Service Status"
    echo "4. Disk Utilization Analysis"
    echo "5. Save System Analysis Report"
    echo "6. Exit"
    echo "======================================"

    read -rp "Enter your choice: " CHOICE

    case "$CHOICE" in
        1) show_processes ;;
        2) search_process ;;
        3) check_service ;;
        4) disk_analysis ;;
        5) save_report ;;
        6)
            echo "Exiting Process Monitor."
            break
            ;;
        *)
            echo "Invalid choice! Please enter 1 to 6."
            ;;
    esac
done
