#!/bin/bash
#using for loop, retrieve server list from servers.txt and check if remote server is up or down using ping command. 
for server in $(cat servers.txt); do
    (
    if ping -c 10 "$server" &> /dev/null; then
        echo "Server $server is UP"
    else
        echo "Server $server is DOWN"
    fi
    ) &
done
wait #this keyword will make the script to wait till backgroud jobs complete
echo "All servers Completed"
#End of the script

#wait: when you start doing parallel/background execution in shell, wait makes the Bash script wait for background
#processes/jobs to finish.
