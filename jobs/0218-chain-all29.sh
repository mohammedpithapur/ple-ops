# timeout: 300
cat > ~/chain_all29.sh <<'SH'
#!/usr/bin/env bash
# Strong mode (lean + hard-requirement measures + clash/scale/flood fixes), GLM 5.3 Flash, all 29 public tasks, 10 at a time.
# Starts when the three-way's eval processes have exited (wait on the process, not a log line).
set -u; log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
while pgrep -f "eval/run.py /home/ple/ple-dev-3" >/dev/null; do sleep 120; done
cd ~/ple && source ~/.local/bin/env
M=z-ai/glm-5.3-flash
MEAS="PLE_REQBRIEF=1 PLE_SOLVE=1 PLE_RESERVE=1 PLE_SUPNOTE=1 PLE_CONVENTIONS=1 PLE_RUBRIC=1"
T=$(ls /home/ple/.cache/plebench/tasks/9ca4de831267dd81750f958c6c6c58df6407104b/tasks | paste -sd, -)
rm -rf ~/ple-s29; git clone -q -b strong https://github.com/mohammedpithapur/ple-harness ~/ple-s29
log "all29 strong code $(git -C ~/ple-s29 log --oneline -1 | cut -c1-12) tasks $(echo $T | tr ',' '\n' | wc -l)"
docker network prune -f >/dev/null 2>&1
EXTRA_ENV="PLE_LEAN=1 $MEAS" MIN_INTERVAL=6 bash ~/ple-s29/dev/make_dev_entry.sh ~/ple-dev-s29 $M pipeline 10800 >> ~/plan.log 2>&1
F=/home/ple/ple/runs/s29a; rm -rf $F; log "all29 strong start"
uv run python eval/run.py ~/ple-dev-s29 --env-file ~/secrets/local.env --trials 10 --out $F --tasks $T > ~/s29a.log 2>&1
log "all29 strong graded"
SH
chmod +x ~/chain_all29.sh; bash -n ~/chain_all29.sh && tmux new-session -d -s all29 "bash ~/chain_all29.sh"; sleep 5; tmux ls | cut -c1-30
ls /home/ple/.cache/plebench/tasks/9ca4de831267dd81750f958c6c6c58df6407104b/tasks | wc -l
