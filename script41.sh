#!/bin/bash
input=""

until [ "$input" = "quit" ] #if this condition is true then the loop will exits.
do
    read -p "Enter a command (or 'quit' to exit): " input
    echo "You entered: $input"
done

echo "Program ended"

