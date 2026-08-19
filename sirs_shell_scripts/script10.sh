#!/bin/bash
function list_user() {
    echo "Available users in the system are:"
    awk -F : '$3 >= 1000 {print $1}' /etc/passwd
}

function set_password() {
    read -sp "Enter the new password for the user $1: " password
    echo $password | passwd --stdin $1 > /dev/null 2>&1
    echo
    echo "Password updated successfully for the user $1"
}
#Main program starts here
list_user #calling the function to list users
read -p "Enter the username to set password: " username
echo "Setting up the password for the user $username"
set_password $username #calling the function to set password for the user
#End. 