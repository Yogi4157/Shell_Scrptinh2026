#!/bin/bash
# Script to check the file
LOG_FILE="/var/log/file_check.log"

log(){
    local message="$1"
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $message" | tee -a "$LOG_FILE"
}

ussage() {
    log "Usage: $0 <file_or_dir_path>"
    echo
    log "Example: $0 /etc/hosts"
    exit 1
}



check_root() {
    if [ "$EUID" -ne 0 ]; then
       # echo "ERROR: Please run as root user."
        log "Please run as root user."
        exit 1
    fi
}

check_arguments() {
    if [ $# -ne 1 ]; then
        ussage
    fi
}

check_exists() {
    local path="$1"
    if [ ! -e "$path" ]; then
        log "ERROR: $path does not exist."
        exit 1
    fi
}

#Function to display file type and permissions
check_type() {
    local path="$1"
    echo
    echo "================================================="

    if [ -f "$path" ]; then
        log "$path is a regular file."
    elif [ -d "$path" ]; then
        log "$path is a directory."
    elif [ -L "$path" ]; then
        log "$path is a symbolic link."
    elif [ -b "$path" ]; then
        log "$path is a block device."
    elif [ -c "$path" ]; then
        log "$path is a character device."
    elif [ -p "$path" ]; then
        log "$path is a named pipe (FIFO)."
    elif [ -S "$path" ]; then
        log "$path is a socket."
    else    
        log "$path is of unknown type."
    fi
}

check_permissions() {
    local path="$1"
    echo
    echo "================================================="
    log "Permissions for $path:"
    log "Read permission: $( [ -r "$path" ] && echo "Yes" || echo "No" )"
    log "Write permission: $( [ -w "$path" ] && echo "Yes" || echo "No" )"
    log "Execute permission: $( [ -x "$path" ] && echo "Yes" || echo "No" )"
}

check_file_properties() {
    local path="$1"

    if [ -f "$path" ]; then
        echo
        echo "================================================="
        if [ -s "$path" ]; then
            log "$path is not empty. The file has data"
            log "size of the file is: $(stat -c %s "$path") bytes"
        else
            log "$path is empty. ie The file has no data"
            log "size of the file is: $(stat -c %s "$path") bytes"
        fi
    fi 
}

check_ownership() {
    local path="$1"
    echo
    echo "================================================="
    log "Ownership for $path:"
    log "Owner: $(stat -c %U "$path")"
    log "Group: $(stat -c %G "$path")"
    log "Mode: $(stat -c %A "$path")"
}

check_special_conditions() {
    local path="$1"
    echo
    echo "=================SPECIAL TESTS======================"
    if [ -L "$path" ]; then
        log "$path is a symbolic link."
        log "The link points to: $(readlink "$path")"
    fi
    if [ -O "$path" ]; then
        log "$path is owned by the current user."
    else
        log "$path is not owned by the current user."
    fi
    if [ -G "$path" ]; then
        log "$path is owned by the current user's group."
    else
        log "$path is not owned by the current user's group."
    fi   
}

show_timestamps() {
    local path="$1"
    echo
    log "=================TIMESTAMPS======================"
    log "Timestamps for $path:"
    log "Last access time: $(stat -c %x "$path")"
    log "Last modification time: $(stat -c %y "$path")"
    log "Last status change time: $(stat -c %z "$path")"
}

#Main program starts here
check_root
check_arguments "$@"
path="$1"
check_exists "$path"
log "Checking properties for: $path"
check_type "$path"
check_permissions "$path"
check_file_properties "$path"
check_ownership "$path"
check_special_conditions "$path"
show_timestamps "$path" 

echo
log "===================CHECK COMPLETE SUCCESSFUL======================="

#End of the script



