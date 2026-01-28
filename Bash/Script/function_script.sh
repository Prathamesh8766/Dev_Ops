#!/bin/bash
square() {
	read num
	sq=$((num*num))
	#1 echo "Square of $num is $sq"
	#2 echo $sq
	return $sq

}

#2 r1=$( square )

# 2echo "Square is $r1"

square 
r1=$?
echo "Square is $r1"
