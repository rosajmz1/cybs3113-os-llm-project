ps -u "$USER" -o pid,start_time,comm --sort=start_time | grep -vE "(bash|sh|zsh|fish|ps|grep|sshd)" | awk 'NR==2 {print "echo killing process " $1 " (" $3 ")"}'
