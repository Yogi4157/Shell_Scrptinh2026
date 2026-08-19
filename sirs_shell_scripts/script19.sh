#!/bin/bash

read -p "Enter username: " username
if [[ ! "$username" =~ ^[a-zA-Z]+[0-9]*$ ]]; then
        echo "Invalid username. Only alphanumeric characters, dots, underscores, and hyphens are allowed."
   
    fi