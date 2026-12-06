# timeout: 300
# Real-pipeline check of main with PLE_REGFLOOD (bafa820+) on 3 register tasks, beside Kimi (CPU idle, load ~2, 27 GB RAM free).
grep -E "model|budget" ~/ple-dev-all29/submission.yaml | head -4
M=$(grep -oE "model_api: *\S+" ~/ple-dev-all29/submission.yaml | sed 's/model_api: *//; s#^openai-compatible/##')
cat > ~/chain_mainflood.sh <<SH
#!/usr/bin/env bash
set -u; log() { echo "\$(date -u +%FT%TZ) \$*" >> ~/plan.log; }
cd ~/ple && source ~/.local/bin/env
git -C ~/ple-flood pull -q; log "mainflood code \$(git -C ~/ple-flood log --oneline -1 | cut -c1-60)"
MIN_INTERVAL=6 bash ~/ple-flood/dev/make_dev_entry.sh ~/ple-dev-mainflood $M pipeline 10800 >> ~/plan.log 2>&1
F=/home/ple/ple/runs/mainflood; rm -rf \$F; log "mainflood start"
uv run python eval/run.py ~/ple-dev-mainflood --env-file ~/secrets/local.env --trials 3 --out \$F \
  --tasks frame-extension-method,foundation-strategy,wind-diaphragm-shear > ~/mainflood.log 2>&1
log "mainflood graded"
SH
chmod +x ~/chain_mainflood.sh; echo "model: $M"; tmux kill-session -t mainflood 2>/dev/null; tmux new-session -d -s mainflood "bash ~/chain_mainflood.sh"; sleep 90; tail -3 ~/plan.log | cut -c1-120; tail -c 300 ~/mainflood.log | tr '\r' '\n' | tail -2
