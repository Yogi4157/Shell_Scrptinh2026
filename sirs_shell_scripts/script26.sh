#!/bin/bash
#Demonstrate loop control structure in bash
#List logical volumes and its lvs in the sytem

for vg in $(vgs --noheading | awk '{print $1}')
do
    echo "VG Name: $vg"
    echo "Lvs in the VG:$vg are:"
    lvs $vg --noheading | awk '{print $1}'
done

#End