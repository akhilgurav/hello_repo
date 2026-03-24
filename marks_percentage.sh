#!/bin/bash

count_distinction=0
count_first_class=0
count_passed=0
count_failed=0
total_student=0
total_marks=0
marks=0

#read -p "Enter the marks" marks

while [ "$marks" -ne -999 ]; do
	
	read -p "Enter the marks" marks
	if [ "$marks" -eq -999 ]; then
		break
	fi
		
	if [ "$marks" -lt 0 ] || [ "$marks" -gt 100 ]; then
		echo " Enter right marks"
		continue
	fi
		
	totalmarks=$(( total_marks + marks ))
	((total_student++))
	
	if [ "$marks" -ge 75 ]; then			
		(( count_distinction++ ))
		(( count_passed++ ))
	elif [ "$marks" -ge 60 ] && [ "$marks" -le 74 ]; then			
		(( count_first_class++ ))
		(( count_passed++ ))
	elif [ "$marks" -ge 35 ] && [ "$marks" -lt 60 ]; then			
		(( count_passed++ ))
	else
		(( count_failed++ ))
	fi
done

	
		count_all_passed=$(( count_distinction + count_first_class + count_passed | bc ))
		avg_pass=$(( count_all_passed / total_student | bc ))
		avg_fail=$(( count_failed / total_student | bc ))
echo " Distinction $count_distinction First class $count_first_class Passed $count_passed Failed $count_failed"
echo "Total marks: $totalmarks   Total no. of Students: $total_student"

echo "Average student passed : $avg_pass  Average student failed: $avg_fail"
