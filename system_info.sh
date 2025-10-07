#!/bin/bash

OUTPUT_FILE="report.txt"

echo "=== RAPORT SYSTEMOWY ===" > "$OUTPUT_FILE"
echo "Wygenerowano: $(date)" >> "$OUTPUT_FILE"
echo "===============================" >> "$OUTPUT_FILE"

echo "Użytkownik: $(whoami)" >> "$OUTPUT_FILE"

echo "" >> "$OUTPUT_FILE"
echo "=== DYSK ===" >> "$OUTPUT_FILE"
df -h / >> "$OUTPUT_FILE"

echo "" >> "$OUTPUT_FILE"
echo "=== TOP 3 PROCESY CPU ===" >> "$OUTPUT_FILE"
echo "PID COMMAND %CPU" >> "$OUTPUT_FILE"
ps -eo pid,comm,%cpu --sort=-%cpu | sed 1d | head -n 3 >> "$OUTPUT_FILE"

echo "" >> "$OUTPUT_FILE"
echo "=== DODATKOWE INFO ===" >> "$OUTPUT_FILE"
echo "Czas pracy systemu: $(uptime -p)" >> "$OUTPUT_FILE"
echo "Hostname: $(hostname)" >> "$OUTPUT_FILE"
echo "Pamięć (free -h):" >> "$OUTPUT_FILE"
free -h | head -n 2 >> "$OUTPUT_FILE"

echo "" >> "$OUTPUT_FILE"
echo "Raport zapisano w: $OUTPUT_FILE"
