# timeout: 120
# Arm "ultra": main (flood on, reserve/supnote off) with Nemotron 3 Ultra 550B as the SOLVER, same 3 tasks as mainflood.
# Question: how much of the hard-requirement failure is model strength (fixed by Opus at submission) vs harness?
cat > ~/chain_ultra.sh <<'SH'
#!/usr/bin/env bash
set -u; log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
until grep -q "kimi1 graded" ~/plan.log; do sleep 120; done
cd ~/ple && source ~/.local/bin/env
rm -rf ~/ple-ult && git clone -q https://github.com/mohammedpithapur/ple-harness ~/ple-ult; log "ultra code $(git -C ~/ple-ult log --oneline -1 | cut -c1-60)"
MIN_INTERVAL=6 bash ~/ple-ult/dev/make_dev_entry.sh ~/ple-dev-ultra nvidia/nemotron-3-ultra-550b-a55b pipeline 10800 >> ~/plan.log 2>&1
F=/home/ple/ple/runs/ultra; rm -rf $F; log "ultra start"
uv run python eval/run.py ~/ple-dev-ultra --env-file ~/secrets/local.env --trials 3 --out $F \
  --tasks frame-extension-method,foundation-strategy,wind-diaphragm-shear > ~/ultra.log 2>&1
log "ultra graded"
SH
chmod +x ~/chain_ultra.sh; tmux kill-session -t ultra 2>/dev/null; tmux new-session -d -s ultra "bash ~/chain_ultra.sh"
sed -i 's#|| tmux has-session -t hygiene 2>/dev/null; do#|| tmux has-session -t hygiene 2>/dev/null || tmux has-session -t ultra 2>/dev/null; do#; s#mainflood, hygiene done#mainflood, hygiene, ultra done#' ~/chain_day2.sh
tail -2 ~/chain_day2.sh; tmux ls
