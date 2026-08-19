#!/bin/bash

read -p "Enter username: " username

if ! [[ "$username" =~ ^[a-z0-9._-]+$ ]]; then
    echo "Invalid username. Use only lowercase letters, numbers, dots, underscores, and hyphens."
fi
