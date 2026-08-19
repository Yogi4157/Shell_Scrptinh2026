#! /bin/bash
echo "below are the vgs available in the system"
vgs --noheadings | awk '{print $1}'
echo "pick the vgname from above list:"
read vg_name
echo "below are the lvs available in the system"
lvs $vg_name
lvs $vg_name --noheadings | awk '{print $1}' 

#End of the script 