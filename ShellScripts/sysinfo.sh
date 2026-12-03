
#!/bin/bash

# Author: Amrita Dubey
# Roll Number: 2601730049
# Purpose: Display system information report

echo "=========================================="
echo "       SYSTEM INFORMATION REPORT"
echo "=========================================="

echo "Name: Amrita Dubey"
echo "Roll Number: 2601730049"
echo "Date: $(date)"
echo ""

echo "---------- CPU INFORMATION ----------"

CPU=$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')
CORES=$(nproc)

echo "CPU Model: $CPU"
echo "Number of Cores: $CORES"
echo ""

echo "---------- MEMORY INFORMATION ----------"

free -h | awk '/Mem:/ {
    print "Total Memory: " $2
    print "Used Memory: " $3
}'

echo ""
echo "---------- TOP 3 PROCESSES BY CPU ----------"

ps -eo pid,comm,%cpu --sort=-%cpu | head -4

echo ""
echo "Report generated successfully."
echo "=========================================="

