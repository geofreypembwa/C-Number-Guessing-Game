#include <stdio.h>   // for input and output
#include <stdlib.h>  // for random number generation
#include <time.h>    // for time, used as seed (starting point)

int main() {
    srand(time(0));
    int x = rand() % 101;  // generate a number in the range 0 to 100

    printf("\tWelcome\n You are required to guess a number in a range from 0 to 100\nYou have 10 attempts\n\n ");

    int a = -1, n = 0;
    do {
        printf("\n\nGuess a number:\t ");
        if (scanf("%d", &a) != 1) {
            printf("Invalid input!\nTry again\n");
            // clear the bad input line
            int ch;
            while ((ch = getchar()) != '\n' && ch != EOF) {
            }
            if (feof(stdin)) {
                break;
            }
            n++;
            printf("%d attempts remaining\n", 10 - n);
            continue;
        }

        if (a < x - 25)
            printf("The number is much lower\nTry again\n");
        else if (a < x)
            printf("The number is lower\nTry again\n");
        else if (a == x)
            printf("CONGRATULATIONS\n");
        else if (a > x + 25)
            printf("The number is much larger\nTry again\n");
        else if (a > x)
            printf("The number is larger\nTry again\n");

        n++;
        if (a != x && n < 10)
            printf("%d attempts remaining\n", 10 - n);
    } while (a != x && n < 10);

    if (a != x)
        printf("\n\nGame Over!\nThe number was %d\n", x);

    return 0;
}
