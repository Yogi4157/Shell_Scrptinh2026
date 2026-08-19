#!/bin/bash

echo "=========================================="
echo "        USER ATTRIBUTES"
echo "=========================================="

awk -F: '{
    print "Username :", $1
    print "UID      :", $3
    print "GID      :", $4
    print "Comment  :", $5
    print "Home     :", $6
    print "Shell    :", $7
    print "------------------------------------------"
}' /etc/passwd
#End of the script