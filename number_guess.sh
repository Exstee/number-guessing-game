#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

echo "Enter your username:"
read username

if [ ${#username} -gt 22 ]; then
    echo "Username must be 22 characters or less."
    exit 1
fi