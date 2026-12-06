# timeout: 60
# Model ladder (launch AFTER the disk resize): same harness (main at launch), same 4 tasks, 3 models in parallel (12 envs).
cat > ~/chain_ladder.sh <<'SH'
#!/usr/bin/env bash
set -u; log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
cd ~/ple && source ~/.local/bin/env
rm -rf ~/ple-lad && git clone -q https://github.com/mohammedpithapur/ple-harness ~/ple-lad; log "ladder code $(git -C ~/ple-lad log --oneline -1 | cut -c1-60)"
T=frame-extension-method,foundation-strategy,wind-diaphragm-shear,heat-rejection-life-cycle-cost
run() { N=$1; M=$2
  MIN_INTERVAL=6 bash ~/ple-lad/dev/make_dev_entry.sh ~/ple-dev-lad-$N $M pipeline 10800 >> ~/plan.log 2>&1
  F=/home/ple/ple/runs/lad-$N; rm -rf $F; log "ladder $N ($M) start"
  uv run python eval/run.py ~/ple-dev-lad-$N --env-file ~/secrets/local.env --trials 4 --out $F --tasks $T > ~/lad-$N.log 2>&1
  log "ladder $N graded"; }
run mistral mistralai/mistral-large-4-1t-a52b &
sleep 300; run step5 stepfun-ai/step-5-preview &
sleep 300; run glm53 z-ai/glm-5.3-flash &
wait; log "ladder done"
SH
chmod +x ~/chain_ladder.sh; bash -n ~/chain_ladder.sh && echo syntax-ok
