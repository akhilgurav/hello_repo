
#!/bin/bash

read -p "Enter the filename " filename

echo " Line" 
wc -l $filename

echo "Words" 
wc -w $filename

echo " Characters"
wc -c $filename


