#!/bin/bash
PSQL="psql -U freecodecamp -d number_guess_game -t -A -c"


echo "Enter your username:"
#read USERNAME
USERNAME=Emmanuel
if [[ ${#USERNAME} -gt 22 ]]; then
  echo "Your Username should be less than 22 characters."
else
  USER_ID=$($PSQL "SELECT user_id FROM users WHERE username ILIKE '$USERNAME'")
  if [[ -z $USERNAME ]]; then
    echo "Welcome, $USERNAME! It looks like this is your first time here."
    INSERT="$($PSQL "INSERT INTO users(username) VALUES('$USERNAME')")"
    USER_ID=$($PSQL "SELECT user_id FROM users WHERE username ILIKE '$USERNAME'")
  else
    GAME_PLAYED=$($PSQL "SELECT COUNT(user_id) FROM games GROUPBY user_id HAVING user_id = $USER_ID ")
    BEST_GAME=$($ "SELECT MIN(guess_count) FROM games WHERE user_id = $USER_ID")
    echo "Welcome back, $USERNAME! You have played $GAME_PLAYED games, and your best game took $BEST_GAME guesses."
  fi
  echo Guess the secret number between 1 and 1000:
  NUMBER=$(( (RANDOM % (1000 - 1)) + 1 ))
  #NUMBER="$(python3 -c "import random; print(random.randint(0,1000))")"
  GUESS_FUNC 0
fi

echo "Random number: $NUMBER"

