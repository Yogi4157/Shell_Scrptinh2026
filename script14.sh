#! /bin/bash
#Demonstrate string comparision operators in bash
#Read two strings from user and compare them using string comparision operators
echo "Enter first string: "
read a
echo "Enter second string: "
read b
[ "$a" = "$b" ] && echo "$a is equal to $b"
#test $a = $b && echo "$a is equal to $b"
[ "$a" != "$b" ] && echo "$a is not equal to $b"
#test $a != $b && echo "$a is not equal to $b"
[ -z "$a" ] && echo "First string is empty"
#test -z $a && echo "First string is empty"
[ -n "$b" ] && echo "Second string is not empty"
#test -n "$b" && echo "Second string is not empty"