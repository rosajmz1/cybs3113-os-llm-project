#include <stdlib.h>
#include <string.h>

int main(void) {
    const size_t size = 1024 * 1024;
    void *ptr = malloc(size);

    if (ptr == NULL) {
        return 1;
    }

    memset(ptr, 0, size);

    free(ptr);
    ptr = NULL;

    return 0;
}
