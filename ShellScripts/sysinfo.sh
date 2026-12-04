#!/bin/bash
# Author: Mayank Prasad

echo "=============================================="
echo " Name: Mayank Prasad | Roll No: 2601730119"
echo " Date: $(date)"
echo "=============================================="

echo ""
echo "--- CPU Information ---"
echo "Model: $(lscpu | grep 'Model name' | sed 's/Model name:[[:space:]]*//')"
echo "Cores: $(nproc)"

echo ""
echo "--- Memory Information ---"
free -h | awk '/^Mem:/ {print "Total Memory: " $2; print "Used Memory : " $3}'

echo ""
echo "--- Top 3 Processes by CPU ---"
ps aux | sort -nrk 3 | head -3 | awk '{print $11 " (CPU: " $3 "%)"}'

echo ""
echo "Report generated successfully."
