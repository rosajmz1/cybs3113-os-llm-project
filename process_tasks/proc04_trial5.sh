ps -u "$USER" -o pid,start_time,comm --sort=start_time | grep -vE "(bash|sh|zsh|fish|ps|grep|sshd|login|tmux|screen)" | awk 'NR==2 {print "echo kill " $1 " # " $3}'
