# timeout: 120
# r14 = r13 replicated (new trials, same 12 tasks), so the speclist decision rests on 24 paired trials, not 12.
# r15 = 6 h budget (Stage 2's limit) on wave-1 tasks, both configs; compare with the 3 h r13/r14 wave-1 trials.
src=~/queue/0140-r13-speclist-paired.sh
sed -e 's/r13/r14/g' -e 's/^# r14: .*/# r14: replicate of r13 (A = plain start + end gate, B = A + PLE_SPECLIST), 3 h, same 12 tasks/' $src > ~/queue/0150-r14-speclist-replicate.sh
cat > ~/queue/0160-r15-6h.sh <<'SH'
#!/usr/bin/env bash
# r15: 6 h budget on the 6 wave-1 tasks: A = plain start + end gate, B = A + PLE_SPECLIST (B skipped if the smoke failed)
set -u; log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
cd ~/ple && source ~/.local/bin/env
M=z-ai/glm-5.3-flash
rm -rf ~/ple-r15; git clone -q https://github.com/mohammedpithapur/ple-harness ~/ple-r15
log "r15 6h start code $(git -C ~/ple-r15 log --oneline -1 | cut -c1-40)"
EXTRA_ENV="PLE_THIN=1 PLE_PLAINSTART=1 PLE_REGFLOOD=0" MIN_INTERVAL=6 bash ~/ple-r15/dev/make_dev_entry.sh ~/ple-dev-r15p $M pipeline 21600 >> ~/plan.log 2>&1
EXTRA_ENV="PLE_THIN=1 PLE_PLAINSTART=1 PLE_REGFLOOD=0 PLE_SPECLIST=1" MIN_INTERVAL=6 bash ~/ple-r15/dev/make_dev_entry.sh ~/ple-dev-r15t $M pipeline 21600 >> ~/plan.log 2>&1
W1=heat-rejection-life-cycle-cost,mv-conveyance-study,lv-cable-sizing,foundation-strategy,frame-extension-method,cooling-water-flush-plan
run() { DEV=$1; OUT=$2; T=$3; rm -rf /home/ple/ple/runs/$OUT
  uv run python eval/run.py $DEV --env-file ~/secrets/local.env --trials 6 --out /home/ple/ple/runs/$OUT --tasks $T > ~/$OUT.log 2>&1
  log "$OUT graded"; bash ~/evidence_pack.sh $OUT >> ~/plan.log 2>&1; }
SPECOK=1
if ! grep -rqE "spec: [1-9][0-9]* requirement" /home/ple/ple/runs/specsmoke 2>/dev/null; then SPECOK=0; log "r15: B arm skipped (smoke failed)"; fi
run ~/ple-dev-r15p r15pa $W1 &
if [ $SPECOK = 1 ]; then sleep 300; run ~/ple-dev-r15t r15ta $W1 & fi
wait; log "r15 6h done"
SH
bash -n ~/queue/0150-r14-speclist-replicate.sh && bash -n ~/queue/0160-r15-6h.sh && grep -n "^# r1[45]\|EXTRA_ENV\|SPECGUARD" ~/queue/0150-r14-speclist-replicate.sh ~/queue/0160-r15-6h.sh
ls ~/queue | grep sh; df -h / | tail -1
