#!/bin/bash
#Demonstrate Arithmetic comparison Operators in bash
#Read two numbers from user and compare them using arithmetic comparison operators
echo "Enter first number: "
read a
echo "Enter second number: "
read b  
[ $a -eq $b ] && echo "$a is equal to $b"
#(( a == b )) && echo "$a is equal to $b"
#test $a -eq $b  && echo "$a is equal to $b"
[ $a -ne $b ] && echo "$a is not equal to $b"
#(( a != b )) && echo "$a is not equal to $b"
[ $a -gt $b ] && echo "$a is greater than $b"
#(( a > b )) && echo "$a is greater than $b"
[ $a -lt $b ] && echo "$a is less than $b"
#(( a < b )) && echo "$a is less than $b"
[ $a -ge $b ] && echo "$a is greater than or equal to $b"
#(( a >= b )) && echo "$a is greater than or equal to $b"
[ $a -le $b ] && echo "$a is less than or equal to $b"
#(( a <= b )) && echo "$a is less than or equal to $b"
