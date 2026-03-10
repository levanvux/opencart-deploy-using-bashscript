#!/usr/bin/env bash

mkdir -p "backup" "backup/incremental"
DATE=$(date +%F_%H-%M)

tar -czf "backup/incremental/incremental_backup_$DATE.tar.gz" --listed-incremental="backup/snapshot.file" "opencart"

echo "Incremental backup created:"
echo "backup/incremental/incremental_backup_$DATE.tar.gz"
