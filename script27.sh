#!/bin/bash
# Script to check the file
LOG_FILE="/var/log/sys_status.log"

log(){
    local message="$1"
    echo "$message" | tee -a "$LOG_FILE"
}

collect_status(){
    #collect remote servers uptime and df -h command output and save it to a log file
    for server in ${servers[@]}; do
        log "Collecting status from $server"
        log "$(ssh "$server" "uptime; df -h")"
    done
}

#Main excution 
collect_status
