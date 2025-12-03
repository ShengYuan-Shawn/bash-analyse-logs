#!/bin/bash

LOG_DIR="/Users/shawn/automation/bash/bash-scripting/logs"
ERROR_PATTERNS=("ERROR" "FATAL" "CRITICAL")
REPORT_FILE="/Users/shawn/automation/bash/bash-scripting/reports/log_analysis_report.txt"

echo "===================" > "$REPORT_FILE"
echo "Analysing Log Files" >> "$REPORT_FILE"
echo "===================" >> "$REPORT_FILE"

# find - command used to search for files and directories
# . - the search will start from wherever you currently are
# -name "*.log" - this is a filter that tells 'find' to only look for files whose name end with .log
# * - wildcard meaning "any characters"
# -mtime - stands for "modification time (in days)"
# -1 - means less than 1 day ago
# CLI - find . -name "*.log" -mtime -1

echo -e "\nList of Log Files Updates In The Last 24 Hours" >> "$REPORT_FILE"
LOG_FILES=$(find $LOG_DIR -name "*.log")
echo "$LOG_FILES" | nl >> "$REPORT_FILE"

for LOG_FILE in $LOG_FILES; do 

    echo -e "\n" >> "$REPORT_FILE"
    echo "====> $LOG_FILE <====" >> "$REPORT_FILE"

    for PATTERN in ${ERROR_PATTERNS[@]}; do 

        echo -e "\nNumber of $PATTERN Logs Found In $LOG_FILE" >> "$REPORT_FILE"

        ERROR_COUNT=$(grep -c "$PATTERN" "$LOG_FILE")
        echo $ERROR_COUNT >> "$REPORT_FILE"

        if [ "$ERROR_COUNT" -gt 10 ]; then
            echo -e "\n⚠️  Action Required: Too Many $PATTERN Logs In $LOG_FILE"
        fi

        echo -e "\nSearching $PATTERN Logs In $LOG_FILE" >> "$REPORT_FILE"
        grep "$PATTERN" "$LOG_FILE" >> "$REPORT_FILE"

    done

done

echo -e "\nLog Analysis Completed & Report Saved In: $REPORT_FILE"