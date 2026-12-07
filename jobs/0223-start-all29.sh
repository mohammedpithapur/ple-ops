# timeout: 200
# start the all-29 strong run now (the three-way has 1 plain task left; VM idle)
tmux kill-session -t all29 2>/dev/null
sed 's/^while pgrep.*done$/# (no wait: started early, one plain task still running)/' ~/chain_all29.sh > ~/chain_all29_now.sh && chmod +x ~/chain_all29_now.sh
bash -n ~/chain_all29_now.sh && tmux new-session -d -s all29 "bash ~/chain_all29_now.sh"; sleep 60; tmux ls | cut -c1-30; tail -3 ~/plan.log | cut -c1-140
