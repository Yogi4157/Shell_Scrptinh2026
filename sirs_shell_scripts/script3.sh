#!/bin/bash
#Command substitution mean that execute a command 
#and storing or using its outut in a variable
echo "My hostname is: $(hostname)" #command substitution using $()
echo "My hostname is: `hostname`"  #command substitution using backticks
#Get the current user
echo "Current user is: $(whoami)"