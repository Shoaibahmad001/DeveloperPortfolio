# NAME : SHOAIB AHMAD
# Check whether an argument was provided
if [ $# -ne 1 ]; then
    echo "Usage: $0 <source_directory>"
    exit 1
fi

SOURCE_DIR="$1"

# Check whether the directory exists
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Source directory does not exist."
    exit 1
fi

# Get absolute path and directory name
SOURCE_DIR=$(realpath "$SOURCE_DIR")
DIR_NAME=$(basename "$SOURCE_DIR")
PARENT_DIR=$(dirname "$SOURCE_DIR")

# Create backup directory
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

# Generate timestamp
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")

# Create archive filename
BACKUP_FILE="$BACKUP_DIR/${DIR_NAME}_${TIMESTAMP}.tar.gz"

# Create compressed backup
if tar -czf "$BACKUP_FILE" -C "$PARENT_DIR" "$DIR_NAME"; then

    FILE_SIZE=$(du -h "$BACKUP_FILE" | awk '{print $1}')

    echo "Backup created successfully!"
    echo "Backup file: $BACKUP_FILE"
    echo "Backup size: $FILE_SIZE"

    echo "[$(date)] SUCCESS: $BACKUP_FILE ($FILE_SIZE)" >> "$BACKUP_DIR/backup.log"

else
    echo "Backup failed!"

    echo "[$(date)] FAILED: $SOURCE_DIR" >> "$BACKUP_DIR/backup.log"

    exit 1
fi
