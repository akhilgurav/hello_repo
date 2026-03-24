#!/bin/bash

read -p "Enter a num : " num
if [ $num -gt 0 ]; then
	echo "The number $num is positive."
elif [ $num -lt 0 ]; then
	echo "The number $num is negative. "
else
	echo "the number is zero "
fi
