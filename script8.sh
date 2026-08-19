#!/bin/bash
echo "Available users in the system are:"
awk -F: '$3 >= 1000 { print $1 }' /etc/passwd
read -p "Enter the username to change the password : " username
read -sp "Enter the new password for $username: " password
# Change the password for the user
echo "$username:$password" | chpasswd 
#End of the script