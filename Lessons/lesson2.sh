#!/bin/bash
# lesson 2 of Bash-Scripting-Course

read -p "Enter the password: " GUESS
SECRET_PASSWORD="MickeyMouse"
if [[ "$GUESS" == "$SECRET_PASSWORD" ]]; then
echo "Access Granted."
else
echo "Access Denied."
fi
