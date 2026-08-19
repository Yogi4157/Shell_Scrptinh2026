#!/bin/bash

REMOTE_DIR="/root/Shell_Scripting"

while read -r REMOTE_USER
do
    REMOTE_SERVER=$(awk -v name="$REMOTE_USER" '$2 == name {print $1}' /etc/hosts)

    if [ -z "$REMOTE_SERVER" ]; then
        echo "$REMOTE_USER - IP not found"
        continue
    fi

    echo "Deleting directory from root@$REMOTE_SERVER"

    if ssh -n -o ConnectTimeout=3 "root@$REMOTE_SERVER" "rm -rf '$REMOTE_DIR'"; then
        echo "$REMOTE_USER - Directory deleted successfully"
    else
        echo "$REMOTE_USER - Directory deletion failed"
    fi

done < server.txt