#!/bin/bash
echo "Below are the vgs available in your system"
vgs --noheading | awk '{print $1}'
echo "Pick the  vgname from above list:"
read vg_name
echo "Below are the lvs available in your system"
#lvs $vg_name
lvs $vg_name --noheading | awk '{print $1}' 

#End of the script
#awk Syntax: awk 'pattern {action}' filename

