#!/bin/bash
#Demonstrate Associated Arrays
#Create Array       arr=(a b c)
#Access element     ${arr[0]}
#All Elements       ${arr[@]}
#All Indexes        ${!arr[@]}
#Number of
#Elements           ${#arr[@]}
#Length of Element  ${#arr[0]}
#Add Element        arr+=(value)
#Change Element     arr[0]=value
#Delete Element     usent arr[0]
#Declaring Array    declare -a arr
#Declaring
#Associated Array   declare -A arr
#Array slice        ${arr[@]:start:length}

declare -A  student # use -A to declared associated Arrays
#Associative arrays store data as key-value pair
#To work with associative arrays, you need bash version 4+ onwards.
student[name]=Rahul  #here name is key and Rahul is value. Hence key-value pair
student[age]=20
student[course]="Redhat"

#Access the vlues from Associative array
echo "${student[name]}"
echo "${student[age]}"
echo "${student[course]}"

#Loop through keys
echo "Print through loop:"  
for key in "${!student[@]}"
do
   echo "$key = ${student[$key]}"
done





