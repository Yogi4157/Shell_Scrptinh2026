#!/bin/bash
# Demonstrate function with local variable in bash
# Function to calculate the square of a number
square() {
    local num=$1  # Declare a local variable
    local result=$((num * num))  # Calculate the square
    echo "The square of $num is: $result"
}
# Main program starts here
read -p "Enter a number to calculate its square: " number
square $number  # Call the function with the user input 
echo "variable number value is: $number"  # This will print the value of 'number' as it is a global variable
echo "variable num value is: $num"  # This will not print anything as 'num' is a local variable
echo "variable result value is: $result"  # This will not print anything as 'result' is a local variable    

#End.