#!/bin/bash

THRESHOLD=50

while true; do
    ps -eo pid,pcpu,comm --no-headers | while read -r pid cpu comm; do
        if (( $(echo "$cpu > $THRESHOLD" | bc -l) )); then
            echo "Process $comm ($pid) exceeded $THRESHOLD% CPU usage (Current: $cpu%). Simulating kill..."
        fi
    done
    sleep 1
done
