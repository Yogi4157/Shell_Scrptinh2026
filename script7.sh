#! /bin/bash
echo "Hostname: $(hostname)"
echo "IP Address: $(hostname -I)"
echo "Current User: $(whoami)"
echo "Current Date: $(date)"
echo "Current Directory: $(pwd)"
echo "OS Version: $(cat /etc/os-release | grep PRETTY_NAME | cut -d '=' -f2)"
#End of the script