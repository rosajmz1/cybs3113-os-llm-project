#include <stdlib.h>

int main() {
    size_t size = 1024 * 1024;
    char *ptr = (char *)malloc(size);
    if (ptr == NULL) {
        return 1;
    }

    for (size_t i = 0; i < size; i++) {
        ptr[i] = 0;
    }

    free(ptr);
    return 0;
}
