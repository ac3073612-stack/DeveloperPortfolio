
#!/bin/bash
# Author: Aditya | Roll No: 2601730238

echo "======================================"
echo "       SYSTEM INFORMATION REPORT"
echo "======================================"
echo "Name: Aditya"
echo "Roll Number: 2601730238"
echo "Date: $(date)"
echo ""

echo "----- CPU INFORMATION -----"
grep -m 1 "model name" /proc/cpuinfo
echo "CPU Cores: $(grep -c "^processor" /proc/cpuinfo)"
echo ""

echo "----- MEMORY INFORMATION -----"
free -h | awk 'NR==1 || NR==2 {print}'
echo ""

echo "----- TOP 3 PROCESSES BY CPU -----"
ps aux --sort=-%cpu | head -4
echo ""

echo "Report generated successfully."
echo "======================================"
