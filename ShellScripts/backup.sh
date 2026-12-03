
#!/bin/bash
# Author: Aditya | Roll No: 2601730238

# Check if folder argument is provided
if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

# Check if source folder exists
if [ ! -d "$1" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi

# Get source folder details
SOURCE_DIR=$(cd "$1" && pwd)
SOURCE_NAME=$(basename "$SOURCE_DIR")
SOURCE_PARENT=$(dirname "$SOURCE_DIR")

# Create backup directory
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

# Generate timestamp and backup filename
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"

# Create compressed backup
if tar -czf "$BACKUP_FILE" -C "$SOURCE_PARENT" "$SOURCE_NAME"; then
    SIZE=$(du -h "$BACKUP_FILE" | awk '{print $1}')
    echo "Backup created successfully!"
    echo "Backup file: $BACKUP_FILE"
    echo "Backup size: $SIZE"
    echo "[$(date)] SUCCESS: $BACKUP_FILE ($SIZE)" >> "$BACKUP_DIR/backup.log"
else
    echo "Error: Backup creation failed."
    echo "[$(date)] FAILED: $SOURCE_DIR" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
