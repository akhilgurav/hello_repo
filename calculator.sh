#simple bash calculator
#!/bin/bash

read -p "enter first number: " num1
read -p "enter secod number: " num2
read -p "enter operator (+, - ,*, /): " op

if [ "$op" == "+" ]; then
	result=$(echo "$num1 + num2" | bc)
	

elif [ "$op" == "-" ]; then
	result=$(echo "$num1 - num2" | bc)
	

elif [ "$op" == "*" ]; then
	result=$(echo "$num1 * num2" | bc)
	
	
elif [ "$op" == "/" ]; then
	if [ "$num2" == "0" ]; then
		echo "error:division by zero!"
		exit 1
 	fi
 	result=$(echo "scale=2; $num1 / $num2" | bc)
 	
 else
 	echo "invalid oertor selected."
 	exit 1
 fi
 
 echo "the result is: $result"
