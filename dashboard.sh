
#!/bin/bash

# Linux System Administration and Automation Toolkit
# Module 5 - Integrated Dashboard

PROJECT_DIR="$HOME/Linux_Admin_Toolkit"

cd "$PROJECT_DIR" || {
    echo "ERROR: Project directory not found!"
    exit 1
}

run_script() {
    local script="$1"

    echo
    echo "Starting $script ..."
    echo "--------------------------------"

    if [ -f "$PROJECT_DIR/$script" ]; then
        bash "$PROJECT_DIR/$script"
        echo
        echo "Task completed: $script"
    else
        echo "ERROR: $script not found!"
    fi

    echo
    read -r -p "Press Enter to return to Main Menu..."
}

show_reports() {
    echo
    echo "========== GENERATED REPORTS =========="

    if compgen -G "$PROJECT_DIR/reports/*" > /dev/null; then
        ls -lh "$PROJECT_DIR/reports"
    else
        echo "No reports available."
    fi

    echo
    echo "========== LOG FILES =========="

    if compgen -G "$PROJECT_DIR/logs/*" > /dev/null; then
        ls -lh "$PROJECT_DIR/logs"
    else
        echo "No log files available."
    fi
}

while true; do
    clear

    echo "=========================================="
    echo "       LINUX ADMINISTRATION TOOLKIT"
    echo "=========================================="
    echo "1. File Backup"
    echo "2. File Restoration"
    echo "3. System Monitoring Dashboard"
    echo "4. Log File Analysis"
    echo "5. Process and Service Monitoring"
    echo "6. Disk Utilization Analysis"
    echo "7. Automated System Maintenance"
    echo "8. Generate Complete System Report"
    echo "9. Exit"
    echo "=========================================="

    read -r -p "Enter your choice: " choice

    case "$choice" in
        1)
            run_script "backup.sh"
            ;;
        2)
            run_script "backup.sh"
            ;;
        3)
            run_script "monitor.sh"
            ;;
        4)
            run_script "log_analyzer.sh"
            ;;
        5)
            run_script "process_monitor.sh"
            ;;
        6)
            run_script "process_monitor.sh"
            ;;
        7)
            run_script "maintenance.sh"
            ;;
        8)
    REPORT_FILE="$PROJECT_DIR/reports/complete_system_report_$(date +%Y%m%d_%H%M%S).txt"

    {
        echo "=========================================="
        echo " LINUX ADMINISTRATION TOOLKIT"
        echo " COMPLETE SYSTEM REPORT"
        echo "=========================================="
        echo "Generated on: $(date)"
        echo
        echo "========== SYSTEM INFORMATION =========="
        hostname
        uname -a
        uptime
        echo
        echo "========== CPU INFORMATION =========="
        lscpu | head -n 10
        echo
        echo "========== MEMORY INFORMATION =========="
        free -h
        echo
        echo "========== DISK INFORMATION =========="
        df -h
        echo
        echo "========== TOP 10 PROCESSES =========="
        ps aux --sort=-%cpu | head -n 11
        echo
        echo "========== PROJECT REPORTS =========="
        ls -lh "$PROJECT_DIR/reports"
        echo
        echo "========== PROJECT LOGS =========="
        ls -lh "$PROJECT_DIR/logs"
        echo
        echo "========== END OF REPORT =========="
    } > "$REPORT_FILE" 2>&1

    echo "Complete System Report generated successfully!"
    echo "Report saved at: $REPORT_FILE"
    echo
    read -r -p "Press Enter to return to Main Menu..."
    ;;
        9)
            echo "Thank you for using Linux Administration Toolkit!"
            echo "Exiting safely..."
            exit 0
            ;;
        *)
            echo "Invalid choice! Please enter a number from 1 to 9."
            read -r -p "Press Enter to continue..."
            ;;
    esac
done
