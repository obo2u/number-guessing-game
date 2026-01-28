#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

#create a variable that generates random number
echo "Enter your username:"
read USERNAME
RANDOM_NUMBER=$(( RANDOM%1000 + 1 ))

#games played by a user
# GAMES_PLAYED=$($PSQL "SELECT COUNT(*) FROM users LEFT JOIN game USING(user_id) WHERE '$NAME=$USERNAME';")
GAMES_PLAYED=$($PSQL "SELECT COUNT(*) FROM test WHERE name = '$USERNAME';")
#Checks DB record to know if this is a new player or not
CHECK_NAME=$($PSQL "SELECT 1 FROM test WHERE name = '$USERNAME' LIMIT 1")
#if this is a new player
if [[ -z $CHECK_NAME ]]
  then
    echo "Welcome, $USERNAME! It looks like this is your first time here"
#Insert name into the user table
   INSERT_NAME=$($PSQL "INSERT INTO test(name) VALUES('$USERNAME')")
#  if this is not a new player
  else
  echo "Welcome back, $USERNAME! You have played <games_played> games, and your best game took <best_game> guesses."
fi
#   else
#   #if the username has not been used before
#   echo "Welcome, $USERNAME! It looks like this is your first time here."
#   INSERT_NAME=$($PSQL "INSERT INTO users(name) VALUES('$USERNAME');")
#   fi



#assign variables

#Best game played i.e the ga,e with the least amount of guesses by a user
# BEST_GAME=$($PSQL "SELECT MIN(guesses) FROM users LEFT JOIN game USING(user_id) WHERE '$NAME=$USERNAME';")



# #the number of guess it took to get the correct random number generated
# # NUMBER_OF_GUESSES=$($PSQL "SELECT guesses FROM game WHERE '$SECRET_NUMBER'='$RANDOM_NUMBER';")

# #insert into the games table
# echo "Guess the secret number between 1 and 1000:"
# GUESSES=0
# read GUESS
# (( GUESSES++ ))
 
# until [[ $GUESS==$RANDON_NUMBER ]]
# do
#   if [[ $GUESS -gt $RANDOM_NUMBER ]]
#     then
#       echo "It's higher than that, guess again:"
#       read GUESS
#       (( GUESSES++ ))
#       elif [[ $GUESS -lt $RANDOM_NUMBER ]]
#       then
#       echo "It's lower than that, guess again:"
#       read GUESS
#       (( GUESSES++ ))
#   fi
# done

# if [[ $GUESS==$RANDON_NUMBER ]]
#   then
#   echo "You guessed it in <number_of_guesses> tries. The secret number was <secret_number>. Nice job!"
# fi
# #get the user_id from users table
# USER_ID=$($PSQL "SELECT user_id FROM users WHERE '$NAME'='$USERNAME';")
# #inserting to the games table
# INSERT_GUESSES=$($PSQL "INSERT INTO game(user_id, guesses) VALUES($USER_ID, $GUESSES);")
