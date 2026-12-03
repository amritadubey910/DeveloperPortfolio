
#!/bin/bash

# Author: Amrita Dubey
# Roll Number: 2601730049
# Purpose: Create compressed folder backups

if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE="$1"

if [ ! -d "$SOURCE" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"

mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

FILENAME="backup_${TIMESTAMP}.tar.gz"

tar -czf "$BACKUP_DIR/$FILENAME" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"

if [ $? -eq 0 ]; then
    SIZE=$(du -h "$BACKUP_DIR/$FILENAME" | cut -f1)

    echo "Backup created successfully!"
    echo "Backup File: $FILENAME"
    echo "Backup Size: $SIZE"

    echo "$TIMESTAMP - SUCCESS - $FILENAME - $SIZE" >> "$BACKUP_DIR/backup.log"
else
    echo "Error: Backup failed."

    echo "$TIMESTAMP - FAILED - $SOURCE" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
