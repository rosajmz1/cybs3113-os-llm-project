#!/bin/bash

ulimit -t 120
ulimit -f 102400
ulimit -u 30

./$1 > output.log 2> error.log

if [ $? -ne 0 ]; then
    echo "Ulimit triggered: Program exceeded limits!" >> error.log
fi
