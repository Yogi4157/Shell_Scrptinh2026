#!/bin/bash
#Read username from keyboard and verify if it exists in the system
read -p "Enter username to check: " username    
if [ ! -z "$username" ]
then
   # grep -w ^$username /etc/passwd > /dev/null
   # if [ $? -eq 0 ] #check the exit status of the last command.
    if [ -n "$(getent passwd "$username")" ]
    then
        echo "User $username exists in the system."
    else
        echo "User $username does not exist in the system."
    fi
else
    echo "No username entered. Please provide a valid username."
fi
