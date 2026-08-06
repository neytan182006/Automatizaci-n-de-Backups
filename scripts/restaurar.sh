#!/bin/bash
#
# Restaura un backup generado por backup.sh
#
# Uso: ./restaurar.sh /ruta/al/backup_xxx.tar.gz /ruta/donde/restaurar

set -euo pipefail

ARCHIVO_BACKUP="${1:?Debe indicar el archivo .tar.gz a restaurar}"
DESTINO="${2:?Debe indicar el directorio donde restaurar}"

if [[ ! -f "$ARCHIVO_BACKUP" ]]; then
    echo "Error: el archivo '$ARCHIVO_BACKUP' no existe."
    exit 1
fi

mkdir -p "$DESTINO"

echo "Restaurando '$ARCHIVO_BACKUP' en '$DESTINO'..."
tar -xzf "$ARCHIVO_BACKUP" -C "$DESTINO"
echo "Restauracion completada."
