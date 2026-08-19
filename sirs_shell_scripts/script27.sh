#!/bin/bash
# Script to check the file
LOG_FILE="/var/log/server_stat.log"

log(){
    local message="$@"
    echo "$message" | tee -a "$LOG_FILE"
}

collect_stats(){
   # collect remote servers uptime and df -h command output and save it to a log file
   for server in $(cat servers.txt); do
      log "Collecting stats from $server"
      log $(ssh -o BatchMode=yes student@"$server" "uptime; df -h") 
   done
}

# Main execution
collect_stats

#End of the script

