# timeout: 120
# Dec 20 submission artifacts: frozen config (plain start + end gate + stall recovery + IFC check), harness c254e4f,
# GLM-5.3-Flash, 3 h per task, 29 tasks in 3 daily batches (12/12/5), each started after the free quota resets.
mkdir -p ~/sub
TD=/home/ple/.cache/plebench/tasks/9ca4de831267dd81750f958c6c6c58df6407104b/tasks
ls $TD > ~/sub/tasks.txt; wc -l < ~/sub/tasks.txt
[ -f ~/sub/next ] || echo 0 > ~/sub/next
cat > ~/queue/0220-sub-batch.sh <<'SH'
#!/usr/bin/env bash
# one submission batch per boot; re-queues itself until all 3 batches are done
log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
cd ~/ple && source ~/.local/bin/env
i=$(cat ~/sub/next); [ "$i" -ge 3 ] && { log "sub: all batches done"; exit 0; }
if [ ! -d ~/ple-sub ]; then git clone -q https://github.com/mohammedpithapur/ple-harness ~/ple-sub && git -C ~/ple-sub checkout -q c254e4f
  EXTRA_ENV="PLE_THIN=1 PLE_PLAINSTART=1 PLE_REGFLOOD=0" MIN_INTERVAL=9 bash ~/ple-sub/dev/make_dev_entry.sh ~/ple-dev-sub z-ai/glm-5.3-flash pipeline 10800 >> ~/plan.log 2>&1; fi
set -a; . ~/secrets/local.env; set +a
for n in $(seq 1 36); do c=$(curl -s -o /dev/null -w '%{http_code}' https://integrate.api.nvidia.com/v1/chat/completions -H "Authorization: Bearer $NVIDIA_API_KEY" -H 'Content-Type: application/json' -d '{"model":"z-ai/glm-5.3-flash","messages":[{"role":"user","content":"ok"}],"max_tokens":5}')
  [ "$c" = 200 ] && break; [ $n = 36 ] && { log "sub batch $i: keys refused for 6 h"; cp ~/queue/done/0220-sub-batch.sh ~/queue/0221-sub-batch.sh 2>/dev/null; exit 0; }; sleep 600; done
T=$(sed -n "$((i*12+1)),$((i*12+12))p" ~/sub/tasks.txt | paste -sd, -); OUT=sub29b$i
log "sub batch $i start code $(git -C ~/ple-sub log --oneline -1 | cut -c1-12) tasks $(echo $T | tr ',' '\n' | wc -l)"
rm -rf /home/ple/ple/runs/$OUT
uv run python eval/run.py ~/ple-dev-sub --env-file ~/secrets/local.env --trials 12 --out /home/ple/ple/runs/$OUT --tasks $T > ~/$OUT.log 2>&1
n429=$(grep -rac "Error code: 429" /home/ple/ple/runs/$OUT 2>/dev/null | awk -F: '{s+=$2} END {print s+0}')
log "sub batch $i graded, 429s=$n429"; bash ~/evidence_pack.sh $OUT >> ~/plan.log 2>&1
cd ~/ple-ops && git add results/runs/$OUT && git commit -q -m "evidence $OUT" && timeout 120 git pull -q --rebase && timeout 120 git push -q origin HEAD:main
echo $((i+1)) > ~/sub/next
SH
bash -n ~/queue/0220-sub-batch.sh && ls ~/queue | grep sh
