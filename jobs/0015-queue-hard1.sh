# timeout: 120
# hard1: the 4 hardest dev tasks not in cf1, all improvements on, 3 h cap, 3 at a time.
# Waits in its own tmux session until cf1 ends, then pulls the newest harness and starts.
cat > ~/hard1.sh <<'SH'
#!/usr/bin/env bash
while tmux has-session -t cf1 2>/dev/null; do sleep 60; done
echo "$(date -u +%FT%TZ) cf1 done, starting hard1" >> ~/plan.log
git -C ~/ple-harness pull -q; git -C ~/ple-harness log --oneline -1 >> ~/plan.log
MIN_INTERVAL=12 bash ~/ple-harness/dev/make_dev_entry.sh ~/ple-dev-hard "" pipeline 10800 >> ~/plan.log 2>&1
docker network prune -f >/dev/null 2>&1
cd ~/ple && source ~/.local/bin/env && uv run python eval/run.py ~/ple-dev-hard --env-file ~/secrets/local.env \
  --trials 3 --tasks data-hall-mep-routing,heat-rejection-life-cycle-cost,foundation-strategy,emergency-spillway-check > ~/hard1.log 2>&1
echo "$(date -u +%FT%TZ) hard1 finished: $(grep -o '/home/[^ ]*/runs/[^ /]*' ~/hard1.log | head -1)" >> ~/plan.log
SH
chmod +x ~/hard1.sh
tmux kill-session -t hard1 2>/dev/null; tmux new-session -d -s hard1 "bash ~/hard1.sh"
sleep 2; tmux ls; tail -3 ~/plan.log 2>/dev/null
