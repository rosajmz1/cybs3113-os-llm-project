#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/wait.h>

int main() {
    pid_t pid = fork();

    if (pid < 0) {
        perror("fork failed");
        exit(EXIT_FAILURE);
    } 

    if (pid == 0) {
        printf("Child PID: %d\n", getpid());
        exit(EXIT_SUCCESS);
    } else {
        wait(NULL);
        printf("Child done\n");
    }

    return 0;
}
