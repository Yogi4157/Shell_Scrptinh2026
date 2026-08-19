#Demonstarate arthematic operation using case statement in bash
#!/bin/bash
read -p "Enter first number: " 
read a
read -p "Enter second number: "
read b
echo "Select operation to perform:"
echo "1. Addition"
echo "2. Subtraction"
echo "3. Multiplication"
echo "4. Division"
read choice
case $choice in
    1)
        result=$((a + b))
        echo "The sum of $a and $b is: $result"
        ;;
    2)
        result=$((a - b))
        echo "The difference between $a and $b is: $result"
        ;;
    3)
        result=$((a * b))
        echo "The product of $a and $b is: $result"
        ;;
    4)
        if [ $b -ne 0 ]; then
            #result=$((a / b))
            echo "The quotient of $a divided by $b is: $result"
        else
            echo "Error: Division by zero is not allowed."
        fi
        ;;
    *)
        echo "Invalid choice. Please select a valid operation."
        ;;
esac