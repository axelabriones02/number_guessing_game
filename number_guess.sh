# Connect to PostgreSQL database
PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"
# Ask for guesses
echo "Guess the secret number between 1 and 1000:"
NUMBER_OF_GUESSES=0
while true
do
  read GUESS
  # Check if input is integer
  if [[ ! $GUESS =~ ^[0-9]+$ ]]
  then
    echo "That is not an integer, guess again:"
  else
    ((NUMBER_OF_GUESSES++))
    if (( GUESS < SECRET_NUMBER ))
    then
      echo "It's higher than that, guess again:"
    elif (( GUESS > SECRET_NUMBER ))
    then
      echo "It's lower than that, guess again:"
    else
      echo "You guessed it in $NUMBER_OF_GUESSES tries. The secret number was $SECRET_NUMBER. Nice job!"
      break
    fi
  fi
done
# Ask for username
echo "Enter your username:"
read USERNAME
# Generate a random number between 1 and 1000
SECRET_NUMBER=$(( RANDOM % 1000 + 1 ))
#!/bin/bash
