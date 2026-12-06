# timeout: 60
tail -4 ~/plan.log | cut -c1-120; tmux ls; echo "containers: $(docker ps --format '{{.Names}}' | grep -c env-main)"; free -g | sed -n 2p; uptime
