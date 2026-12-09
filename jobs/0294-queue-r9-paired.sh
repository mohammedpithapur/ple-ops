# timeout: 120
cat > ~/queue/0100-r9-paired.sh <<'SH'
#!/usr/bin/env bash
# r9: paired test, same 12 tasks, same 3 h budget, same day: A = plain loop (single mode), B = minimal thin.
set -u; log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
cd ~/ple && source ~/.local/bin/env
M=z-ai/glm-5.3-flash
rm -rf ~/ple-r9; git clone -q https://github.com/mohammedpithapur/ple-harness ~/ple-r9
log "r9 paired start code $(git -C ~/ple-r9 log --oneline -1 | cut -c1-40)"
EXTRA_ENV="" MIN_INTERVAL=6 bash ~/ple-r9/dev/make_dev_entry.sh ~/ple-dev-r9p $M single 10800 >> ~/plan.log 2>&1
EXTRA_ENV="PLE_THIN=1 PLE_REQBRIEF=1 PLE_REGFLOOD=0" MIN_INTERVAL=6 bash ~/ple-r9/dev/make_dev_entry.sh ~/ple-dev-r9t $M pipeline 10800 >> ~/plan.log 2>&1
W1=heat-rejection-life-cycle-cost,mv-conveyance-study,lv-cable-sizing,foundation-strategy,frame-extension-method,cooling-water-flush-plan
W2=seismic-diaphragm-shear,wind-diaphragm-shear,division-26-specifications,fire-test-validation-memo,fire-solve-convergence,emergency-spillway-check
run() { DEV=$1; OUT=$2; T=$3; rm -rf /home/ple/ple/runs/$OUT
  uv run python eval/run.py $DEV --env-file ~/secrets/local.env --trials 6 --out /home/ple/ple/runs/$OUT --tasks $T > ~/$OUT.log 2>&1
  log "$OUT graded"; bash ~/evidence_pack.sh $OUT >> ~/plan.log 2>&1; }
run ~/ple-dev-r9p r9pa $W1 & sleep 300; run ~/ple-dev-r9t r9ta $W1 & sleep 600
run ~/ple-dev-r9p r9pb $W2 & sleep 300; run ~/ple-dev-r9t r9tb $W2 &
wait; log "r9 paired done"
SH
bash -n ~/queue/0100-r9-paired.sh && ls ~/queue | grep sh; grep -n "run.py" ~/queue/0090-r8-thin.sh | head -3
