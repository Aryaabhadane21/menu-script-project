#!/bin/bash

# Menu-based script using case, if, and read

while true
do
    echo "=============================="
    echo "        MAIN MENU"
    echo "=============================="
    echo "1. Calculator"
    echo "2. View a File"
    echo "3. Display Current Date and Time"
    echo "4. List Files in Current Directory"
    echo "5. Exit"
    echo "------------------------------"
    read -p "Enter your choice (1-5): " choice

    case $choice in
        1)
            echo "---- Calculator ----"
            read -p "Enter first number: " num1
            read -p "Enter operator (+, -, *, /): " op
            read -p "Enter second number: " num2

            if [ "$op" == "+" ]; then
                result=$((num1 + num2))
            elif [ "$op" == "-" ]; then
                result=$((num1 - num2))
            elif [ "$op" == "*" ]; then
                result=$((num1 * num2))
            elif [ "$op" == "/" ]; then
                if [ "$num2" -ne 0 ]; then
                    result=$((num1 / num2))
                else
                    echo "Error: Division by zero!"
                    continue
                fi
            else
                echo "Invalid operator!"
                continue
            fi
            echo "Result: $result"
            ;;
        
        2)
            echo "---- File Viewer ----"
            read -p "Enter filename to view: " filename
            if [ -f "$filename" ]; then
                echo "Contents of $filename:"
                cat "$filename"
            else
                echo "File not found!"
            fi
            ;;
        
        3)
            echo "---- Current Date and Time ----"
            date
            ;;
        
        4)
            echo "---- Files in Current Directory ----"
            ls -lh
            ;;
        
        5)
            echo "Exiting program..."
            exit 0
            ;;
        
        *)
            echo "Invalid choice! Please enter between 1–5."
            ;;
    esac

    echo "------------------------------"
    read -p "Press Enter to return to menu..."
done
