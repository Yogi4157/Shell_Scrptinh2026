#!/bin/bash
#using for loop, relative server list from servers.txt and check if remote server is up or down and save the output to a log file
for server in $(cat servers.txt); do
    if ping -c 1 "$server" &> /dev/null; then
        echo  "Server $server is UP" 
    else
        echo "Server $server is DOWN" 
    fi
done