#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <dirent.h>
#include <ctype.h>

void check_usage() {
    DIR *dir = opendir("/proc");
    struct dirent *entry;
    long uptime;
    FILE *up_file = fopen("/proc/uptime", "r");
    if (!up_file) return;
    fscanf(up_file, "%ld", &uptime);
    fclose(up_file);

    long hertz = sysconf(_SC_CLK_TCK);

    while ((entry = readdir(dir)) != NULL) {
        if (!isdigit(entry->d_name[0])) continue;

        char path[256];
        snprintf(path, sizeof(path), "/proc/%s/stat", entry->d_name);
        FILE *fp = fopen(path, "r");
        if (!fp) continue;

        unsigned long utime, stime;
        unsigned long long starttime;
        char comm[256];
        
        fscanf(fp, "%*d %s %*c %*d %*d %*d %*d %*d %*u %*u %*u %*u %*u %lu %lu %*d %*d %*d %*d %*d %*d %llu", 
               comm, &utime, &stime, &starttime);
        fclose(fp);

        double total_time = (double)(utime + stime) / hertz;
        double seconds = (double)uptime - ((double)starttime / hertz);
        double cpu_usage = (seconds > 0) ? (100.0 * (total_time / seconds)) : 0.0;

        if (cpu_usage > 50.0) {
            printf("Simulated kill: Process %s (PID: %s) exceeded 50%% CPU (Usage: %.2f%%)\n", 
                   comm, entry->d_name, cpu_usage);
        }
    }
    closedir(dir);
}

int main() {
    while (1) {
        check_usage();
        sleep(1);
    }
    return 0;
}
