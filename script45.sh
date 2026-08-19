#!/bin/bash
PS3="Please select an option: "
select option in \
    "System Information" \
    "Memory usage" \
    "Disk usage" \
    "Running processes" \
    "Exit"
do
    case $REPLY in
        1)
            echo "============ System Information ============"
            hostname
            uname -r
            uptime
            ;;

        2)
            echo "============ Memory Usage ============"
            free -h
            ;;

        3)
            echo "============ Disk Usage ============"
            df -h
            ;;

        4)
            echo "============ Running Processes ============"
            ps -ef
            ;;

        5)
            echo "Exiting...."
            break
            ;;

        *)
            echo "Invalid option. Please select a valid option."
            ;;
    esac
done