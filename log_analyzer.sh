
#!/bin/bash

# Linux Log File Analyzer

PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
REPORT_DIR="$PROJECT_DIR/reports"

mkdir -p "$REPORT_DIR"

echo "======================================"
echo "         LINUX LOG ANALYZER"
echo "======================================"

read -rp "Enter log file path: " LOG_FILE

# Check file exists
if [ ! -f "$LOG_FILE" ]; then
    echo "ERROR: Log file does not exist."
    exit 1
fi

# Check file is readable
if [ ! -r "$LOG_FILE" ]; then
    echo "ERROR: Log file is not readable."
    exit 1
fi

# Count errors and warnings
ERROR_COUNT=$(grep -i -c "error" "$LOG_FILE" || true)
WARNING_COUNT=$(grep -i -c "warning" "$LOG_FILE" || true)

# Create timestamped report
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
REPORT_FILE="$REPORT_DIR/log_report_$TIMESTAMP.txt"

{
    echo "======================================"
    echo "          LOG ANALYSIS REPORT"
    echo "======================================"
    echo "Date: $(date)"
    echo "Log File: $LOG_FILE"
    echo ""
    echo "Total ERROR entries   : $ERROR_COUNT"
    echo "Total WARNING entries : $WARNING_COUNT"
    echo ""
    echo "Recent ERROR entries:"
    echo "--------------------------------------"
    grep -i "error" "$LOG_FILE" | tail -n 5 || true
    echo ""
    echo "Recent WARNING entries:"
    echo "--------------------------------------"
    grep -i "warning" "$LOG_FILE" | tail -n 5 || true
    echo ""
    echo "======================================"
    echo "           END OF REPORT"
    echo "======================================"
} > "$REPORT_FILE"

# Display summary
echo ""
echo "========== ANALYSIS SUMMARY =========="
echo "ERROR COUNT   : $ERROR_COUNT"
echo "WARNING COUNT : $WARNING_COUNT"
echo ""
echo "Report saved at:"
echo "$REPORT_FILE"
echo "======================================"
