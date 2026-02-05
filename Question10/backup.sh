#!/bin/bash

SOURCE_DIR="."
BACKUP_DIR="outputs"
DATE=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="backup_$DATE.tar.gz"

mkdir -p "$BACKUP_DIR"

tar -czf "$BACKUP_DIR/$BACKUP_FILE" explanation.txt backup.sh 2>/dev/null

echo "Backup created:"
echo "$BACKUP_DIR/$BACKUP_FILE"
