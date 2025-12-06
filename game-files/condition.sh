#!/bin/bash

while true; do
clear
for ((i=1; i<=5; i++)); do
echo "Wait: $i"
sleep 1
clear
done
  echo "--- New Game Started! ---"
  echo "I'm thinking of a number between 1 and 10."
  echo "Guess the number. Type 'restart' to start a new game, or 'quit' to exit."

  TARGET_NUMBER=$(( (RANDOM % 10) + 1 ))

  GAME_OUTCOME=""

  while true; do
    read -p "Your guess: " GUESS

    if [[ "$GUESS" == "quit" ]]; then
      GAME_OUTCOME="quit"
      break
    elif [[ "$GUESS" == "restart" ]]; then
      GAME_OUTCOME="restart"
      break
    fi

    if ! [[ "$GUESS" =~ ^[0-9]+$ ]]; then
        echo "That's not a number! Try again."
        continue
    fi

    if [ "$GUESS" -eq "$TARGET_NUMBER" ]; then
      GAME_OUTCOME="won"
      break
    elif [ "$GUESS" -lt "$TARGET_NUMBER" ]; then
      echo "Too low!"
    else
      echo "Too high!"
    fi
  done

  echo

  if [[ "$GAME_OUTCOME" == "won" ]]; then
    echo "You guessed it! The number was $TARGET_NUMBER."
    echo "Let's play again."

  elif [[ "$GAME_OUTCOME" == "restart" ]]; then
    echo "Alright, restarting the game."

  elif [[ "$GAME_OUTCOME" == "quit" ]]; then
    echo "Thanks for playing. Exiting now."
    break
  fi

  echo
done
