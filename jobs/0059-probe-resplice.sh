# timeout: 300
# Probe arms ran fine; the splice crashed (openpyxl missing in system python). Redo splice + grade for all 3 arms in tmux.
cat > ~/resplice.sh <<'SH'
#!/usr/bin/env bash
set -u
log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
cd ~/ple && source ~/.local/bin/env
F=/home/ple/ple/runs/verify-gated-engineer-20261205-041408; TASKS=mv-conveyance-study,lv-cable-sizing,foundation-strategy
rm -f ~/probe_report.txt
for N in base kit scan; do
  P=/home/ple/ple/runs/probe-$N; O=/home/ple/probe-$N-entry; rm -rf $O
  uv run --no-project --with openpyxl python ~/ple-harness/dev/splice_register.py $P $F ~/ple-dev-full $O > ~/probe-$N-splice.txt 2>&1
  G=/home/ple/ple/runs/probe-$N-graded; rm -rf $G
  uv run python eval/run.py --artifacts $O --tasks $TASKS --env-file ~/secrets/local.env --out $G > ~/probe-$N-grade.log 2>&1
  { echo "##### $N"; tail -6 ~/probe-$N-splice.txt; python3 ~/ple-harness/dev/report.py $G 2>&1 | grep -E "score=";
    for T in $G/attempt1/jobs/*/*__*/; do [ -f $T/verifier/metrics.json ] && { echo "== $(basename $T)"; grep -o '"register_recall_hard": [0-9.]*\|"register_precision": [0-9.]*\|"precision": [0-9.]*\|"register_wrong_rows": [0-9]*\|"register_rows_filed": [0-9]*\|"rows_filed": [0-9]*\|"wrong_rows": [0-9]*\|"voided": [a-z]*\|"recall_hard": [0-9.]*\|"mean_p": [0-9.]*\|"combined_score": [0-9.]*' $T/verifier/metrics.json | tr '\n' ' '; echo; }; done; } >> ~/probe_report.txt
  log "probe $N re-graded"
done
SH
chmod +x ~/resplice.sh; tmux kill-session -t resplice 2>/dev/null; tmux new-session -d -s resplice "bash ~/resplice.sh"; sleep 2; tmux ls
