#!/bin/bash
echo "Now I will try variable."
threshold=90
User=$(whoami)
echo 'In single quotes yyou can not access variables $threshold'
echo "In double quote you can access variables $threshold"
echo "The user of the pc is $User"
echo "The pc name is $(hostname)"

