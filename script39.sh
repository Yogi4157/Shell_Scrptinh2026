#!/bin/bash
#check if variable is set with or not
x=10
if [ -v x ]; then
    echo "Variable x is set with a value and its value is $x"
else
    echo "Variable x is set with a value and its value is $x"
fi
unset x
echo "Testing After unset x
if [ -v x ]; then
    echo "Variable x is set with a value and its value is $x"
else
    echo "VAriable x is unset or undefined"
fi
