
# Bash Guess

A standalone Terminal-based game where the aim is to guess a random number within a given range. 

![alt text](Image/image.png)

## Here's how it works:

- **Difficulty**: Choose a difficulty from 1–4, which sets the max range to 100, 200, 300, or 500.
- **Direction**: After a guess it tells you if the actual number is higher or lower than your guess. 
- **Proximity**: If you managed to get near the proximity of the number, It indicates that you are close.
- **Hints**: If you are struggling, you can type `hint` to get more clues. A Useful hint costs 1 life.
- **Lives**: For every difficulty, you have 15 lives within which you must guess it. If you do, you win else you lose.
- **Streak**: There is a win streak feature where every win it adds one but lose one round and it resets back to zero.

## Requirements:

- Any system with standard Bash installed (No dependencies!)

## How to Run:

```bash
git clone https://github.com/X-Lxg3nd-89/Bash-Guess.git
cd Bash-Guess
chmod +x Main.sh
./Main.sh
```

