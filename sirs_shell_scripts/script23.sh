#Demonstrate arithetic operations using case statement in bash
#!/bin/bash
echo "Enter first number: "
read a
echo "Enter second number: "
read b
echo "Select an operation to perform:"
echo "[0-19]. Addition"
echo "20-29. Subtraction"
echo "30-39. Multiplication"
echo "40-49. Division"
read choice
case $choice in
    [0-9]|1[0-9])
        result=$(($a + $b))
        echo "The sum of $a and $b is: $result"
        ;;
    2[0-9])
        result=$(($a - $b))
        echo "The difference between $a and $b is: $result"
        ;;
    3[0-9])
        result=$(($a * $b))
        echo "The product of $a and $b is: $result"
        ;;
    4[0-9])
        if [ $b -ne 0 ]; then
            #result=$(($a / $b))
            result=$(echo "scale=2; $a / $b" | bc)
            echo "The quotient of $a divided by $b is: $result"
        else
            echo "Division by zero is not allowed."
        fi
        ;;
    *)
        echo "Invalid choice. Please select a valid operation."
        ;;
esac