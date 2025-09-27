# Number Guessing Game

A interactive Bash script game where players guess a randomly generated number between 1 and 1000, with persistent statistics tracking using PostgreSQL.

## Features

- **User System**: Username-based authentication with 22-character limit
- **Game Statistics**: Tracks games played and best performance for each user
- **Randomized Gameplay**: Generates a new secret number (1-1000) for each game
- **Smart Hints**: Provides "higher/lower" feedback after each guess
- **Input Validation**: Ensures only valid integers are accepted as guesses
- **PostgreSQL Integration**: Persistent data storage for user statistics

## Prerequisites

- PostgreSQL database system
- Bash shell environment
- FreeCodeCamp database credentials

## Quick Start

1. **Set up the database**:
   ```bash
   psql -U postgres < number_guess.sql
   ```

2. **Make the script executable**:
   ```bash
   chmod +x number_guess.sh
   ```

3. **Run the game**:
   ```bash
   ./number_guess.sh
   ```

## Database Setup

The project includes `number_guess.sql` which contains the complete database schema. Use it to initialize your database:

```bash
# Restore the database from the included dump file
psql -U postgres < number_guess.sql
```

This will create:
- `number_guess` database
- `users` table with username, games_played, and best_game fields
- `games` table for tracking individual game sessions

## How to Play

1. **Start the game**:
   ```bash
   ./number_guess.sh
   ```

2. **Enter your username** (maximum 22 characters)

3. **First-time users** will see: "Welcome, <username>! It looks like this is your first time here."

4. **Returning users** will see their statistics: "Welcome back, <username>! You have played <games_played> games, and your best game took <best_game> guesses."

5. **Guess the secret number** between 1 and 1000

6. **Receive hints** after each guess:
   - "It's higher than that, guess again:" (if your guess was too low)
   - "It's lower than that, guess again:" (if your guess was too high)
   - "That is not an integer, guess again:" (if input is invalid)

7. **Continue guessing** until you find the secret number

8. **View your results**: "You guessed it in <number_of_guesses> tries. The secret number was <secret_number>. Nice job!"

## Example Game Session

```
Enter your username: alice
Welcome, alice! It looks like this is your first time here.
Guess the secret number between 1 and 1000:
500
It's higher than that, guess again:
750
It's lower than that, guess again:
625
You guessed it in 3 tries. The secret number was 625. Nice job!
```

## Project Structure

```
number_guessing_game/
├── number_guess.sh          # Main game script
├── number_guess.sql         # Database schema and data
├── README.md               # Project documentation
└── .git/                   # Version control
```

## Database Schema

### Users Table
- `username` VARCHAR(22) PRIMARY KEY - Unique player identifier
- `games_played` INT DEFAULT 0 - Total number of games completed
- `best_game` INT DEFAULT NULL - Fewest guesses taken to win a game

### Games Table
- `game_id` SERIAL PRIMARY KEY - Auto-incrementing game identifier
- `username` VARCHAR(22) REFERENCES users(username) - Player reference
- `secret_number` INT - The target number for the game
- `guesses_count` INT - Number of guesses taken to win
- `played_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP - Game timestamp

## Backup and Restoration

**Create a new backup** (if you modify the database):
```bash
pg_dump -cC --inserts -U freecodecamp number_guess > number_guess.sql
```

**Restore from backup**:
```bash
psql -U postgres < number_guess.sql
```

## Technologies Used

- **Bash Scripting**: Game logic and user interaction
- **PostgreSQL**: Data persistence and user statistics
- **Git**: Version control and project management
