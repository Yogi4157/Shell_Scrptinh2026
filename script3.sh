#! /bin/bash
# Command substitution mean that excute a command and storing or
#using its output in a variable
echo "My hostname is: $(hostname)" #command substitution using $()
echo "My IP address is: `hostname -I`"#command substitution using backticks
#Get the currrent user
echo "Current user is: $(whoami)"
#End of the script