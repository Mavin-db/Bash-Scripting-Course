#!/bin/bash
# lesson3 of Bash-Scripting-Course

while true; do
read -p "Do you want to continue? (y/n) " RESPONSE
if [[ "$RESPONSE" == "n" ]]; then
break
fi
done
echo "Ok, stopping now."
