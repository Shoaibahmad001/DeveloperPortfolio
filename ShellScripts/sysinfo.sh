echo "======================================"
echo "         SYSTEM INFORMATION"
echo "======================================"

echo "Name: SHOAIB AHMAD"
echo "Roll Number: 2601010052"
echo "Date: 5/12/2026"

echo
echo "CPU INFORMATION"
echo "--------------------------------------"

echo "CPU Model:"
lscpu | grep "Model Name" | head -1

echo "Number of CPU Cores:"
nproc

echo
echo "MEMORY INFORMATION"
echo "--------------------------------------"

free -h | awk '/^Mem:/ {
    print "Total Memory:", $2
    print "Used Memory:", $3
}'

echo
echo "TOP 3 CPU-CONSUMING PROCESSES"
echo "--------------------------------------"

ps -eo pid,comm,%cpu --sort=-%cpu | head -4

echo
echo "======================================"
echo "Report generated successfully."
echo "======================================"
