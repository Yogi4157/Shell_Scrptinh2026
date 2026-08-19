#!/bin/bash
#Read and print an array
declare -a a
read -p "Enter the size of an array:" n
for ((i=0;i<n;i++))
do
   read -p "Enter element:$i:" a[$i]
done

#Print the Array
for ((i=0;i<n;i++))
do
   echo "Element:$i:" ${a[$i]}
done

#You can also print like below
echo "${a[@]}"
