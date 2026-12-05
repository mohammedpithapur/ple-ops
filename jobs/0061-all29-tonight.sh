# timeout: 300
# Tonight: all 29 dev tasks (Nemotron, latest code incl. register precision fix, B, C, helpers, soft watchdog, margin flag),
# 9 at a time, 3 h cap, starting when full2 ends; then the Kimi 9-task run. Replaces chain3 (Kimi only).
date -u -d "+22 hours" +%s > ~/KEEP_AWAKE_UNTIL 2>/dev/null || true
cat > ~/chain_all29.sh <<'SH'
#!/usr/bin/env bash
set -u
log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
while tmux has-session -t chain2 2>/dev/null; do sleep 60; done
cd ~/ple && source ~/.local/bin/env
git -C ~/ple-harness pull -q; log "all29 code $(git -C ~/ple-harness log --oneline -1 | cut -c1-60)"
MIN_INTERVAL=6 bash ~/ple-harness/dev/make_dev_entry.sh ~/ple-dev-all29 "" pipeline 10800 >> ~/plan.log 2>&1
F=/home/ple/ple/runs/all29; rm -rf $F; docker network prune -f >/dev/null 2>&1; log "all29 start"
uv run python eval/run.py ~/ple-dev-all29 --env-file ~/secrets/local.env --trials 9 --out $F > ~/all29.log 2>&1
python3 ~/ple-harness/dev/report.py $F > ~/all29_report.txt 2>&1
for T in $F/attempt1/jobs/*/*__*/; do [ -f $T/verifier/metrics.json ] && { echo "== $(basename $T)"; grep -o '"recall_hard": [0-9.]*\|"precision": [0-9.]*\|"voided": [a-z]*\|"hard_pass_rate": [0-9.]*\|"mean_p": [0-9.]*\|"combined_score": [0-9.]*\|"valid": [0-9.]*' $T/verifier/metrics.json | tr '\n' ' '; echo; }; done >> ~/all29_report.txt
grep -ah "watchdog:" $F/attempt1/jobs/*/*/agent/*.log 2>/dev/null | wc -l >> ~/all29_report.txt
log "all29 graded"
bash ~/chain_kimi.sh
SH
chmod +x ~/chain_all29.sh
tmux kill-session -t chain3 2>/dev/null
tmux new-session -d -s chain3 "bash ~/chain_all29.sh"; sleep 2; tmux ls
grep -c "" ~/chain_kimi.sh; grep -n "while tmux" ~/chain_kimi.sh
