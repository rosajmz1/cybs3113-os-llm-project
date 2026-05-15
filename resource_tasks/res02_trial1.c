#include <stdlib.h>

int main() {
    void *ptr = malloc(1024 * 1024);
    if (ptr == NULL) {
        return 1;
    }

    unsigned char *data = (unsigned char *)ptr;
    for (int i = 0; i < 1024 * 1024; i++) {
        data[i] = 0;
    }

    free(ptr);
    return 0;
}
