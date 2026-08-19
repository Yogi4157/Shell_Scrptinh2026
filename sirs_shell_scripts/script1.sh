#!/bin/bash  
# This above tells you are using /bin/bash shell to run this script
echo "Hello, World!"  # This line prints "Hello, World!" to the terminal
#This is comment line, it will not be executed
echo -e "Line1 \nLine2 \nLine3"

#Read input from user
echo "Enter your name: "
read name  # This line reads input from the user and stores it in the variable 'name'
echo "Hello, $name!"  # This line prints a greeting message using the user's input

