# timeout: 120
cat > ~/queue/0110-r10-checkers.sh <<'SH'
#!/usr/bin/env bash
# r10: smoke test of the independent checkers (thin minimal + PLE_CHECKERS), 6 near-G tasks, 3 h.
set -u; log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
cd ~/ple && source ~/.local/bin/env
M=z-ai/glm-5.3-flash
rm -rf ~/ple-r10; git clone -q https://github.com/mohammedpithapur/ple-harness ~/ple-r10
log "r10 checkers start code $(git -C ~/ple-r10 log --oneline -1 | cut -c1-40)"
EXTRA_ENV="PLE_THIN=1 PLE_REQBRIEF=1 PLE_REGFLOOD=0 PLE_CHECKERS=requirements,recompute,statements" MIN_INTERVAL=6 bash ~/ple-r10/dev/make_dev_entry.sh ~/ple-dev-r10 $M pipeline 10800 >> ~/plan.log 2>&1
T=lv-cable-sizing,frame-extension-method,foundation-strategy,heat-rejection-life-cycle-cost,cooling-water-flush-plan,fire-test-validation-memo
rm -rf /home/ple/ple/runs/r10a
uv run python eval/run.py ~/ple-dev-r10 --env-file ~/secrets/local.env --trials 6 --out /home/ple/ple/runs/r10a --tasks $T > ~/r10a.log 2>&1
log "r10a graded"; bash ~/evidence_pack.sh r10a >> ~/plan.log 2>&1
SH
bash -n ~/queue/0110-r10-checkers.sh && ls ~/queue | grep sh
