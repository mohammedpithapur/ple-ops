# timeout: 300
# Queue runner v3: after every item, save an evidence pack to the private ops repo; before clean-up, save leftover
# container logs. Run folders (~/ple/runs) are never deleted. No /tmp deletion.
mkdir -p ~/queue/leftover-logs
cat > ~/evidence_pack.sh <<'SH'
#!/usr/bin/env bash
# usage: evidence_pack.sh <run name under /home/ple/ple/runs>
R=$1; OUT=~/ple-ops/results/runs/$R; mkdir -p $OUT
for d in /home/ple/ple/runs/$R/attempt*/jobs/*/*__*/; do t=$(basename $d | sed 's/__.*//'); a=$(echo $d | grep -o 'attempt[0-9]*'); F=$OUT/$t.$a.txt
  { echo "## $R $a $t"
    for f in $d/verifier/*.json; do case "$f" in *truth*|*reference*) continue;; esac; [ -f "$f" ] && { echo "### $(basename $f)"; head -c 20000 "$f"; echo; }; done
    [ -f $d/verifier/test-stdout.txt ] && { echo "### test-stdout tail"; tail -c 3000 $d/verifier/test-stdout.txt; }
    l=$(ls $d/agent/*.txt 2>/dev/null | head -1)
    [ -n "$l" ] && { echo "### harness phases"; grep -h -o -E 'harness: \[[a-z]+\] [^"]{0,240}' $l | tail -120; echo "### final message"; grep -h -o '"result": "[^"]*' $l | tail -1 | cut -c1-4000; }
  } > $F 2>/dev/null
done
cd ~/ple-ops && git pull -q --rebase && git add results/runs/$R && git commit -qm "evidence pack $R" && git push -q && echo "evidence pack $R pushed"
SH
chmod +x ~/evidence_pack.sh
cat > ~/batchq.sh <<'SH'
#!/usr/bin/env bash
log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
cleanup() {
  for c in $(docker ps -aq --filter "name=__"); do docker logs --tail 400 $c > ~/queue/leftover-logs/$(date -u +%m%d%H%M)-$(docker inspect -f '{{.Name}}' $c | tr -d /).log 2>&1; done
  docker ps -aq --filter "name=__" | xargs -r docker rm -f >/dev/null 2>&1
  docker container prune -f >/dev/null 2>&1
  docker network prune -f >/dev/null 2>&1
  docker image prune -f >/dev/null 2>&1
  timeout 900 docker builder prune -f --filter until=6h >/dev/null 2>&1
  sync; sudo -n sh -c 'echo 3 > /proc/sys/vm/drop_caches' 2>/dev/null
  log "cleanup: disk $(df -h / | awk 'NR==2{print $5" used, "$4" free"}'), mem $(free -g | awk '/Mem:/{print $7" G available"}'), containers $(docker ps -q | wc -l), networks $(docker network ls -q | wc -l)"
  pct=$(df / | awk 'NR==2{gsub("%","",$5); print $5}')
  if [ "$pct" -ge 88 ]; then log "cleanup: disk ${pct}% still high, pruning unused images older than 48h"; docker image prune -af --filter until=48h >/dev/null 2>&1; fi
}
while true; do
  while pgrep -f "eval/run.py" >/dev/null; do sleep 60; done
  next=$(ls ~/queue/*.sh 2>/dev/null | sort | head -1)
  if [ -z "$next" ]; then sleep 120; continue; fi
  cleanup
  name=$(basename $next .sh); log "queue: start $name"; bash "$next" >> ~/queue/$name.log 2>&1
  log "queue: done $name exit $?"; mv "$next" ~/queue/done/
  run=$(grep -o -E 'runs/[A-Za-z0-9_-]+' ~/queue/done/$name.sh | head -1 | cut -d/ -f2)
  [ -n "$run" ] && bash ~/evidence_pack.sh $run >> ~/plan.log 2>&1
done
SH
chmod +x ~/batchq.sh; bash -n ~/batchq.sh && bash -n ~/evidence_pack.sh && tmux kill-session -t batchq 2>/dev/null; tmux new-session -d -s batchq "bash ~/batchq.sh"; sleep 2; tmux ls | cut -c1-30
# also pack the current all-29 run when it ends
cat > ~/pack_s29a_when_done.sh <<'SH'
while pgrep -f "eval/run.py /home/ple/ple-dev-s29" >/dev/null; do sleep 120; done; bash ~/evidence_pack.sh s29a >> ~/plan.log 2>&1
SH
tmux new-session -d -s packs29 "bash ~/pack_s29a_when_done.sh"; tmux ls | cut -c1-30
