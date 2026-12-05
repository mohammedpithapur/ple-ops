# timeout: 120
# Council #18 (voting) + #27 (noise): after Kimi, 3 identical register-only runs (current defaults) on 3 tasks.
# Gives single-run register precision/recall variance, and the raw registers for an offline majority-vote test.
cat > ~/chain_regrep.sh <<'SH'
#!/usr/bin/env bash
set -u
log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
cd ~/ple && source ~/.local/bin/env
TASKS=mv-conveyance-study,lv-cable-sizing,wind-diaphragm-shear
EXTRA_ENV="PLE_STOP_AFTER=register" MIN_INTERVAL=6 bash ~/ple-harness/dev/make_dev_entry.sh ~/ple-dev-regrep "" pipeline 10800 >> ~/plan.log 2>&1
for N in 1 2 3; do
  P=/home/ple/ple/runs/regrep-$N; rm -rf $P; log "regrep $N start"
  uv run python eval/run.py ~/ple-dev-regrep --env-file ~/secrets/local.env --trials 3 --tasks $TASKS --out $P > ~/regrep-$N.log 2>&1 &
done
wait; log "regrep runs done"
SH
chmod +x ~/chain_regrep.sh
grep -q chain_regrep ~/chain_all29.sh || echo 'bash ~/chain_regrep.sh' >> ~/chain_all29.sh
tail -3 ~/chain_all29.sh
