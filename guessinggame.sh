#!/usr/bin/env bash

# Function to count number of files in current directory
function file_count {
    echo $(ls -1 | wc -l)
}

# Store correct number of files
correct=$(file_count)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"
echo "Take a guess:"

# Loop until correct guess
while true
do
    read guess

    # Check if input is a number
    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid number."
        continue
    fi

    if [[ $guess -lt $correct ]]; then
        echo "Too low. Try again:"
    elif [[ $guess -gt $correct ]]; then
        echo "Too high. Try again:"
    else
        echo "🎉 Congratulations! You guessed correctly."
        break
    fi
done