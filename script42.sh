#!/bin/bash

server="192.168.1.49"

until ssh -i ~/.ssh/id_ed25519 \
          -o ConnectTimeout=5 \
          -o BatchMode=yes \
          "$server" exit 2>/dev/null
do
    echo "Waiting for server to become accessible..."
    sleep 15
done

echo "Server is now accessible."