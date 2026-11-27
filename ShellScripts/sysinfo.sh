#!/usr/bin/env bash
# Author: Ashwini Kumar Singh | Roll No: 2601010094

set -euo pipefail

echo "System Information Report"
echo "Name: Ashwini Kumar Singh"
echo "Roll Number: 2601010094"
echo "Date: $(date)"
echo

echo "CPU Information"
lscpu | awk -F: '/Model name:/ {gsub(/^[ \t]+/, "", $2); print "Model: " $2; exit}'
echo "Logical CPUs: $(nproc)"
echo

echo "Memory Information"
free -h | awk '/^Mem:/ {print "Total: " $2 "\nUsed: " $3}'
echo

echo "Top 3 Processes by CPU Usage"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4
echo
echo "Report generated successfully."
