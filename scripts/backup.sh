#!/bin/bash
# FotoMil database backup script
# Usage: ./scripts/backup.sh
# Cron: 0 3 * * * /path/to/photographer-assistant-web/scripts/backup.sh

BACKUP_DIR="$(dirname "$0")/../backups"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
CONTAINER="photographer-assistant-web-db-1"
DB_NAME="photographer_assistant"
KEEP_DAYS=30

mkdir -p "$BACKUP_DIR"

echo "[$(date)] Starting backup..."

# Dump database
docker exec "$CONTAINER" pg_dump -U postgres "$DB_NAME" | gzip > "$BACKUP_DIR/db_${TIMESTAMP}.sql.gz"

if [ $? -eq 0 ]; then
    SIZE=$(du -h "$BACKUP_DIR/db_${TIMESTAMP}.sql.gz" | cut -f1)
    echo "[$(date)] Database backup complete: db_${TIMESTAMP}.sql.gz ($SIZE)"
else
    echo "[$(date)] ERROR: Database backup failed!"
    exit 1
fi

# Copy storage volume (images)
docker cp "$CONTAINER":/app/storage "$BACKUP_DIR/storage_${TIMESTAMP}" 2>/dev/null
if [ -d "$BACKUP_DIR/storage_${TIMESTAMP}" ]; then
    tar -czf "$BACKUP_DIR/storage_${TIMESTAMP}.tar.gz" -C "$BACKUP_DIR" "storage_${TIMESTAMP}"
    rm -rf "$BACKUP_DIR/storage_${TIMESTAMP}"
    SIZE=$(du -h "$BACKUP_DIR/storage_${TIMESTAMP}.tar.gz" | cut -f1)
    echo "[$(date)] Storage backup complete: storage_${TIMESTAMP}.tar.gz ($SIZE)"
fi

# Remove old backups
find "$BACKUP_DIR" -name "*.gz" -mtime +${KEEP_DAYS} -delete
echo "[$(date)] Cleaned backups older than ${KEEP_DAYS} days"

echo "[$(date)] Backup finished"
