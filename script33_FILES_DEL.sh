#!/bin/bash

REMOTE_FILE="/root/Shell_Scripting/script22.sh"

while read -r REMOTE_USER
do
    REMOTE_SERVER=$(awk -v name="$REMOTE_USER" '$2 == name {print $1}' /etc/hosts)

    if [ -z "$REMOTE_SERVER" ]; then
        echo "$REMOTE_USER - IP not found in /etc/hosts"
        continue
    fi

    echo "========================================"
    echo "Deleting $REMOTE_FILE from root@$REMOTE_SERVER"
    echo "========================================"

    ssh -n -o ConnectTimeout=3 "root@$REMOTE_SERVER" "rm -rf '$REMOTE_FILE'"

    if [ $? -eq 0 ]; then
        echo "$REMOTE_USER - File deleted successfully"
    else
        echo "$REMOTE_USER - File deletion failed"
    fi

done < server.txt