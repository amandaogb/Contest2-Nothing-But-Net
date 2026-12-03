# ComputerArchContest2
Computer Arch and Assembly Contest 2

## Project Overview
We decided to expand our Contest 1 Basketball Free Throw Game into a more interactive basketball arcade game called Nothing But Net. We developed this game using x86 Assembly Language (MASM) and the Irvine32 library.

The player attempts to make free throws by stopping moving power and angle meters using the spacebar. Each shooting attempt has randomly generated power and angle targets, making the game more challenging and interactive.

The game displays an ASCII basketball court, a live scoreboard, a basketball shooting animation, and colored feedback based on whether the shot was made or missed. The game keeps track of successful shots out of five attempts and displays the final score.

## Team Members
-Amanda Ogbonna

-Elif Bayrak

## Tools
Language: x86 Assembly(MASM)

Library: Irvine32

IDE: Visual Studio

Platform: Windows (32-bit x86 application)

Version Control: Git and GitHub

## Planned Game Features

- Main menu with start and exit options
- Menu input validation
- ASCII basketball court, player, and hoop
- Randomly generated power and angle targets
- Interactive power meter with a range of 1–10
- Interactive angle meter with a range of 5–90 degrees
- Spacebar-controlled shooting mechanics
- Live scoreboard and shot counter
- ASCII basketball shooting animation
- Green text for successful shots
- Red text for missed shots
- Screen transitions between shooting attempts
- Five shooting attempts per game
- Final score displayed out of five


## How to Compile and Run

Install Visual Studio with C++ development tools.

Configure MASM and the Irvine32 library.

Open the project in Visual Studio.

Select the Win32/x86 build configuration.

Build the project.

Run the program.

Select start game and enter your shooting power and angle each time

## Game Controls

-1	Start game

-2	Exit game

-Spacebar	Stop the power meter

-Spacebar	Stop the angle meter

-Any key	Continue after a shooting attempt

## Game Rules

1. The player selects Start Game from the main menu.
2. The game randomly generates a target power between 3 and 8 and a target angle between 25 and 65 degrees.
3. The player presses the spacebar to stop the moving power meter.
4. The player presses the spacebar again to stop the moving angle meter.
5. A basketball shooting animation is displayed.
6. A shot is successful when the selected power is within 1 unit of the target power and the selected angle is within 5 degrees of the target angle.
7. Each successful shot adds one point to the score.
8. The player presses any key to continue.
9. The game continues for five shooting attempts.
10. After five attempts, the final score is displayed.

## Future Improvements

- Different difficulty levels
- Basketball animation integrated into the court
- Option to play again
- Perfect shot and streak bonuses
- Additional shooting attempts
