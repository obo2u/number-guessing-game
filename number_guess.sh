#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

echo "Enter your username:"
#store input in the username variable
read USERNAME
until [[ $USERNAME =~ [a-zA-Z]+ ]]
do
  echo "invalid name. only use letters"
  read USERNAME
done
#generate random number
RANDOM_NUMBER=$(( RANDOM%1000 + 1 ))
#fecth user id
USER_ID=$($PSQL "SELECT user_id FROM users WHERE name = '$USERNAME';")
#check name in DB
CHECK_NAME=$($PSQL "SELECT 1 FROM users WHERE name = '$USERNAME' LIMIT 1")
#if the name is not found in the DB
if [[ -z $CHECK_NAME ]]
  then
    echo -e "\nWelcome, $USERNAME! It looks like this is your first time here."
#Insert name into the user table
   INSERT_NAME=$($PSQL "INSERT INTO users(name) VALUES('$USERNAME')")
   #fecth the current user id after inserting into the user table
   USER_ID=$($PSQL "SELECT user_id FROM users WHERE name = '$USERNAME';")
  #if name is found in the DB
  else
  #assign the games played and best game variables
  GAMES_PLAYED=$($PSQL "SELECT COUNT(guesses) FROM game WHERE user_id = '$USER_ID';")
  BEST_GAME=$($PSQL "SELECT MIN(guesses) FROM game WHERE user_id = '$USER_ID';")
  #print welcome back message
  echo -e "\nWelcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi

echo -e "\nGuess the secret number between 1 and 1000:"
#(guesses counter starting from 0)
GUESSES=0
#store guess in the GUESS variable
read GUESS
#guesses counter increments by 1
(( GUESSES++ ))
#until guess equal random number(true), the code in the do section keeps running in loop
until [[ $GUESS -eq $RANDOM_NUMBER ]]
do
  #if guess input is not an integer
  if [[ ! $GUESS =~ ^[0-9]+$ ]]
    then
    echo -e "\nThat is not an integer, guess again:"
    read GUESS
    (( GUESSES++ ))
  #if guess is > random number
  elif [[ $GUESS -gt $RANDOM_NUMBER ]]
    then
      echo -e "\nIt's higher than that, guess again:"
      read GUESS
      (( GUESSES++ ))
    #if guess < random number
    elif [[ $GUESS -lt $RANDOM_NUMBER ]]
    then
      echo -e "\nIt's lower than that, guess again:"
      read GUESS
      (( GUESSES++ ))
  fi
done
#if guess = random number
if [[ $GUESS -eq $RANDOM_NUMBER ]]
  then
#insert into game table
  INSERT_GAME=$($PSQL "INSERT INTO game(user_id, guesses)  VALUES('$USER_ID', '$GUESSES')")
 echo -e "\nYou guessed it in $GUESSES tries. The secret number was $RANDOM_NUMBER. Nice job!"
fi


