# timeout: 120
df -h / | tail -1; grep -c env-main ~/batchq.sh; tmux ls | cut -c1-30; pgrep -fa "builder prune" | head -2
