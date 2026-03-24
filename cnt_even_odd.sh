#!/bin/bash

count_even=0
count_odd=0
for (( i=1; i<=5; i++ ))
	do
		read -p "Enter numbers $i:" num
		if(( i%2==0 ))
		then
			count_even=$(( count_even + 1 ))
		else
			count_odd=$(( count_odd + 1 ))
		fi
	done
echo "Total count is :$count_even $count_odd"
