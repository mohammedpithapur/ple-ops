# timeout: 120
# Dev-set artifacts for the submission: tested config (plain start + end gate + stall recovery + IFC check), harness
# c254e4f, GLM-5.3-Flash, 3 h per task. Batches 12 + 5 on day 1, 12 on day 2 (free quota ~ one 12-task wave a day).
# Kaggle's page (which governs) allows a different dev model when the writeup says so.
mkdir -p ~/sub
TD=/home/ple/.cache/plebench/tasks/9ca4de831267dd81750f958c6c6c58df6407104b/tasks
ls $TD > ~/sub/tasks.txt; echo "tasks: $(wc -l < ~/sub/tasks.txt)"
[ -f ~/sub/next ] || echo 0 > ~/sub/next
cat > ~/queue/0220-sub-batch.sh <<'SH'
#!/usr/bin/env bash
# runs every unfinished batch in turn; ~/sub/next holds the next one. If the VM stops, the queue restarts this file on
# boot and it carries on. While keys are refused the VM stays awake for 90 min, then its idle auto-stop deallocates it.
log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
cd ~/ple && source ~/.local/bin/env
awake() { echo $(( $(date +%s) + $1 )) > ~/ple-ops/KEEP_AWAKE_UNTIL; }
keyok() { ( set -a; . ~/secrets/local.env; set +a; [ "$(curl -s -m 60 -o /dev/null -w '%{http_code}' https://integrate.api.nvidia.com/v1/chat/completions -H "Authorization: Bearer $NVIDIA_API_KEY" -H 'Content-Type: application/json' -d '{"model":"z-ai/glm-5.3-flash","messages":[{"role":"user","content":"ok"}],"max_tokens":5}')" = 200 ] ); }
if [ ! -f ~/sub/built ]; then rm -rf ~/ple-sub
  git clone -q https://github.com/mohammedpithapur/ple-harness ~/ple-sub && git -C ~/ple-sub checkout -q c254e4f || { log "sub: clone failed"; exit 1; }
  EXTRA_ENV="PLE_THIN=1 PLE_PLAINSTART=1 PLE_REGFLOOD=0" MIN_INTERVAL=9 bash ~/ple-sub/dev/make_dev_entry.sh ~/ple-dev-sub z-ai/glm-5.3-flash pipeline 10800 >> ~/plan.log 2>&1 && touch ~/sub/built; fi
RANGE=("1,12" "13,17" "18,29")
awake 5400
while i=$(cat ~/sub/next); [ "$i" -lt 3 ]; do
  n=0; until keyok; do n=$((n+1)); [ $((n%6)) = 1 ] && log "sub batch $i: keys refused, waiting"; sleep 600; done
  T=$(sed -n "${RANGE[$i]}p" ~/sub/tasks.txt | paste -sd, -); k=$(echo $T | tr ',' '\n' | wc -l); OUT=sub29b$i
  [ -d /home/ple/ple/runs/$OUT ] && mv /home/ple/ple/runs/$OUT /home/ple/ple/runs/$OUT.void.$(date +%s)
  log "sub batch $i start, $k tasks"; awake 1800
  uv run python eval/run.py ~/ple-dev-sub --env-file ~/secrets/local.env --trials 12 --out /home/ple/ple/runs/$OUT --tasks $T > ~/$OUT.log 2>&1
  awake 1800
  n429=$(cat /home/ple/ple/runs/$OUT/attempt*/jobs/*/*/agent/verify-gated-engineer.txt 2>/dev/null | grep -acE "rate limited \(429\)|Error code: 429")
  log "sub batch $i graded, 429s=$n429"
  bash ~/evidence_pack.sh $OUT >> ~/plan.log 2>&1
  # void = provider outage, judged on the 429 count alone, never on the scores
  if [ "$n429" -gt $((k*20)) ]; then log "sub batch $i VOID (provider rate limit), will rerun"; awake 1500; sleep 1200; else echo $((i+1)) > ~/sub/next; awake 5400; fi
done
log "sub: all batches done"
cd ~/ple && uv run python -m kit artifacts ~/ple-dev-sub > ~/sub/kit_artifacts.txt 2>&1
mkdir -p ~/ple-ops/results/sub && cp ~/sub/kit_artifacts.txt ~/ple-dev-sub/artifacts/manifest.json ~/ple-ops/results/sub/ && du -sh ~/ple-dev-sub/artifacts >> ~/ple-ops/results/sub/kit_artifacts.txt
cd ~/ple-ops && git add results/sub && git commit -q -m "sub: kit artifacts report" && timeout 120 git pull -q --rebase origin main; timeout 120 git push -q origin HEAD:main
SH
bash -n ~/queue/0220-sub-batch.sh && ls ~/queue | grep sh
systemctl is-active ple-batchq ple-autostop
