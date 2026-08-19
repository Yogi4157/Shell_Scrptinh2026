#!/bin/bash
#Demonstrate string comparison Operators in bash
#Read two strings from user and compare them using string comparison operators
echo "Enter first string: "
read a
echo "Enter second string: "
read b
[ $a = $b ] && echo "$a is equal to $b"
#test $a = $b  && echo "$a is equal to $b"
(( a == b )) && echo "$a is equal to $b"
[ $a != $b ] && echo "$a is not equal to $b"
#(( a != b )) && echo "$a is not equal to $b"
#test $a != $b  && echo "$a is not equal to $b"
[ -z $a ] && echo "$a is empty"
#test -z $a  && echo "$a is empty"
[ -n $a ] && echo "$a is not empty"
#test -n $a  && echo "$a is not empty"

#End