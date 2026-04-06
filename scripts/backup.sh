#!/bin/bash

SOURCE="/home/ubuntu/projects"
DEST="/home/ubuntu/backups"
DATE=$(date +%Y-%m-%d_%H-%M-%S)

mkdir -p $DEST
tar -czf $DEST/backup_$DATE.tar.gz $SOURCE

echo "Backup completed successfully."
