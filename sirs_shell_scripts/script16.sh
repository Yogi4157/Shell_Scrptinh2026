#!/bin/bash
#This script demonstates different ways of declaring variables in bash
#Method 1: Using equal sign without spaces
name1=John
#Method 2: Using declare command
declare name2=Jane
#Method 3: Using export command
export name3=Mike
#Method 4: Using read command to get input from user
read -p "Enter your name: " name4
local name5=David    #Method 5: Using local command. used inside a function to declare a local variable
#Display the values of the variables
echo "Name 1: $name1"
echo "Name 2: $name2"
echo "Name 3: $name3"
echo "Name 4: $name4"
echo "Name 5: $name5"