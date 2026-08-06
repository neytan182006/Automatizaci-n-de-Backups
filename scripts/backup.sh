#!/bin/bash
#
# Automatizacion de backups: comprime un directorio origen, lo guarda con
# fecha en el nombre, elimina backups mayores a RETENCION_DIAS y deja un
# log de lo que hizo. Pensado para ejecutarse por cron.
#
# Uso: ./backup.sh /ruta/a/respaldar /ruta/donde/guardar/backups

set -euo pipefail

ORIGEN="${1:?Debe indicar el directorio a respaldar}"
DESTINO="${2:?Debe indicar el directorio donde guardar los backups}"
RETENCION_DIAS=7
FECHA=$(date +%Y-%m-%d_%H-%M-%S)
NOMBRE_ARCHIVO="backup_$(basename "$ORIGEN")_${FECHA}.tar.gz"
LOG="${DESTINO}/backup.log"

if [[ ! -d "$ORIGEN" ]]; then
    echo "Error: el directorio origen '$ORIGEN' no existe." | tee -a "$LOG"
    exit 1
fi

mkdir -p "$DESTINO"

echo "[$FECHA] Iniciando backup de '$ORIGEN'..." | tee -a "$LOG"

if tar -czf "${DESTINO}/${NOMBRE_ARCHIVO}" -C "$(dirname "$ORIGEN")" "$(basename "$ORIGEN")"; then
    TAMANO=$(du -h "${DESTINO}/${NOMBRE_ARCHIVO}" | cut -f1)
    echo "[$FECHA] Backup completado: ${NOMBRE_ARCHIVO} (${TAMANO})" | tee -a "$LOG"
else
    echo "[$FECHA] ERROR: fallo la creacion del backup." | tee -a "$LOG"
    exit 1
fi

echo "[$FECHA] Eliminando backups con mas de ${RETENCION_DIAS} dias..." | tee -a "$LOG"
find "$DESTINO" -name "backup_*.tar.gz" -mtime "+${RETENCION_DIAS}" -print -delete | tee -a "$LOG"

echo "[$FECHA] Proceso finalizado." | tee -a "$LOG"
