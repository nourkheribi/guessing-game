
#!/usr/bin/env bash

# Guessing Game
# Count files in the current directory

count_files() {
    find . -maxdepth 1 -type f | wc -l
}

correct_number=$(count_files)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

guess=0

while [[ $guess -ne $correct_number ]]
do
    read -p "Enter your guess: " guess

    if ! [[ $guess =~ ^[0-9]+$ ]]
    then
        echo "Please enter a valid positive number."
        guess=0
    elif [[ $guess -lt $correct_number ]]
    then
        echo "Your guess is too low! Try again."
    elif [[ $guess -gt $correct_number ]]
    then
        echo "Your guess is too high! Try again."
    else
        echo "Congratulations! You guessed correctly!"
    fi
done

echo "Thank you for playing!"
