#! /bin/bash 

read -sp "provide the password for the user $1: " password
echo $password | passwd --stdin $1 > /dev/null 2>&1
echo "Password updated successfully for user $1"

#End of the script