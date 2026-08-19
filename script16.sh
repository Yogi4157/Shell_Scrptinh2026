#! /bin/bash
#Demonstrate if-else statement in bash
#read a number from user and check if it is positive, negative or zero
echo "Enter a number: "
read num
if [ $num -gt 0 ]
then
    echo "$num is positive"
elif [ $num -lt 0 ]
then
    echo "$num is negative"
else
    echo "$num is zero"
fi