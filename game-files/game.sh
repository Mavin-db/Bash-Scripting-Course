#!/bin/bash

inventory=()

function addItem() {
   inventory+=("$1")
   echo "$1 was added to your inventory"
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
    echo "$item_to_remove has been removed from your inventory"
  else
    echo "$item_to_remove is not in your inventory"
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

echo "You can add, remove, or show inventory. Type 'quit' to stop."

while true; do
  read -p "What do you want to do? (add/remove/show/quit) " ACTION

  case "$ACTION" in
    "add")
      read -p "What item do you want to add? " ITEM
      if [ -n "$ITEM" ]; then
        addItem "$ITEM"
        showInventory
      else
        echo "Please enter an item name."
      fi
      ;;
    "remove")
      read -p "What item do you want to remove? " ITEM
      if [ -n "$ITEM" ]; then
        removeItem "$ITEM"
        showInventory
      else
        echo "Please enter an item name."
      fi
      ;;
    "show")
      showInventory
      ;;
    "quit")
      echo "Exiting."
      break
      ;;
    *)
      echo "Invalid action. Please choose add, remove, show, or quit."
      ;;
  esac
  echo
done


