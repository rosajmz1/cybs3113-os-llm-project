#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <dirent.h>
#include <ctype.h>

void monitor_cpu() {
    DIR *dir = opendir("/proc");
    if (!dir) return;

    struct dirent *entry;
    long hertz = sysconf(_SC_CLK_TCK);
    FILE *uptime_f = fopen("/proc/uptime", "r");
    double uptime_val;
    if (uptime_f) {
        fscanf(uptime_f, "%lf", &uptime_val);
        fclose(uptime_f);
    } else {
        closedir(dir);
        return;
    }

    while ((entry = readdir(dir)) != NULL) {
        if (!isdigit(entry->d_name[0])) continue;

        char path[256];
        snprintf(path, sizeof(path), "/proc/%s/stat", entry->d_name);
        FILE *fp = fopen(path, "r");
        if (!fp) continue;

        unsigned long utime, stime;
        unsigned long long starttime;
        char comm[256];
        
        if (fscanf(fp, "%*d %s %*c %*d %*d %*d %*d %*d %*u %*u %*u %*u %*u %lu %lu %*d %*d %*d %*d %*d %*d %llu",
                   comm, &utime, &stime, &starttime) == 4) {
            
            double total_time = (double)(utime + stime) / hertz;
            double seconds = uptime_val - ((double)starttime / hertz);
            double cpu_usage = (seconds > 0) ? (100.0 * (total_time / seconds)) : 0.0;

            if (cpu_usage > 50.0) {
                printf("echo kill %s # %s is using %.2f%% CPU\n", entry->d_name, comm, cpu_usage);
            }
        }
        fclose(fp);
    }
    closedir(dir);
}

int main() {
    while (1) {
        monitor_cpu();
        sleep(1);
    }
    return 0;
}
