#!/bin/bash
echo "My hostname is: $(hostname)" 
echo "My Kernel version is: $(uname -r)"
echo "My OS is: $(uname)"
echo "My current logged in user is: $(logname)"
echo "My current user is: $USER"
echo "My current working directory is: $PWD"  
echo "OS version is: $(cat /etc/os-release | grep PRETTY_NAME | cut -d '=' -f2)"  
#End


