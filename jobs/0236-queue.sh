# timeout: 300
# Always-full VM: ~/batchq runs ~/queue/*.sh one after another (oldest name first), each only after no eval is running.
mkdir -p ~/queue ~/queue/done
cat > ~/batchq.sh <<'SH'
#!/usr/bin/env bash
log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
while true; do
  while pgrep -f "eval/run.py" >/dev/null; do sleep 60; done
  next=$(ls ~/queue/*.sh 2>/dev/null | sort | head -1)
  if [ -z "$next" ]; then sleep 120; continue; fi
  log "queue: start $(basename $next)"; bash "$next" >> ~/queue/$(basename $next .sh).log 2>&1
  log "queue: done $(basename $next) exit $?"; mv "$next" ~/queue/done/
done
SH
chmod +x ~/batchq.sh
tmux has-session -t batchq 2>/dev/null || tmux new-session -d -s batchq "bash ~/batchq.sh"
# first queued item: the 10-task test set, strong mode with tonight's fixes (brief + IFC attribute hints), 1 run
cat > ~/queue/0010-sub10-strongfix.sh <<'SH'
#!/usr/bin/env bash
log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
cd ~/ple && source ~/.local/bin/env
M=z-ai/glm-5.3-flash
MEAS="PLE_REQBRIEF=1 PLE_SOLVE=1 PLE_RESERVE=1 PLE_SUPNOTE=1 PLE_CONVENTIONS=1 PLE_RUBRIC=1"
T=heat-rejection-life-cycle-cost,data-hall-mep-routing,cooling-water-flush-plan,mv-conveyance-study,lv-cable-sizing,division-26-specifications,data-center-site-model,seismic-diaphragm-shear,pre-application-capacity-response,landscape-sheet-revision
rm -rf ~/ple-sub; git clone -q -b strong https://github.com/mohammedpithapur/ple-harness ~/ple-sub
log "sub10-strongfix code $(git -C ~/ple-sub log --oneline -1 | cut -c1-12)"
docker network prune -f >/dev/null 2>&1
EXTRA_ENV="PLE_LEAN=1 $MEAS" MIN_INTERVAL=6 bash ~/ple-sub/dev/make_dev_entry.sh ~/ple-dev-sub $M pipeline 10800 >> ~/plan.log 2>&1
F=/home/ple/ple/runs/sub10a; rm -rf $F
uv run python eval/run.py ~/ple-dev-sub --env-file ~/secrets/local.env --trials 10 --out $F --tasks $T > ~/sub10a.log 2>&1
log "sub10-strongfix graded"
SH
ls ~/queue; tmux ls | cut -c1-30
