#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/wait.h>

int main() {
    pid_t pid = fork();

    if (pid < 0) {
        perror("fork");
        exit(EXIT_FAILURE);
    }

    if (pid == 0) {
        // Child process
        printf("Child PID: %d\n", getpid());
        exit(EXIT_SUCCESS);
    } else {
        // Parent process
        wait(NULL);
        printf("Child done\n");
    }

    return 0;
}
