#!/bin/bash

LOCAL_FILE="/root/Shell_Scripting/script22.sh"
REMOTE_PATH="/root/Shell_Scripting/"

while read -r REMOTE_USER
do
    REMOTE_SERVER=$(awk -v name="$REMOTE_USER" '$2 == name {print $1}' /etc/hosts)

    if [ -z "$REMOTE_SERVER" ]; then
        echo "$REMOTE_USER - IP not found in /etc/hosts"
        continue
    fi

    echo "========================================"
    echo "Copying $LOCAL_FILE to root@$REMOTE_SERVER"
    echo "========================================"

    scp -o ConnectTimeout=3 "$LOCAL_FILE" "root@$REMOTE_SERVER:$REMOTE_PATH" < /dev/null

    if [ $? -eq 0 ]; then
        echo "$REMOTE_USER - File copied successfully"
    else
        echo "$REMOTE_USER - File copy failed"
    fi

done < server.txt