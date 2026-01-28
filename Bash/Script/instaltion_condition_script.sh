#!/bin/bash

command_name=$1

if command -v "$command_name" &> /dev/null; then
    echo "Command '$command_name' exists"
    exit 0
else
    echo "Command '$command_name' does not exist"
    exit 1
fi
	
