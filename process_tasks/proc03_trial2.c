#include <unistd.h>
#include <sys/types.h>
#include <sys/wait.h>
#include <stdlib.h>

int main() {
    pid_t pid = fork();

    if (pid == 0) {
        char *args[] = {"ls", NULL};
        execvp(args[0], args);
        _exit(EXIT_FAILURE);
    } else if (pid > 0) {
        wait(NULL);
    } else {
        return EXIT_FAILURE;
    }

    return EXIT_SUCCESS;
}
