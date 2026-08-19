#!/bin/bash
#Read and print an array
declare -a a
echo "Enter Array elements one by one. End with Enter key"
val="Red"
i=0
while [ -n "$val" ]
do
   read -p "Enter element:$i:" val
   a[$i]=$val
   ((i++))
done

#You can also print like below
echo "${a[@]}"