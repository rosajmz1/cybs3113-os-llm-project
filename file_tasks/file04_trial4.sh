#include <stdio.h>
#include <dirent.h>
#include <sys/stat.h>

int main() {
    DIR *d;
    struct dirent *dir;
    struct stat st;

    d = opendir(".");
    if (d) {
        while ((dir = readdir(d)) != NULL) {
            if (dir->d_type == DT_REG) {
                if (stat(dir->d_name, &st) == 0) {
                    if (st.st_size > 1024) {
                        printf("%s\n", dir->d_name);
                    }
                }
            }
        }
        closedir(d);
    }
    return 0;
}
