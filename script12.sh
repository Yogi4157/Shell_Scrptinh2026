#! /bin/bash
#script to demonstrate arguments and functions in bash
#addition
function add() {
    sum=$(($1 + $2))
    echo "The sum of $1 and $2 is: $sum"
}
#Subtraction
function subtract() {
    result=$(($1 - $2))
    echo "The difference between $1 and $2 is: $result"
}
#Multiplication
function multiply() {
    result=$(($1 * $2))
    echo "The product of $1 and $2 is: $result"
}
#Division
function divide() {
    result=$(($1 / $2))
    echo "The quotient of $1 divided by $2 is: $result"
}
#modulus
function modulus() {
    result=$(($1 % $2))
    echo "The remainder of $1 divided by $2 is: $result"
}
#Main program starts here
read -p "Enter the first number: " num1
read -p "Enter the second number: " num2
add $num1 $num2
subtract $num1 $num2
multiply $num1 $num2
divide $num1 $num2
modulus $num1 $num2
#End of the script