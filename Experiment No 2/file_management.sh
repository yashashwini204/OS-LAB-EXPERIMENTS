#!/bin/bash

source="Source"
backup="Backup"
count=0

if [ ! -d "$backup" ]
then
    mkdir "$backup"
    echo "Backup directory created"
fi

for file in "$source"/*.txt
do
    if [ -f "$file" ]
    then
        if cp "$file" "$backup/"
        then
            echo "Copied: $file"
            count=$((count+1))
        fi
    fi
done

echo "Total files copied: $count"

