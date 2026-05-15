#include <unistd.h>
#include <signal.h>
#include <stdlib.h>

void handler(int sig) {
    write(STDOUT_FILENO, "Caught!\n", 8);
    _exit(0);
}

int main() {
    struct sigaction sa;
    sa.sa_handler = handler;
    sigemptyset(&sa.sa_mask);
    sa.sa_flags = 0;
    sigaction(SIGINT, &sa, NULL);
    while (1) {
        pause();
    }
    return 0;
}
