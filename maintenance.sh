
#!/bin/bash

# Linux Administration Toolkit - Module 4
# Automated Maintenance and Validation

PROJECT_DIR="$HOME/Linux_Admin_Toolkit"
TEMP_DIR="$PROJECT_DIR/sample_data/temp_demo"
LOG_DIR="$PROJECT_DIR/logs"
REPORT_DIR="$PROJECT_DIR/reports"
REVIEW_DIR="$PROJECT_DIR/sample_data/review"

mkdir -p "$TEMP_DIR" "$LOG_DIR" "$REPORT_DIR" "$REVIEW_DIR"

REPORT_FILE="$REPORT_DIR/maintenance_$(date +%Y%m%d_%H%M%S).txt"

write_report() {
    echo "$1" >> "$REPORT_FILE"
}

scan_temp_files() {
    echo
    echo "===== TEMPORARY FILE SCAN ====="

    if [ ! -d "$TEMP_DIR" ]; then
        echo "ERROR: Demo temporary folder not found."
        write_report "Temporary folder scan: FAILED"
        return 1
    fi

    echo "Scanning: $TEMP_DIR"
    write_report "Temporary folder scan started."

    files=$(find "$TEMP_DIR" -maxdepth 1 -type f)

    if [ -z "$files" ]; then
        echo "No files available for cleanup."
        write_report "No eligible files found."
        return 0
    fi

    echo "Files eligible for cleanup:"
    echo "$files"

    echo
    read -r -p "Do you want to move these files to review folder? (y/n): " choice

    case "$choice" in
        y|Y)
            while IFS= read -r file; do
                [ -n "$file" ] || continue
                if mv -- "$file" "$REVIEW_DIR/"; then
                    echo "Moved: $(basename "$file")"
                    write_report "Moved to review: $(basename "$file")"
                else
                    echo "ERROR: Could not move $file"
                    write_report "FAILED to move: $file"
                fi
            done <<< "$files"
            ;;
        n|N)
            echo "Cleanup cancelled. No files moved."
            write_report "Cleanup cancelled by user."
            ;;
        *)
            echo "Invalid choice. No files moved."
            write_report "Invalid cleanup choice."
            ;;
    esac
}

archive_logs() {
    echo
    echo "===== LOG ARCHIVING ====="

    shopt -s nullglob
    log_files=("$LOG_DIR"/*.log)
    shopt -u nullglob

    if [ "${#log_files[@]}" -eq 0 ]; then
        echo "No log files available for archiving."
        write_report "Log archiving: No log files found."
        return 0
    fi

    archive="$LOG_DIR/log_archive_$(date +%Y%m%d_%H%M%S).tar.gz"

    if tar -czf "$archive" "${log_files[@]}"; then
        echo "Logs archived successfully: $archive"
        write_report "Log archive created: $archive"
    else
        echo "ERROR: Log archiving failed."
        write_report "Log archiving: FAILED"
        return 1
    fi
}

show_report() {
    echo
    echo "===== MAINTENANCE REPORT ====="
    cat "$REPORT_FILE"
}

main_menu() {
    while true; do
        echo
        echo "=================================="
        echo "     AUTOMATED SYSTEM MAINTENANCE"
        echo "=================================="
        echo "1. Scan temporary files (Dry Run)"
        echo "2. Clean temporary files (Move to Review)"
        echo "3. Archive project log files"
        echo "4. Show maintenance report"
        echo "5. Exit"
        echo "=================================="

        read -r -p "Enter your choice: " choice

        case "$choice" in
            1)
                scan_temp_files
                ;;
            2)
                scan_temp_files
                ;;
            3)
                archive_logs
                ;;
            4)
                show_report
                ;;
            5)
                echo "Exiting Maintenance Toolkit."
                break
                ;;
            *)
                echo "Invalid choice! Please enter 1 to 5."
                ;;
        esac
    done
}

echo "Maintenance started at: $(date)" > "$REPORT_FILE"
main_menu
