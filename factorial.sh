#!/bin/bash

read -p "Enter a number: " num
fact=1

# Factorial is only for non-negative integers
if [ $num -lt 0 ]; then
    echo "Factorial is not defined for negative numbers."
else
    # Loop from the number down to 1
    for (( i=1; i<=num; i++ ))
    do
        fact=$(( fact * i ))
    done

    echo "The factorial of $num is: $fact"
fi
 
	
