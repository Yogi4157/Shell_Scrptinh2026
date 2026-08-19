#!/bin/bash
#Read and print an array
declare -a a
echo "Enter Array elements one by one. End with Enter key"
val="Red"
i=0
while :  #this is same as while true
do
   read -p "Enter element:$i:" val
   if [ -n "$val" ]
   then
    a[$i]=$val
    ((i++))
   else
    break  #breack the while loop
   fi
done

#You can also print like below
echo "${a[@]}"