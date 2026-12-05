# timeout: 300
# Replace the waiting chain: full1 -> grade -> probe arm "base" (PLE_KIT=0) -> probe arm "kit" (PLE_KIT=1), each spliced + graded.
tmux kill-session -t chain 2>/dev/null
cat > ~/chain_probe.sh <<'SH'
#!/usr/bin/env bash
set -u
log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
while tmux has-session -t full1 2>/dev/null; do sleep 60; done
log "full1 done"
F=/home/ple/ple/runs/verify-gated-engineer-20261205-041408
python3 ~/ple-harness/dev/report.py $F > ~/full1_report.txt 2>&1
for T in $F/attempt1/jobs/*/*__*/; do [ -f $T/verifier/metrics.json ] && { echo "== $(basename $T)"; grep -o '"register_[a-z_]*": [0-9.]*\|"hard_pass_rate": [0-9.]*\|"mean_p": [0-9.]*\|"combined_score": [0-9.]*\|"parse_ok": [a-z]*\|"valid": [0-9.]*' $T/verifier/metrics.json | tr '\n' ' '; echo; }; done >> ~/full1_report.txt
cd ~/ple && source ~/.local/bin/env
git -C ~/ple-harness pull -q; git -C ~/ple-harness log --oneline -1 >> ~/plan.log
TASKS=mv-conveyance-study,lv-cable-sizing,foundation-strategy
for ARM in "base:PLE_KIT=0 PLE_REGSCAN=0" "kit:PLE_KIT=1 PLE_REGSCAN=0" "scan:PLE_KIT=1 PLE_REGSCAN=1"; do
  N=${ARM%%:*}; K=${ARM#*:}
  EXTRA_ENV="PLE_STOP_AFTER=register $K" MIN_INTERVAL=6 bash ~/ple-harness/dev/make_dev_entry.sh ~/ple-dev-probe-$N "" pipeline 10800 >> ~/plan.log 2>&1
  docker network prune -f >/dev/null 2>&1
  P=/home/ple/ple/runs/probe-$N; rm -rf $P; log "probe $N start"
  uv run python eval/run.py ~/ple-dev-probe-$N --env-file ~/secrets/local.env --trials 3 --tasks $TASKS --out $P > ~/probe-$N.log 2>&1
  O=/home/ple/probe-$N-entry; rm -rf $O
  python3 ~/ple-harness/dev/splice_register.py $P $F ~/ple-dev-full $O > ~/probe-$N-splice.txt 2>&1
  G=/home/ple/ple/runs/probe-$N-graded; rm -rf $G
  uv run python eval/run.py --artifacts $O --tasks $TASKS --env-file ~/secrets/local.env --out $G > ~/probe-$N-grade.log 2>&1
  { echo "##### $N"; cat ~/probe-$N-splice.txt; python3 ~/ple-harness/dev/report.py $G 2>&1 | grep -E "score="; 
    for T in $G/attempt1/jobs/*/*__*/; do [ -f $T/verifier/metrics.json ] && { echo "== $(basename $T)"; grep -o '"register_[a-z_]*": [0-9.]*\|"hard_pass_rate": [0-9.]*\|"mean_p": [0-9.]*\|"combined_score": [0-9.]*' $T/verifier/metrics.json | tr '\n' ' '; echo; }; done; } >> ~/probe_report.txt
  log "probe $N graded"
done
SH
chmod +x ~/chain_probe.sh; rm -f ~/probe_report.txt
tmux new-session -d -s chain "bash ~/chain_probe.sh"; sleep 2; tmux ls; tail -3 ~/plan.log
