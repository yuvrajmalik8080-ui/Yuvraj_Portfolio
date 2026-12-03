#!/bin/bash
# Author: Himanshi Garg (Roll No: 2601730331)
# Description: Generates a formatted system information report.

echo "=========================================================="
echo "Name: Yuvraj Malik | Roll No: 2601730218 | Date: $(date)"
echo "=========================================================="

echo -e "\n1. CPU Model & Number of Cores:"
grep -m 1 "model name" /proc/cpuinfo
echo "Total CPU Cores: $(grep -c "processor" /proc/cpuinfo)"

echo -e "\n2. Memory Usage (Total & Used):"
awk '/MemTotal/ {total=$2/1024/1024} /MemAvailable/ {avail=$2/1024/1024} END {printf "Total RAM: %.2f GB | Used RAM: %.2f GB\n", total, total-avail}' /proc/meminfo

echo -e "\n3. Top 3 Running Processes:"
ps -W | head -n 4

echo -e "\nReport generated successfully."