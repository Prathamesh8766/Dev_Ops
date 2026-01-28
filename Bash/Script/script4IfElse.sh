#!/bin/bash
my_val1=2000
my_val2=500
if [ $my_val1 -lt 3000 ]; then
	echo "if condition is true"
fi

echo "This is for elif:"

if [ $myval2 -eq 1000 ]; then
	echo "if condition is ture"
elif [ $my_val2 -gt 100 ]; then
	echo "elif condition is true"
else
	echo "else is true"
fi	

echo "This is for else:"

if [ $myval2 -eq 1000 ]; then
        echo "if condition is ture"
elif [ $my_val2 -gt 1000 ]; then
        echo "elif condition is true"
else
        echo "else is true"
fi
