#!/bin/bash

##atleast 1 parameter is required
if [ $# -ne 1 ]; then
    echo "only one argument is allowed"
    echo "Usage: $0 <directory>"
    exit 1
fi
##check if parameter is a directory 
if [ ! -d "$1" ]; then
    echo "Directory $1 does not exist. Creating it."
    echo "Usage: $0 <directory>"
    exit 1
fi
echo "Directory $1 exists."
echo "lets start"
## start of the script
for file in "$1"/*; do
    if [ -f "$file" ]; then
        echo "File: $file"
        # echo "--------------------"
        # cat "$file"
        # echo "--------------------"
        mv "$file" "$file.txt"
    fi
done
ls -l "$1"