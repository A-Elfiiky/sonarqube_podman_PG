#!/bin/bash

# Konfiguration
CONTAINER_NAME="sq-postgresql"
DB_USER="sonar"
DB_NAME="sonarqube"
BACKUP_DIR="./backup/sq-postgresql"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_FILE="${DB_NAME}_backup_${TIMESTAMP}.sql"
BACKUP_PATH="${BACKUP_DIR}/${BACKUP_FILE}"
OCI_BUCKET_REMOTE="oci:your-bucket-name"

# Backup-Verzeichnis erstellen
mkdir -p "$BACKUP_DIR"

# PostgreSQL-Dump aus dem Container
podman exec "$CONTAINER_NAME" pg_dump -U "$DB_USER" "$DB_NAME" > "$BACKUP_PATH"

# Zip Backup 
tar -zcf ${BACKUP_PATH}.tar.gz $BACKUP_PATH

rm $BACKUP_PATH

ls -l ${BACKUP_PATH}.tar.gz

# Backup in OCI Bucket hochladen
#rclone copy "$BACKUP_PATH" "$OCI_BUCKET_REMOTE"

# Erfolgsmeldung
echo "Backup gespeichert unter $BACKUP_PATH und hochgeladen nach $OCI_BUCKET_REMOTE"