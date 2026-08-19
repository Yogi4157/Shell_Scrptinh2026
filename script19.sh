#!/bin/bash 

read -p "Enter username : " username
if [[ ! "username" =~ ^[a-zA-Z0-9._-]+$ ]]; then
    echo "Invalid username. Only alphanumeric characters, dots, underscores, and hyphens are allowed."
    exit 1
fi
