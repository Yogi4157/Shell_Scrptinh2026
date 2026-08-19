#General list
#for x in a b c d 
#Files
#for file in *.sh
#C-Style - Numbers
#for ((i=1;i<=10;i++))
#for ((i=10;i>=0;i--))
#for ((i=0;i<=20;i=+5))
#iterate through positinal parameters 
#for i # if no in and items, it assumes positional parameters
# do
#  echo $i
#done

#!/bin/bash
#Demonstrate for loop c-Style
for ((i=1;i<=10;i++))
do
  echo $i
done
