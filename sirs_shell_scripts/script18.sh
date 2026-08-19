#!/bin/bash
#Demonstrate regular expression matching in bash
#Read a string from user and check if it matches a regular expression
echo "Enter a string: "
read str
if [[ $str =~ ^[a-zA-Z]+$ ]]  # =~ is used for regex matching in bash
                              # + tells that the preceding character class [a-zA-Z] can occur one or more times
                              # * tells that the preceding character class [a-zA-Z] can occur zero or more times
                              # ^ tells that the match must start at the beginning of the string
                              # $ tells that the match must end at the end of the string
then
    echo "$str contains only alphabets."
else
    echo "$str contains non-alphabet characters."
fi
