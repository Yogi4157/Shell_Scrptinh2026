#!/bin/bash
#Demonstrate Array variable in bash shell
declare -a servers  # where -a tells that it is an array variable; this optional.
declare -a packages
packages=("httpd" "vim" "wget" "git")
#index 0 --> First Element
#index 1 --> Second Element
#@ or *: To list all elements


server1="web01"
server2="web02"
server3="web03"
server4="web04"

#use Array
servers=("web01" "web02" "web03" "web04")

echo ${servers[@]}
echo ${servers[0]}
echo ${#servers[@]}  #print the array length 
echo ${servers[*]} 


for host in "${servers[@]}"; do
    echo "Server is: $host"
done

echo "${!servers[@]}"  #print array indexing such as 0 1 2 3 etc.,

for i in "${!servers[@]}"
do
  echo "Index = $i"
  echo "Value = ${servers[$i]}"
done

for ((i=0;i<${#servers[@]};i++))
do
  echo "Index=$i and Value=${servers[$i]}"
done

#use read statement to read an array like below
#[root@test Shell_Scripting]# read -a s
#10 20 30 40 50 60 70 80 90
#[root@test Shell_Scripting]# echo ${s[@]}
#10 20 30 40 50 60 70 80 90
#[root@test Shell_Scripting]# echo ${#s[@]}
#[root@test Shell_Scripting]#