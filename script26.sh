#!/bin/bash
#Demonstrate loop control statements in bash
#List logical volumes and its lvs in the system

for vg in $(vgs --noheadings | awk '{print $1}') 
do
    echo "VG Name: $vg"
    echo "Logical Volumes in the VG: $vg are:"
    lvs $vg --noheadings | awk '{print $1}'
done
