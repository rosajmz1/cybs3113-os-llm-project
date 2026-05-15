while true; do
    ps -eo pid,pcpu,comm --no-headers | awk -v limit=50.0 '$2 > limit {print "Simulating kill of process " $3 " (PID: " $1 ") for " $2 "% CPU usage"}'
    sleep 1
donem
