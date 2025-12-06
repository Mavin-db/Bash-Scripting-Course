#!/bin/bash
# lesson5 for Bash-Scripting-Course

tasks=("Write report" "Email team")
echo "Initial tasks:"
for task in "${tasks[@]}"; do
echo "- $task"
done
echo "Adding a new task..."
tasks+=("Plan meeting")
echo "Updated tasks:"
for task in "${tasks[@]}"; do
echo "- $task"
done
