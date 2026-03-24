#!/bin/bash

a=0
b=1

for i in {1..10}
do
	echo -n "$a"
	fn=$(( a+b ))
	a=$b
	b=$fn
done
echo " "


		 
	
