#include <unistd.h>
#include <sys/types.h>
#include <sys/wait.h>

int main() {
    pid_t pid = fork();

    if (pid == 0) {
        char *args[] = {"ls", NULL};
        execvp(args[0], args);
    } else if (pid > 0) {
        wait(NULL);
    }

    return 0;
}
