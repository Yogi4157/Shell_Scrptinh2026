#Demonstrate case condition in shell script
#!/bin/bash
read -p "Enter a number between 1 and 5: " num
case $num in
    1)
        echo "You entered one."
        ;;  #giving two semilons to terminate the case statement for this option
    2)
        echo "You entered two."
        ;;
    3)
        echo "You entered three."
        ;;
    4)
        echo "You entered four."
        ;;      
    5)
        echo "You entered five."
        ;;
    *)
        echo "Invalid input. Please enter a number between 1 and 5."
        ;;      
esac        

