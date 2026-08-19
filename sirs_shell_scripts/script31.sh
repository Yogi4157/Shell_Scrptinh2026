#!/bin/bash
#using for loop, retrieve server list from servers.txt and check if remote server is up or down using ping command. 
for server in $(cat servers.txt); do
    (
    for f in /home/ansible/Shell_Scripting/*.sh; do #Inner for loop begins
    (
    if scp $f "$server":/root/ &>> /root/scp.log; then
        echo "Copy $server - File: $f - SUCCESS"
    else
        echo "Copy $server - File: $f - FAIL"
    fi
    ) &
    done #inner for loop
    wait
    ) &

done   #out for loop 
wait #this keyword will make the script to wait till backgroud jobs complete
echo "All servers Completed"
#End of the script