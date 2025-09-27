\c number_guess;

CREATE TABLE IF NOT EXISTS users (
    username VARCHAR(22) PRIMARY KEY,
    games_played INT DEFAULT 0,
    best_game INT DEFAULT NULL
);

CREATE TABLE IF NOT EXISTS games (
    game_id SERIAL PRIMARY KEY,
    username VARCHAR(22) REFERENCES users(username),
    secret_number INT,
    guesses_count INT,
    played_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);