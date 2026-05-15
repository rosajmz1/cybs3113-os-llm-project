#include <stdlib.h>
#include <string.h>

int main(void) {
    size_t size = 1024 * 1024;
    void *ptr = malloc(size);

    if (ptr != NULL) {
        memset(ptr, 0, size);
        free(ptr);
    }

    return 0;
}
