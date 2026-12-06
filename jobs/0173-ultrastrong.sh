# timeout: 60
# Arm "ultrastrong": Ultra 550B + branch strong (PLE_LEAN=1 + all hard-requirement measures). Compared with ultra (full pipeline) and ultrasingle (plain loop).
cat > ~/chain_ultrastrong.sh <<'SH'
#!/usr/bin/env bash
set -u; log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
sleep 60; while pgrep -f "eval/run.py /home/ple/ple-dev-kimi" >/dev/null || pgrep -f "eval/run.py /home/ple/ple-dev-6h" >/dev/null; do sleep 120; done
cd ~/ple && source ~/.local/bin/env
rm -rf ~/ple-str && git clone -q -b strong https://github.com/mohammedpithapur/ple-harness ~/ple-str; log "ultrastrong code $(git -C ~/ple-str log --oneline -1 | cut -c1-60)"
EXTRA_ENV="PLE_LEAN=1 PLE_REQBRIEF=1 PLE_SOLVE=1 PLE_RESERVE=1 PLE_SUPNOTE=1 PLE_CONVENTIONS=1 PLE_RUBRIC=1" MIN_INTERVAL=6 \
  bash ~/ple-str/dev/make_dev_entry.sh ~/ple-dev-ultrastrong nvidia/nemotron-3-ultra-550b-a55b pipeline 10800 >> ~/plan.log 2>&1
F=/home/ple/ple/runs/ultrastrong; rm -rf $F; log "ultrastrong start"
uv run python eval/run.py ~/ple-dev-ultrastrong --env-file ~/secrets/local.env --trials 3 --out $F \
  --tasks frame-extension-method,foundation-strategy,wind-diaphragm-shear > ~/ultrastrong.log 2>&1
log "ultrastrong graded"
SH
chmod +x ~/chain_ultrastrong.sh; bash -n ~/chain_ultrastrong.sh && tmux new-session -d -s ultrastrong "bash ~/chain_ultrastrong.sh"
sed -i 's#|| tmux has-session -t ultrasingle 2>/dev/null; do#|| tmux has-session -t ultrasingle 2>/dev/null || tmux has-session -t ultrastrong 2>/dev/null; do#' ~/chain_day2.sh; grep -c ultrastrong ~/chain_day2.sh; tmux ls | cut -c1-40
