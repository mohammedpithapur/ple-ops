# timeout: 300
# full2: all 9 tasks on the B (checks-first) + C (rollback) + helpers code, 6 at a time, started when full1 ends,
# running beside the 3-task probe chain (9 containers total, same load as full1). Compare per task with full1.
cat > ~/chain_full2.sh <<'SH'
#!/usr/bin/env bash
set -u
log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
while tmux has-session -t full1 2>/dev/null; do sleep 60; done
sleep 90  # let the probe chain build its entry first
cd ~/ple && source ~/.local/bin/env
git -C ~/ple-harness pull -q; log "full2 code $(git -C ~/ple-harness log --oneline -1 | cut -c1-60)"
MIN_INTERVAL=6 bash ~/ple-harness/dev/make_dev_entry.sh ~/ple-dev-full2 "" pipeline 10800 >> ~/plan.log 2>&1
F=/home/ple/ple/runs/full2; rm -rf $F; log "full2 start"
uv run python eval/run.py ~/ple-dev-full2 --env-file ~/secrets/local.env --trials 6 --out $F \
  --tasks data-hall-mep-routing,wind-diaphragm-shear,mv-conveyance-study,heat-rejection-life-cycle-cost,frame-extension-method,lv-cable-sizing,foundation-strategy,fire-test-validation-memo,emergency-spillway-check > ~/full2.log 2>&1
python3 ~/ple-harness/dev/report.py $F > ~/full2_report.txt 2>&1
for T in $F/attempt1/jobs/*/*__*/; do [ -f $T/verifier/metrics.json ] && { echo "== $(basename $T)"; grep -o '"register_[a-z_]*": [0-9.]*\|"hard_pass_rate": [0-9.]*\|"mean_p": [0-9.]*\|"combined_score": [0-9.]*\|"valid": [0-9.]*' $T/verifier/metrics.json | tr '\n' ' '; echo; }; done >> ~/full2_report.txt
log "full2 graded"
SH
chmod +x ~/chain_full2.sh
tmux kill-session -t chain2 2>/dev/null
tmux new-session -d -s chain2 "bash ~/chain_full2.sh"; sleep 2; tmux ls
