#!/bin/bash
read command_name
if command -v "$command_name" &> /dev/null; then
	echo "Command '$command_name'  exist."
	exit 1
else 
	echo "Command '$command_name' dose not exist."
	read -p "Do you want to install command y/n: " res
	

	if [ "$res" = "y" ]; then
		sudo pacman -S "$command_name"
		echo "You can use $command_name."
	else
		echo "Installation cancelled."	
	fi
fi
