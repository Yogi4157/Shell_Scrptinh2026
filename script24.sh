#This script used to to find file system / usage using case statement
#0-69% is normal, 70-89% is warning, 90-100% is critical
#!/bin/bash
filesystem="/"
usage=$(df -h "$filesystem" | awk 'NR==2 {print $5}' | sed 's/%//')
case $usage in
    [0-6][0-9]|[0-9])
        echo "File system usage is normal: $usage%"
        ;;
    7[0-9]|8[0-9])
        echo "File system usage is warning: $usage%"
        ;;
    9[0-9]|100)
        echo "File system usage is critical: $usage%"
        ;;
    *)
        echo "Invalid usage value: $usage%"
        ;;
esac
#end of the script