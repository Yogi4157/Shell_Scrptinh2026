#!/bin/bash
read -sp "Provide the password for the user $1: " password
echo $password | passwd --stdin $1 > /dev/null 2>&1
#End of the script
