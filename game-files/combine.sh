#!/bin/bash

inventory=()

function addItem() {
   inventory+=("$1")
   echo "$1 was added to your inventory."
}

function removeItem() {
  local item_to_remove="$1"
  local new_inventory=()
  local removed=false
  for item in "${inventory[@]}"; do
    if [[ "$item" != "$item_to_remove" || "$removed"  == true ]]; then
      new_inventory+=("$item")
    else
      removed=true
    fi
  done

  if [ "$removed" == true ]; then
    inventory=("${new_inventory[@]}")
    echo "$item_to_remove has been removed from your inventory."
  else
    echo "$item_to_remove is not in your inventory."
  fi
}

function showInventory() {
   if [ ${#inventory[@]} -eq 0 ]; then
     echo "Inventory is empty."
   else
     echo "Inventory:"
     for item in "${inventory[@]}"; do
       echo "- $item"
     done
   fi
}

function hasItem() {
    for item in "${inventory[@]}"; do
        if [[ "$item" == "$1" ]]; then
            return 0 # true
        fi
    done
    return 1 # false
}

function numberGuessingGame() {
  echo "You've unlocked the chest! Inside is a number puzzle."
  echo "I'm thinking of a number between 1 and 10."
  echo "Guess the number. Type 'restart' to start a new game, or 'quit' to exit the puzzle."

  local TARGET_NUMBER=$(( (RANDOM % 10) + 1 ))
  local GAME_OUTCOME=""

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
    echo "You have won the game! Congratulations!"
    exit 0
  elif [[ "$GAME_OUTCOME" == "restart" ]]; then
    echo "Alright, restarting the puzzle."
    numberGuessingGame
  elif [[ "$GAME_OUTCOME" == "quit" ]]; then
    echo "You step away from the chest."
  fi
}

current_room="hall"
hall_has_key=true

echo "--- Welcome to the Combined Adventure! ---"
echo "Commands: go [room], look, take [item], inventory, use [item], quit"
echo

while true; do
  if [[ "$current_room" == "hall" ]]; then
    echo "You are in a grand hall. There is a door to the 'library'."
    if [ "$hall_has_key" = true ]; then
      echo "You see a shiny 'key' on a table."
    fi
  elif [[ "$current_room" == "library" ]]; then
    echo "You are in a dusty library. There is a door back to the 'hall'."
    echo "A large, locked chest sits in the middle of the room."
  fi

  read -p "> " command param

  case "$command" in
    "go")
      if [[ "$param" == "library" && "$current_room" == "hall" ]]; then
        current_room="library"
      elif [[ "$param" == "hall" && "$current_room" == "library" ]]; then
        current_room="hall"
      else
        echo "You can't go there."
      fi
      ;;
    "look")
  
      continue
      ;;
    "take")
      if [[ "$param" == "key" && "$current_room" == "hall" && "$hall_has_key" = true ]]; then
        addItem "key"
        hall_has_key=false
      else
        echo "You can't take that."
      fi
      ;;
    "inventory")
      showInventory
      ;;
    "use")
      if [[ "$param" == "key" && "$current_room" == "library" ]]; then
        if hasItem "key"; then
          removeItem "key"
          numberGuessingGame
        else
          echo "You don't have the key."
        fi
      else
        echo "You can't use that here."
      fi
      ;;
    "quit")
      echo "Thanks for playing. Exiting now."
      break
      ;;
    *)
      echo "Invalid command. Try: go, look, take, inventory, use, quit"
      ;;
  esac
  echo
done
