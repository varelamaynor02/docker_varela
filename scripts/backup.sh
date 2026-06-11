#!/bin/bash
# 1. Ir a la carpeta raíz del proyecto
cd /home/alumno1/proyecto_mysql

# 2. Cargar las variables del archivo .env
set -a
source .env
set +a

# 3. Definir variables de respaldo
BACKUP_DIR="/home/alumno1/proyecto_mysql/backups"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
FILENAME="$BACKUP_DIR/backup_$TIMESTAMP.sql"

# Asegurar que la carpeta existe
mkdir -p $BACKUP_DIR

# 4. Ejecutar el backup
docker compose exec -T db mysqldump -u$DB_USER -p$DB_PASS $DB_NAME > "$FILENAME"

# 5. Limpieza
find "$BACKUP_DIR" -type f -name "*.sql" -mtime +7 -delete

echo "Backup finalizado: $FILENAME"
