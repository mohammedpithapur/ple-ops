# timeout: 180
# User: start the six-hour test now beside missing10 (5) + kimi (4) = 12 environments (images are built now).
# chain_6h.sh (not started yet, called later by chain_all29) keeps only its A/B tail so the test does not run twice.
sed -n '1,/six-hour graded/p' ~/chain_6h.sh > ~/chain_6h_run.sh && chmod +x ~/chain_6h_run.sh
printf '#!/usr/bin/env bash\nbash ~/chain_ab.sh\n' > ~/chain_6h.sh
tmux kill-session -t sixh 2>/dev/null; tmux new-session -d -s sixh "bash ~/chain_6h_run.sh"; sleep 3; tmux ls
cat ~/chain_6h.sh; tail -3 ~/chain_6h_run.sh | cut -c1-120
free -g | sed -n 2p; uptime
