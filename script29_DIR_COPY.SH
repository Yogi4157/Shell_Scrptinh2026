#!/bin/bash

LOCAL_DIR="/root/Shell_Scripting"
REMOTE_PATH="/root/"

while read -r REMOTE_USER
do
    REMOTE_SERVER=$(awk -v name="$REMOTE_USER" '$2 == name {print $1}' /etc/hosts)

    if [ -z "$REMOTE_SERVER" ]; then
        echo "$REMOTE_USER - IP not found"
        continue
    fi

    echo "Copying directory to root@$REMOTE_SERVER"

    if scp -r -o ConnectTimeout=3 "$LOCAL_DIR" "root@$REMOTE_SERVER:$REMOTE_PATH" < /dev/null; then
        echo "$REMOTE_USER - Directory copied successfully"
    else
        echo "$REMOTE_USER - Directory copy failed"
    fi

done < server.txt