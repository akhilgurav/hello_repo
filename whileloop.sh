#!/bin/bash


			 
fact=1
read -p "Enter a number:" num
for [ i=num; i<=num, i-- ]
do
	fact=$( $fact * $i )
done
echo " $fact"
