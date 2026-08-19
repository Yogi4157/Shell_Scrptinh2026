#!/bin/bash
choice=0
while ["$choice" -eq 4 ]
do
echo
echo "1. show hostname"
echo "2. show uptime"
echo "3. show disk usage"
echo "4. Exit"
read -p "enter choice: " choice
case $choice in
1)
    hostname
    ;;
2)
    uptime
    ;;
3)
    df -h
    ;;
*)
    echo "Invalid Choice"
    ;;
esac