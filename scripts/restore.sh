#!/bin/bash
# FotoMil database restore script
# Usage: ./scripts/restore.sh backups/db_20260328_030000.sql.gz

if [ -z "$1" ]; then
    echo "Usage: $0 <backup_file.sql.gz>"
    echo "Available backups:"
    ls -la "$(dirname "$0")/../backups/db_"*.sql.gz 2>/dev/null
    exit 1
fi

BACKUP_FILE="$1"
CONTAINER="photographer-assistant-web-db-1"
DB_NAME="photographer_assistant"

if [ ! -f "$BACKUP_FILE" ]; then
    echo "ERROR: File not found: $BACKUP_FILE"
    exit 1
fi

echo "WARNING: This will overwrite the current database!"
echo "Restoring from: $BACKUP_FILE"
read -p "Continue? (y/N) " confirm
if [ "$confirm" != "y" ]; then
    echo "Cancelled."
    exit 0
fi

echo "Restoring database..."
gunzip -c "$BACKUP_FILE" | docker exec -i "$CONTAINER" psql -U postgres -d "$DB_NAME"

if [ $? -eq 0 ]; then
    echo "Database restored successfully."
else
    echo "ERROR: Restore failed!"
    exit 1
fi
