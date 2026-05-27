#!/bin/bash

LOG_FILE="semana1/logs/cpu_monitor.log"

mkdir -p semana1/logs

echo "Iniciando monitoreo..."

while true; do
    TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")
    CPU=$(top -bn1 | grep "Cpu" | awk '{print $2}')
    echo "[$TIMESTAMP] CPU: ${CPU}%" | tee -a "$LOG_FILE"
    sleep 5
done
