#!/bin/bash
# lesson4 of Bash-Scripting-Course

function greet() {
local NAME="$1"
echo "Hello, $NAME! Welcome."
}
greet "Alice"
greet "Bob"
