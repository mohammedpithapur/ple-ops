#!/usr/bin/env bash
# ple-ops runner (on the VM): runs each new jobs/*.sh once, in name order, and
# pushes its output to results/<name>.log plus results/<name>.done. A job may set
#   # timeout: <seconds>      (default 900)
# Long work belongs in tmux sessions the job starts and leaves running.
# Every 10 minutes it pushes status/heartbeat.txt.
cd "$HOME/ple-ops" || exit 1
export GIT_SSH_COMMAND="ssh -i $HOME/.ssh/ple_ops -o StrictHostKeyChecking=accept-new"
git config user.name "ple-vm"; git config user.email "ple-vm@localhost"
push() {
  timeout 120 git push -q origin HEAD:main 2>>"$HOME/ple-ops-runner.err" \
    || { timeout 120 git pull -q --rebase origin main 2>>"$HOME/ple-ops-runner.err" && timeout 120 git push -q origin HEAD:main 2>>"$HOME/ple-ops-runner.err"; }
}
last_beat=0
while true; do
  # Dec 10: the runner hung (no heartbeat after 09:17Z) with git calls that had no time limit
  timeout 120 git pull -q --rebase origin main 2>>"$HOME/ple-ops-runner.err" || git rebase --abort 2>/dev/null
  for j in $(ls jobs/*.sh 2>/dev/null | sort); do
    n=$(basename "$j" .sh)
    [ -e "results/$n.done" ] && continue
    t=$(grep -m1 -oE '^# timeout: [0-9]+' "$j" | grep -oE '[0-9]+$'); t=${t:-900}
    start=$(date -u +%FT%TZ)
    echo "running since $start" > "results/$n.running"
    (cd "$HOME" && timeout "$t" bash "$HOME/ple-ops/$j") > "results/$n.log" 2>&1
    code=$?
    rm -f "results/$n.running"
    tail -c 300000 "results/$n.log" > "results/$n.tmp" && mv "results/$n.tmp" "results/$n.log"
    echo "exit=$code start=$start end=$(date -u +%FT%TZ)" > "results/$n.done"
    git add "results/$n.log" "results/$n.done"
    git commit -q -m "result $n (exit $code)" && push
  done
  now=$(date +%s)
  if [ $((now - last_beat)) -ge 600 ]; then
    { date -u +%FT%TZ; uptime; echo "--- tmux"; tmux ls 2>&1; echo "--- task containers: $(docker ps --format '{{.Names}}' | grep -c env-main)";
      echo "--- keep awake until: $(cat KEEP_AWAKE_UNTIL 2>/dev/null || echo none)"; free -g | head -2; df -h / | tail -1; } > status/heartbeat.txt 2>&1
    git add status/heartbeat.txt && git commit -q -m "heartbeat" && push
    last_beat=$now
  fi
  sleep 30
done
