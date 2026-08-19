#! /bin/bash
awk -F: '{print $1}' /etc/passwd
#End of the script