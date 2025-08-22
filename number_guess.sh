#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"


GAME_FUNCTION() {
	USER=$1

	local RANDOM_NUM=$(( RANDOM % 1000 + 1 ))
	local CURRENT_NUMBER_OF_GUESSES=0
	local GUESS

	echo "Guess the secret number between 1 and 1000:"
	while true
	do
		read GUESS

		if ! [[ "$GUESS" =~ ^[0-9]+$ ]]
		then
			echo "That is not an integer, guess again:"
			continue
		fi

		CURRENT_NUMBER_OF_GUESSES=$(( CURRENT_NUMBER_OF_GUESSES + 1 ))

		if [[ $GUESS -gt $RANDOM_NUM ]]
		then
			echo "It's lower than that, guess again:"
		elif [[ $GUESS -lt $RANDOM_NUM ]]
		then
			echo "It's higher than that, guess again:"
		else
			echo "You guessed it in $CURRENT_NUMBER_OF_GUESSES tries. The secret number was $RANDOM_NUM. Nice job!"
			USER_ID=$($PSQL "SELECT user_id FROM users WHERE username = '$USER'")
			INSERT_GUESS=$($PSQL "INSERT INTO user_guess(number_of_guesses, user_id) VALUES($CURRENT_NUMBER_OF_GUESSES, $USER_ID)")
			break
		fi
	done
}


USER_FUNCTION() {
	USER=$1

	EXISTING_USER=$($PSQL "SELECT username FROM users WHERE username = '$USER'")

	if [[ -z $EXISTING_USER ]]
	then
		NEW_USER=$($PSQL "INSERT INTO users(username) VALUES('$USER')")
		if [[ $NEW_USER = 'INSERT 0 1' ]]
		then
			echo Welcome, "$USER"! It looks like this is your first time here.
			UPDATE_GAMES=$($PSQL "UPDATE users SET games = games + 1 WHERE username = '$USER'")
                	if [[ $UPDATE_GAMES == 'UPDATE 1' ]]
                	then
                        	GAME_FUNCTION $USER
                	else
                        	echo update games error
                	fi
		else
			echo new user input error
		fi
	elif [[ $EXISTING_USER ]]
	then
		GAME_DETAILS=$($PSQL "SELECT MIN(g.number_of_guesses), u.username, u.games FROM user_guess g INNER JOIN users u ON g.user_id = u.user_id WHERE u.username = '$USER' GROUP BY u.username, u.games")
		echo "$GAME_DETAILS" | while IFS="|" read BEST USER_NAME NUM_GAMES
		do
			echo Welcome back, "$USER_NAME"! You have played "$NUM_GAMES" games, and your best game took "$BEST" guesses.
		done
		UPDATE_GAMES=$($PSQL "UPDATE users SET games = games + 1 WHERE username = '$USER'")
		if [[ $UPDATE_GAMES == 'UPDATE 1' ]]
		then
			GAME_FUNCTION $USER
		else
			echo update games error
		fi
	fi
}

echo Enter your username:
read USER
USER_FUNCTION $USER
