# timeout: 120
# Keep the VM busy while the user is away: after all29 -> kimi -> register repeats, run the 6-hour budget test
# (Stage-2 budget) on frame-extension-method, foundation-strategy, emergency-spillway-check (near-miss G tasks).
cat > ~/chain_6h.sh <<'SH'
#!/usr/bin/env bash
set -u
log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
cd ~/ple && source ~/.local/bin/env
git -C ~/ple-harness pull -q; log "six-hour code $(git -C ~/ple-harness log --oneline -1 | cut -c1-60)"
MIN_INTERVAL=6 bash ~/ple-harness/dev/make_dev_entry.sh ~/ple-dev-6h "" pipeline 21600 >> ~/plan.log 2>&1
F=/home/ple/ple/runs/six-hour; rm -rf $F; log "six-hour start"
uv run python eval/run.py ~/ple-dev-6h --env-file ~/secrets/local.env --trials 3 --out $F \
  --tasks frame-extension-method,foundation-strategy,emergency-spillway-check > ~/six-hour.log 2>&1
python3 ~/ple-harness/dev/report.py $F > ~/six-hour_report.txt 2>&1; log "six-hour graded"
SH
chmod +x ~/chain_6h.sh
grep -q chain_6h ~/chain_all29.sh || echo 'bash ~/chain_6h.sh' >> ~/chain_all29.sh
tail -4 ~/chain_all29.sh; date -u -d @$(cat ~/ple-ops/KEEP_AWAKE_UNTIL 2>/dev/null || echo 0) 2>/dev/null
