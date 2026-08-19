#!/bin/bash
#using for loop, retrieve server list from servers.txt and check if remote server is up or down using ping command. 
for server in $(cat servers.txt); do
    (
    if scp /etc/yum.repos.d/local.repo "$server":/root/trainer_local.repo &> /root/scp.log; then
        echo "Copy $server - SUCCESS"
    else
        echo "Copy $server - FAIL"
    fi
    ) &
done    
wait #this keyword will make the script to wait till backgroud jobs complete
echo "All servers Completed"
#End of the script