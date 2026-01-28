#!/bin/bash
./instaltion_condition_script.sh top
status=$?
if [ $status -eq 0 ]; then
	echo "The package is exist."
else
	echo "The package is notexist. Need to install."
fi
