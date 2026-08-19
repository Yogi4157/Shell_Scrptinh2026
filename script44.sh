#!/bin/bash 
#Demonstrate selet state
#selet loop is main used to create a simple menu from which user can select an option.
#useful for adminstration scripts where you want to present a list of options to the user.

select choice in Linux Ansible Docker Kubernetes Jenkins exit
do
  echo "You selected: $choice"
  echo "Selected Number is: $REPLY" #REPLY is a veriable where bash stores the number of selected option.
  if [ "$choice" = "exit" ]; then
    echo "Exiting the menu."
    break #Breaks for loops
  fi
done
#End of script