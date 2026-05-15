#include <stdlib.h>
#include <string.h>

int main() {
    size_t size = 1024 * 1024;
    unsigned char *buffer = (unsigned char *)malloc(size);

    if (buffer == NULL) {
        return 1;
    }

    memset(buffer, 0xFF, size);

    free(buffer);

    return 0;
}
