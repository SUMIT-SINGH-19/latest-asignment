#!/bin/bash

if [ $# -ne 1 ]; then
    echo "Usage: $0 <logfile>"
    exit 1
fi

if [ ! -r "$1" ]; then
    echo "Error: File does not exist or is not readable."
    exit 1
fi

logfile="$1"
date=$(date +%Y%m%d)
report="logsummary_$date.txt"

total=$(wc -l < "$logfile")
info=$(grep -c " INFO " "$logfile")
warning=$(grep -c " WARNING " "$logfile")
error=$(grep -c " ERROR " "$logfile")
latest_error=$(grep " ERROR " "$logfile" | tail -1)

{
echo "Total log entries: $total"
echo "INFO messages: $info"
echo "WARNING messages: $warning"
echo "ERROR messages: $error"
echo "Most recent ERROR:"
echo "$latest_error"
} > "$report"

cat "$report"
