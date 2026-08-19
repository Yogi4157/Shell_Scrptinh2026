#This script used to find filesystem / usage using case statement
#0-69% is normal, 70-89% is warning, 90-100% is critical
#!/bin/bash
filesystem="/"
usage=$(df -h $filesystem | awk 'NR==2 {print $5}' | tr -d '%')
case $usage in
    [0-6][0-9]|[0-9])
        echo "Filesystem usage is normal: $usage%"
        ;;
    7[0-9]|8[0-9])      
        echo "Filesystem usage is warning: $usage%"
        ;;
    9[0-9]|100)
        echo "Filesystem usage is critical: $usage%"
        ;;
    *)
        echo "Invalid usage value: $usage%"
        ;;
esac    
#End of script