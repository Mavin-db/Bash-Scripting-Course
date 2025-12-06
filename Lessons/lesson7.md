# Lesson 7 — Building the Final Adventure Game

In this final lesson, all the concepts learned so far come together in a complete text-based adventure game.
The goal is to show how simple Bash features combine to form a larger, interactive program.

These features include:
- input
- conditionals
- loops
- functions
- arrays
- case statements

The final script (`combine.sh`) demonstrates how individual skills grow into full program architecture.

---

## Learning Goals

By completing this lesson, you will:

- Understand how to structure a multi-feature Bash program
- See how loops, functions, and conditionals work together 
- Manage game state using variables and arrays
- Combine modular components into a complete application
- Read and interpret a larger program with multiple interacting parts

This is where your Bash knowledge transitions from isolated exercises to real software logic.

---

## Key Components of the Final Game

The `combine.sh` program includes several major systems. Each one connects directly to material from earlier lessons.

---

### 1. Main Game Loop

The game runs inside a `while true` loop:

```bash
while true; do
    ...
done
```

This is the “engine” of the game. It keeps the program running and continually waits for the player’s next command.
*(Related to Lesson 3)*

---

### 2. User Input & Command Parsing

The player enters commands like:

```
go library
take key
inventory
use key
```

These are captured using:

```bash
read -p "> " command param
```

- `command` holds the action (go, take, use, quit, etc.)
- `param` holds the object or direction

*(Related to Lesson 1)*

---

### 3. Case Statement for Game Commands

The player’s command routes through a `case` block:

```bash
case "$command" in
    go) ... ;;
    take) ... ;;
    use) ... ;;
    inventory) ... ;;
    quit) ... ;;
    *) echo "Invalid command." ;;
esac
```

This is cleaner and more scalable than long `if/elif` chains.
*(Related to Lesson 6)*

---

### 4. Room System (Game State)

A `current_room` variable tracks where the player is:

```bash
current_room="hall"
```

Movement is validated:

```bash
if [[ "$param" == "library" && "$current_room" == "hall" ]]; then
```

This is simple state management—controlling what the player can do depending on their location.
*(Related to Lesson 2)*

---

### 5. Inventory System (Arrays + Functions)

An `inventory` array stores items:

```bash
inventory=()
```

Functions manage the array:

- `addItem`
- `removeItem`
- `showInventory`
- `hasItem`

Example:

```bash
function addItem() {
    inventory+=("$1")
}
```

Arrays make it possible to track multiple items cleanly. 
*(Related to Lessons 4 & 5)*

---

### 6. Puzzle Module: Number Guessing Game

The “chest puzzle” is a standalone mini-program inside the game. It uses:

- a loop
- numeric comparisons
- input validation
- restart logic
- return-based exit paths

This shows how a complex feature can be encapsulated into a function. 
*(Related to Lessons 2, 3, and 4)*

---

## How All Concepts Combine

| Concept | Location in Final Game | Purpose |
|--------|-------------------------|---------|
| User input | `read -p "> "` | Player commands |
| Conditional logic | Movement, item checks, puzzle | Controls game flow |
| Loops | Main game loop & puzzle loop | Program continues running |
| Functions | Inventory & puzzle | Modular, clean code |
| Arrays | `inventory` | Store items |
| Case statements | Command handling | Structured branching |
| State variables | `current_room`, `hall_has_key` | Track world state |

This final program shows that even a simple shell language can support full game logic when structured well.

---

## Challenge Tasks (Optional Extensions)

To deepen your understanding, try extending the game:

### 1. Add a new room
- Create a “kitchen” or “cellar”
- Add navigation paths
- Give the room a unique item

### 2. Add a second inventory item
- Example: “torch”, “map”, “note”
- Make it required to unlock something

### 3. Add a second puzzle
- A riddle
- A math challenge
- A lock combination

### 4. Improve error messages
- Add feedback when commands are missing parameters
- Validate more thoroughly

### 5. Add ASCII art or room descriptions
Enhance immersion and storytelling.

---

## Summary

By this point you should be able to:

- Write modular Bash scripts
- Combine loops, conditionals, and functions
- Manage program state using arrays and variables
- Understand how individual lessons build toward a cohesive final project
- Modify and extend a real program

This final lesson marks the transition from learning syntax to structuring complete applications.
You now have everything required to expand the game, or begin writing your own.

---


