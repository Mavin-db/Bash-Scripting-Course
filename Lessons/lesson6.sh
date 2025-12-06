#!/bin/bash
# lesson6 of Bash-Scripting-Course

read -p "What is your favorite colour? " COLOUR
case "$COLOUR" in
"red")
echo "Red is a colour of passion!"
;;
"blue")
echo "Blue is a calming colour."
;;
"green")
echo "Green reminds me of nature."
;;
*)
echo "That's a nice colour too!"
;;
esac
