#!/bin/bash

function count_files {
    find . -maxdepth 1 -type f | wc -l
}

number_of_files=$(count_files)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

while true
do
    read -p "Enter your guess: " guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]
    then
        echo "Please enter a valid number."
    elif [ "$guess" -lt "$number_of_files" ]
    then
        echo "Your guess is too low!"
    elif [ "$guess" -gt "$number_of_files" ]
    then
        echo "Your guess is too high!"
    else
        echo "Congratulations! You guessed correctly!"
        break
    fi
done
