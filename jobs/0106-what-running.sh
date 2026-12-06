# timeout: 120
tail -6 ~/plan.log | cut -c1-120; tmux ls
ps -eo etime,args --sort=etime | grep -E "eval/run.py|buildx|docker build|chain_" | grep -v grep | cut -c1-150 | head -12
ls -la ~/all29b.log ~/kimi1.log 2>&1 | cut -c1-120
