#!/bin/bash
# Author: Mayank Prasad

if [ $# -eq 0 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SRC="$1"

if [ ! -d "$SRC" ]; then
    echo "Error: Folder '$SRC' does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +%Y-%m-%d_%H-%M-%S)
FILENAME="backup_${TIMESTAMP}.tar.gz"
FILEPATH="$BACKUP_DIR/$FILENAME"

if tar -czf "$FILEPATH" -C "$(dirname "$SRC")" "$(basename "$SRC")"; then
    SIZE=$(du -h "$FILEPATH" | cut -f1)
    echo "Backup successful!"
    echo "File: $FILENAME"
    echo "Size: $SIZE"
    echo "$TIMESTAMP - SUCCESS - $FILENAME ($SIZE)" >> "$BACKUP_DIR/backup.log"
else
    echo "Backup failed!"
    echo "$TIMESTAMP - FAILED - $SRC" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
