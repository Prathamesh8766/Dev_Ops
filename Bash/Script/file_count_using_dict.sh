#!/bin/bash

read -p "Enter directory name: " directory

# Check if directory exists
if [[ ! -d "$directory" ]]; then
    echo "Directory does not exist"
    exit 1
fi

file_count() {
	local dir=$1
	total=0
	declare -A file_dict

	while IFS= read -r file; do # IFS it prevent word spliting
		((total++))
		ext="${file##*.}" # ##* this we can just extention form the file variable
		if [[ "$file" == "$ext" ]]; then
			ext="no_extention"
		fi
		((file_dict["$ext"]++))
	done < <(find "$dir" -type f)
	echo "Total files: $total"
	
	for k in "${!file_dict[@]}"; do
		echo "$k : ${file_dict[$k]}"
	done

}

file_count "$directory"
