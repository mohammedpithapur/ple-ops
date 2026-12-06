# timeout: 120
# all29: 10 tasks never ran (6 environment-start timeouts, 2 compose failures, 2 images not built in 60 min) because the VM
# was overloaded (9 environments starting while images built). Re-run just those, 5 at a time, before the Kimi run.
cat > ~/chain_missing.sh <<'SH'
#!/usr/bin/env bash
set -u
log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
cd ~/ple && source ~/.local/bin/env
F=/home/ple/ple/runs/all29b; rm -rf $F; docker network prune -f >/dev/null 2>&1; log "all29b (missing 10) start"
uv run python eval/run.py ~/ple-dev-all29 --env-file ~/secrets/local.env --trials 5 --out $F \
  --tasks backfeed-energization-reply,emergency-spillway-check,engineers-estimate-check,footing-settlement-verification,permission-to-operate-memo,solar-witness-test-package,fire-solve-convergence,les-mesh-resolution,solar-supplemental-review,pre-application-capacity-response > ~/all29b.log 2>&1
log "all29b done"
SH
chmod +x ~/chain_missing.sh
grep -q chain_missing ~/chain_kimi.sh || sed -i '0,/^set -u/s//set -u\nbash ~\/chain_missing.sh/' ~/chain_kimi.sh
head -5 ~/chain_kimi.sh
