#!/bin/bash
directory=$1
if [ ! -d "$directory" ]; then
	echo "Directory not exist $directory"
	exit 1
fi	
for file in "$directory"/*.txt
do
	[ -e "$file" ] || continue	
	line=$( wc -l  < $file )
	echo "Number of lines in $file and $line."
	echo "Number of lines in $line " >> $file
done
echo "Don"
