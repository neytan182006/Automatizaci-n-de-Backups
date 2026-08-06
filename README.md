# Automatización de Backups

Script en Bash para respaldar un directorio, con rotación automática de backups antiguos y log de auditoría, programable con `cron`, para el curso de **Sistemas Operativos**.

## Contenido

```
scripts/backup.sh       → comprime el directorio origen a .tar.gz con fecha en el nombre, elimina backups con mas de 7 dias, escribe log
scripts/restaurar.sh    → extrae un .tar.gz generado por backup.sh en el directorio indicado
crontab.ejemplo         → ejemplo de tarea programada para correr el backup todos los dias a las 2:00 AM
```

## Cómo ejecutarlo

```bash
chmod +x scripts/backup.sh scripts/restaurar.sh
./scripts/backup.sh /ruta/a/respaldar /ruta/donde/guardar/backups
./scripts/restaurar.sh /ruta/donde/guardar/backups/backup_xxx.tar.gz /ruta/donde/restaurar
```

Para automatizarlo diariamente, agrega la línea de `crontab.ejemplo` con `crontab -e` (ajustando las rutas).

> **Verificado en runtime real, de punta a punta**: a diferencia de los otros proyectos de este bloque, `tar`/`gzip`/`find` sí están disponibles en este entorno — corrí el ciclo completo: creé un directorio de prueba con un archivo, ejecuté `backup.sh` (generó el `.tar.gz` y el log correctamente), luego ejecuté `restaurar.sh` sobre ese mismo archivo y **confirmé que el contenido restaurado coincide exactamente con el original**. La lógica de rotación por antigüedad (`find ... -mtime +7 -delete`) se revisó por sintaxis pero no se pudo probar con backups de más de 7 días reales (obviamente).

## Capturas

_Pendiente: agregar capturas de la ejecución en `capturas/`._

## Licencia

MIT — ver [LICENSE](LICENSE).
