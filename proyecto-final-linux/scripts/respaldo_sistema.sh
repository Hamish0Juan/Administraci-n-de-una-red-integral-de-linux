#!/bin/bash

FECHA=$(date '+%Y-%m-%d_%H-%M-%S')
DESTINO="/respaldos/local"
LOG="/var/log/respaldo_sistema.log"
ARCHIVO="respaldo_sistema_$FECHA.tar.gz"

mkdir -p "$DESTINO"

echo "===== Respaldo iniciado: $FECHA =====" >> "$LOG"

tar -czf "$DESTINO/$ARCHIVO" /home /etc /var/log/monitoreo_basico.log 2>> "$LOG"

if [ $? -eq 0 ]; then
    echo "Respaldo local creado correctamente: $DESTINO/$ARCHIVO" >> "$LOG"
    logger "Respaldo local creado correctamente: $ARCHIVO"
else
    echo "Error al crear el respaldo local" >> "$LOG"
    logger "Error al crear el respaldo local"
fi

echo "===== Respaldo finalizado =====" >> "$LOG"
echo "" >> "$LOG"
