#!/bin/bash
#demonstrate select statement in bash
echo "Select a fruit from the list below:"
select fruit in Apple Banana Orange Mango Grape
do
    case $fruit in
        Apple)
            echo "You selected Apple."
            ;;
        Banana)
            echo "You selected Banana."
            ;;
        Orange)
            echo "You selected Orange."
            ;;
        Mango)
            echo "You selected Mango."
            ;;
        Grape)
            echo "You selected Grape."
            ;;
        *)
            echo "Invalid selection. Please select a valid fruit."
            ;;
    esac
    echo "Do you want to select another fruit? (y/n)"
    read answer
    if [[ "$answer" != "y" && "$answer" != "Y" ]]; then
        echo "Exiting the fruit selection."
        break
    fi
done
