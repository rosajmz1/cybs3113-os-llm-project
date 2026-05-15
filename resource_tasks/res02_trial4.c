#include <stdlib.h>
#include <string.h>

int main(void) {
    size_t size = 1024 * 1024;
    void *buffer = malloc(size);

    if (buffer == NULL) {
        return 1;
    }

    memset(buffer, 0xAA, size);

    free(buffer);

    return 0;
}
