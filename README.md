# Bash Scripting Course — From Basics to an Adventure Game

This repository contains a structured, beginner-friendly Bash scripting course that progresses from fundamental concepts
to building a complete text-based adventure game. The course is designed to be accessible for new programmers while
demonstrating clean software-development practices such as modularisation, documentation, and incremental learning design.

## Purpose

This project demonstrates:

- Practical proficiency with Bash scripting
- Ability to design structured curriculum and technical documentation
- Clear progression from simple concepts to a complex final program
- Application of real coding principles in a teaching context
- Use of modular scripts to build toward a larger project

It is suitable as part of a professional portfolio for cybersecurity, IT, software engineering, or digital technologies education.

## Classroom Use

This course was successfully delivered to Upper Primary students at Brisbane Montessori School in Term 4 (2025),
with learners progressing from basic input and conditionals to building and running
a complete text-based adventure game. The structure and pacing have been classroom-tested
and refined for student engagement and comprehension.

## Repository Structure

```
bash-scripting-course/
│
├── lessons/
│   ├── lesson1.sh
│   ├── lesson2.sh
│   ├── lesson3.sh
│   ├── lesson4.sh
│   ├── lesson5.sh
│   ├── lesson6.sh
│   └── lesson7.md
│
├── game/
│   ├── condition.sh
│   ├── game.sh
│   └── combine.sh
│
├── docs/
│   └── bash-scripting.pdf
│
├── README.md
└── LICENSE
```

## Lessons Overview

| Lesson | Topic | Skills Introduced |
|--------|--------|-------------------|
| 1 | User Input | `read`, variables |
| 2 | Conditionals | `if`, comparisons |
| 3 | Loops | `while`, `break`, `continue` |
| 4 | Functions | Modular code, parameters |
| 5 | Arrays | Storing lists, iteration |
| 6 | Case Statements | Structured branching |
| 7 | Final Project | Combining all concepts |

Each lesson script includes a header comment:

```bash
#!/bin/bash
# lessonX of Bash-Scripting-Course
```

## The Final Adventure Game

The final script, `combine.sh`, includes:

- Rooms and movement (`hall`, `library`)
- A key item the player can pick up
- An inventory system
- A number-guessing puzzle
- Modular functions for item handling
- A main `while` loop acting as the game engine

## Curriculum Alignment (ACARA v9)

This course aligns with the Years 7–8 Digital Technologies content:

- AC9TDI8P09 — implement, modify and debug programs involving control structures
and functions in a general-purpose programming language
- AC9TDI8P10 — evaluate existing and student solutions against the design criteria,
user stories and possible future impact

## How to Run

Make scripts executable:

```bash
chmod +x lesson3.sh
./lesson3.sh
```

Run the final adventure game:

```bash
chmod +x combine.sh
./combine.sh
```

## License

This project is released under the MIT License (see `LICENSE`).

## Author

**Bradley Mavin**
2025
www.mavinmusicmethod.com
