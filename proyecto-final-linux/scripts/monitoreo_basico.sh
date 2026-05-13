#!/bin/bash

FECHA=$(date '+%Y-%m-%d %H:%M:%S')
LOG="/var/log/monitoreo_basico.log"

echo "===== Reporte de monitoreo: $FECHA =====" >> "$LOG"
echo "Hostname: $(hostname)" >> "$LOG"
echo "Kernel: $(uname -r)" >> "$LOG"
echo "--- Uso de disco ---" >> "$LOG"
df -h >> "$LOG"
echo "--- Uso de memoria ---" >> "$LOG"
free -h >> "$LOG"
echo "--- Carga del sistema ---" >> "$LOG"
uptime >> "$LOG"
echo "--- Usuarios conectados ---" >> "$LOG"
who >> "$LOG"
echo "" >> "$LOG"

logger "Script de monitoreo_basico ejecutado correctamente"
