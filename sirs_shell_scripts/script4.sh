#!/bin/bash
echo "Available users in the system are:"
awk -F : '$3 >= 1000 {print $1}' /etc/passwd
read -p "Enter the username to check is properties: " username
echo "Properties of the user $username are:"
chage -l  $username

#End.
