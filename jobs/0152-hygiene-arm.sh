# timeout: 120
# A/B arm "hygiene" (a46c672+: PLE_RESERVE=1 PLE_SUPNOTE=1) vs "mainflood" (bafa820, both off), same 3 tasks.
# Starts when Kimi is graded (keeps concurrency near 9). Resize waits for it and for mainflood.
cat > ~/chain_hygiene.sh <<'SH'
#!/usr/bin/env bash
set -u; log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
until grep -q "kimi1 graded" ~/plan.log; do sleep 120; done
cd ~/ple && source ~/.local/bin/env
rm -rf ~/ple-hyg && git clone -q https://github.com/mohammedpithapur/ple-harness ~/ple-hyg; log "hygiene code $(git -C ~/ple-hyg log --oneline -1 | cut -c1-60)"
EXTRA_ENV="PLE_RESERVE=1 PLE_SUPNOTE=1" MIN_INTERVAL=6 bash ~/ple-hyg/dev/make_dev_entry.sh ~/ple-dev-hygiene nvidia/nemotron-3.5-super-vl-120b-a12b pipeline 10800 >> ~/plan.log 2>&1
F=/home/ple/ple/runs/hygiene; rm -rf $F; log "hygiene start"
uv run python eval/run.py ~/ple-dev-hygiene --env-file ~/secrets/local.env --trials 3 --out $F \
  --tasks frame-extension-method,foundation-strategy,wind-diaphragm-shear > ~/hygiene.log 2>&1
log "hygiene graded"
SH
chmod +x ~/chain_hygiene.sh; tmux kill-session -t hygiene 2>/dev/null; tmux new-session -d -s hygiene "bash ~/chain_hygiene.sh"
# day2 (running line 2 = kimi): keep the first two lines byte-identical, change what follows
python3 - <<'PY'
import os
p=os.path.expanduser('~/chain_day2.sh'); s=open(p).read()
s=s.replace("while tmux has-session -t sixh 2>/dev/null; do sleep 120; done",
            "while tmux has-session -t sixh 2>/dev/null || tmux has-session -t mainflood 2>/dev/null || tmux has-session -t hygiene 2>/dev/null; do sleep 120; done")
s=s.replace("(kimi, regrep, six-hour done)","(kimi, regrep, six-hour, mainflood, hygiene done)")
open(p,'w').write(s)
PY
cat ~/chain_day2.sh; tmux ls
