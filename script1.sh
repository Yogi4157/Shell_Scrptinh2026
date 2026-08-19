#!/bin/bash
# This above tells you are using /bin/bash shell to run this script
echo "Hello World" #this line prints Hello World to the console
# This is a comment line 
name="Yogesh"
echo "Hello $name"
#Read input from user
 
echo "Hostname: $(hostname)"
echo "IP Address: $(hostname -I)"
echo "Current User: $(whoami)"
echo "Current Date: $(date)"
echo "Current Directory: $(pwd)"
echo "Enter 3 values:"
read x y z
echo "Value of x = $x"
echo "Value of y = $y"
echo "Value of z = $z"
#End of the script