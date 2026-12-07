# timeout: 120
# Heavy MCP-app tasks (solar 4 CPU/12 GB, fill 8 GB, ...) never got a score: start timeouts / MCP healthcheck under load.
# Run them 2 at a time, alone on the VM, right after the 10-task round.
cat > ~/queue/0020-heavy6.sh <<'SH'
#!/usr/bin/env bash
log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
cd ~/ple && source ~/.local/bin/env
T=backfeed-energization-reply,engineers-estimate-check,fill-compaction-acceptance,permission-to-operate-memo,solar-supplemental-review,solar-witness-test-package
log "heavy6 start (2 at a time) code $(git -C ~/ple-sub log --oneline -1 | cut -c1-12)"
F=/home/ple/ple/runs/heavy6a; rm -rf $F
uv run python eval/run.py ~/ple-dev-sub --env-file ~/secrets/local.env --trials 2 --out $F --tasks $T > ~/heavy6a.log 2>&1
log "heavy6 graded"
SH
ls ~/queue
