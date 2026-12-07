# timeout: 300
# Queue runner v2: clean up before every item (only runs when no eval is running).
cat > ~/batchq.sh <<'SH'
#!/usr/bin/env bash
log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
cleanup() {
  # leftover task containers from finished runs (Harbor names them <task>__<id>); never the model proxy or judge
  docker ps -aq --filter "name=__" | xargs -r docker rm -f >/dev/null 2>&1
  docker container prune -f >/dev/null 2>&1
  docker network prune -f >/dev/null 2>&1
  docker image prune -f >/dev/null 2>&1                       # dangling only; task images stay cached
  timeout 900 docker builder prune -f --filter until=6h >/dev/null 2>&1
  find /tmp -maxdepth 1 -mmin +360 -user "$USER" -exec rm -rf {} + 2>/dev/null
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
  log "queue: start $(basename $next)"; bash "$next" >> ~/queue/$(basename $next .sh).log 2>&1
  log "queue: done $(basename $next) exit $?"; mv "$next" ~/queue/done/
done
SH
chmod +x ~/batchq.sh; bash -n ~/batchq.sh && tmux kill-session -t batchq 2>/dev/null; tmux new-session -d -s batchq "bash ~/batchq.sh"; sleep 3; tmux ls | cut -c1-30; ls ~/queue
