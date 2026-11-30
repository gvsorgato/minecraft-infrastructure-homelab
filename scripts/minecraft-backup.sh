#!/bin/bash
set -euo pipefail

SOURCE="/opt/minecraft"
DEST="/opt/backups/minecraft"
DATE=$(date +%Y-%m-%d_%H-%M-%S)
FILE="$DEST/minecraft-$DATE.tar.gz"

echo "[$(date)] Starting backup..."

# Restart Minecraft on exit, even if the backup fails
trap 'systemctl start minecraft' EXIT

# Stop the server to ensure file consistency
systemctl stop minecraft

# Compress server files
tar -czf "$FILE.tmp" -C "$SOURCE" .

# Validate archive readability
tar -tzf "$FILE.tmp" > /dev/null
mv "$FILE.tmp" "$FILE"

# Restart the Minecraft server
systemctl start minecraft
trap - EXIT

# Remove old backups
find "$DEST" -type f -name "minecraft-*.tar.gz" -mtime +6 -delete

echo "[$(date)] Backup completed: $FILE"
