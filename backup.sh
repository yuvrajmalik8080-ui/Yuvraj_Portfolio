#!/bin/bash
# Author: Yuvraj Malik (Roll No: 2601730218)
# Description: Creates a timestamped compressed backup of a target folder.

# Check if an argument is provided
if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

# Check if the provided folder exists
if [ ! -d "$1" ]; then
    echo "Error: Folder '$1' does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$BACKUP_DIR/backup_${TIMESTAMP}.tar.gz"

# Create compressed backup archive (excluding .git to keep it clean)
tar --exclude='.git' -czf "$BACKUP_FILE" "$1"

# Print success message with size
SIZE=$(du -sh "$BACKUP_FILE" | awk '{print $1}')
echo "Success! Backup created at: $BACKUP_FILE (Size: $SIZE)"

# Append log line to backup.log
echo "$(date '+%Y-%m-%d %H:%M:%S') - SUCCESS: Created $BACKUP_FILE (Size: $SIZE)" >> "$BACKUP_DIR/backup.log"