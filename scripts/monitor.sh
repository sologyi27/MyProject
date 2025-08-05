#!/bin/bash
read -p "Enter directory to monitor : " dir
if [ -d "$dir" ]; then
echo "Monitoring $dir ...."
count =0
for file in "$dir"/*.txt; do
if [ -f  "$file"]; then
echo "Files: $file, size: $(wc -c < "$file") bytes"
	((count++))
	fi
 done
echo "Found $count text files "
else
	echo "Directory not found!"
	fi

