#!/bin/bash

count_files() {
    ls -1A | grep -v '^guessinggame.sh$' | wc -l
}

correct=$(count_files)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

while true
do
    read -p "Enter your guess: " guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]
    then
        echo "Please enter a valid number."
    elif [ "$guess" -lt "$correct" ]
    then
        echo "Too low! Try again."
    elif [ "$guess" -gt "$correct" ]
    then
        echo "Too high! Try again."
    else
        echo "Congratulations! You guessed correctly!"
        break
    fi
done
