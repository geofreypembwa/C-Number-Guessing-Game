# C-Number-Guessing-Game
This C program is a console-based number guessing game. It generates a random number between 0 and 100 and gives the user 10 attempts to guess it. After each valid guess, the program indicates whether the number is too high, too low, or correct. The game ends when the user guesses correctly or runs out of attempts.

## Tests

Run the test script:

```bash
./run_tests.sh
```

It needs only `bash` and `gcc`. It compiles `Guess number game.c` with `-Wall -Wextra -std=c11`, tests non-numeric input and end of input, prints one PASS or FAIL line, and exits non-zero if the test fails.
