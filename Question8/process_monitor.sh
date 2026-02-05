#!/bin/bash

echo "===== Process Monitor ====="
echo "Time: $(date)"
echo

echo "Top 5 CPU consuming processes:"
ps aux | sort -nr -k 3 | head -n 6

echo
echo "Top 5 Memory consuming processes:"
ps aux | sort -nr -k 4 | head -n 6

echo
echo "Total number of running processes:"
ps aux | wc -l
