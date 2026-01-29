#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

#create a variable that generates random number
echo "Enter your username:"
read USERNAME
RANDOM_NUMBER=$(( RANDOM%1000 + 1 ))
echo "NUMBER:$RANDOM_NUMBER"
USER_ID=$($PSQL "SELECT test_id FROM test WHERE name = '$USERNAME';")
#check name in DB
CHECK_NAME=$($PSQL "SELECT 1 FROM test WHERE name = '$USERNAME' LIMIT 1")
#if the name is not found in the DB
if [[ -z $CHECK_NAME ]]
  then
    echo "Welcome, $USERNAME! It looks like this is your first time here"
#Insert name into the user table
   INSERT_NAME=$($PSQL "INSERT INTO test(name) VALUES('$USERNAME')")
   USER_ID=$($PSQL "SELECT test_id FROM test WHERE name = '$USERNAME';")
  else
  GAMES_PLAYED=$($PSQL "SELECT COUNT(guesses) FROM test_game WHERE test_id = '$USER_ID';")
  BEST_GAME=$($PSQL "SELECT MIN(guesses) FROM test_game WHERE test_id = '$USER_ID';")

  echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi


echo "Guess the secret number between 1 and 1000:"
GUESSES=0
read GUESS
(( GUESSES++ ))


until [[ $GUESS -eq $RANDOM_NUMBER ]]
do
  if [[ ! $GUESS =~ ^[0-9]+$ ]]
    then
    echo "That is not an integer, guess again:"
    read GUESS
    (( GUESSES++ )) 
  elif [[ $GUESS -gt $RANDOM_NUMBER ]]
    then
      echo "It's lower than that, guess again:"
      read GUESS
      (( GUESSES++ ))
    elif [[ $GUESS -lt $RANDOM_NUMBER ]]
    then
      echo "It's higer than that, guess again:"
      read GUESS
      (( GUESSES++ ))
  fi
done



if [[ $GUESS -eq $RANDOM_NUMBER ]]
  then
#insert into game
  INSERT_GAME=$($PSQL "INSERT INTO test_game(test_id, guesses)  VALUES('$USER_ID', '$GUESSES')")

 echo "You guessed it in $GUESSES tries. The secret number was $RANDOM_NUMBER. Nice job!"
fi


