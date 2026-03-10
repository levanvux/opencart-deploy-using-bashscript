#!/usr/bin/env bash

mkdir -p "backup" "backup/full"

DATE=$(date +%F_%H-%M)

tar -czf "backup/full/full_backup_$DATE.tar.gz" "opencart"

echo "Full backup created:"
echo "backup/full/full_backup_$DATE.tar.gz"
