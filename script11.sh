#! /bin/bash
function list_users() {
    echo "Available users in the system are:"
    awk -F: '$3 >= 1000 { print $1 }' /etc/passwd
}

function set_password() {
    read -sp "Enter the new password for $1: " password
    echo "$password" | passwd --stdin $1 > /dev/null 2>&1
    echo "Password updated successfully for user $1"
}
#Main program starts here 
list_users #calling the function to list users
read -p "Enter the username to change the password : " username
set_password $username #calling the function to set password for the user
#End of the script