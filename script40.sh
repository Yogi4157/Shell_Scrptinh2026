#!/bin/bash
#Read and print an array
#declare -a a
#Function to read an array
read_array() {
local -n a=$1
echo "Enter Array elements one by one. End with Enter key"
val="Red"
while [ -n "$val" ]
do
   read -p "Enter element... End with enter key:" val
   a+=($val) #Add the elements to the array
done
}
#Function to print the array
print_array(){
local -n a=$1
#You can also print like below
#echo "Array Length:${#a[@]}"
echo -e "Array Elements are:${a[@]}"
}
#function to print sum of an array
print_sum(){
local -n a=$1
local sum=0
local i
for i in ${a[@]}; do
   ((sum += $i))
done
echo "The sum of Array Elements are: $sum"
}
#main program starts here
read -p "How many Arrays You want to process?:" n
for ((i=1;i<=n;i++))
do
  declare -a "arr$i"
  read_array "arr$i"
done
echo "Print Given Arrays:"
for ((i=1;i<=n;i++))
do
  echo "ARRAY arr$i :"
  print_array "arr$i"
done
for ((i=1;i<=n;i++))
do
  echo "SUM of Elements in arr$i :"
  print_sum "arr$i"
done
#End