#!/bin/bash
function list_user() {
    echo "Available users in the system are:"
    awk -F : '$3 >= 1000 {print $1}' /etc/passwd
}
list_user
read -p "Enter the username to check is properties: " username
echo "Setting up the password for the user $username"
read -sp "Enter the new password for the user $username: " password
echo $password | passwd --stdin $username > /dev/null 2>&1
echo "Password updated successfully for the user $username"
#End.