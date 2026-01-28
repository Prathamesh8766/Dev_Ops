#!/bin/bash
directoryname="$1"

if [ ! -d "$directoryname" ]; then
    echo "Directory does not exist"
    exit 1
fi

while [ "$(ls -1A "$directoryname" | wc -l)" -ne 0 ]
do
    filecount=$(ls -1A "$directoryname" | wc -l)
    echo "The number of files: $filecount"
    sleep 2
done

echo "Directory is now empty"


