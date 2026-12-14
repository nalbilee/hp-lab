#!/usr/bin/env bash
set -Eeuo pipefail

REPORT_DIR="$HOME/projects/hp-lab/reports"

if ! mkdir -p "$REPORT_DIR"; then
    echo "ERROR: Cannot create report directory: $REPORT_DIR" >&2
    exit 1
fi

if [[ ! -w "$REPORT_DIR" ]]; then
    echo "ERROR: No write permission for: $REPORT_DIR" >&2
    exit 1
fi

REPORT_FILE="$REPORT_DIR/system-report-$(date +%Y%m%d-%H%M%S).txt"

trap 'echo "ERROR: Script failed at line $LINENO" >&2' ERR

{
    echo "===== HP-LAB SYSTEM REPORT ====="
    echo "DATE:"
    date
    echo
    echo "UPTIME:"
    uptime
    echo
    echo "CPU:"
    nproc
    cat /proc/loadavg
    echo
    echo "MEMORY:"
    free -h
    echo
    echo "DISK:"
    df -h /
    echo
    echo "TOP PROCESSES:"
    ps aux --sort=-%mem | head -6
    echo
    echo "===== REPORT COMPLETE ====="
} | tee "$REPORT_FILE"

echo
echo "Report saved to: $REPORT_FILE"
