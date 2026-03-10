#!/usr/bin/env bash

TARGET="opencart"

total_files=$(find "$TARGET" -type f | wc -l)
total_dirs=$(find "$TARGET" -type d | wc -l)

echo "Total files: $total_files"
echo "Total directories: $total_dirs"

echo "=============================="
echo "File type distribution:"
echo "Ext | Count | Size"
find "$TARGET" -type f | sed -n 's/.*\.//p' | sort | uniq | while read ext 
do  
  count=$(find "$TARGET" -type f -name "*.$ext" | wc -l)
  size=$(find "$TARGET" -type f -name "*.$ext" -exec du -cb {} + 2>/dev/null | tail -1 | awk '{print $1}')
  echo "$ext | $count | $size bytes"
done
