# timeout: 120
# Vision A/B on drawing-heavy tasks, main code, after the lean A/B: PLE_VISION=1 vs 0, 6 tasks each, one wave each.
cat > ~/chain_vision.sh <<'SH'
#!/usr/bin/env bash
set -u
log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
cd ~/ple && source ~/.local/bin/env
git -C ~/ple-harness checkout -q main && git -C ~/ple-harness pull -q
T=data-hall-device-takeoff,landscape-sheet-revision,data-hall-mep-routing,wind-diaphragm-shear,frame-extension-method,roof-deck-design
for ARM in "vision1:PLE_VISION=1" "vision0:PLE_VISION=0"; do N=${ARM%%:*}; K=${ARM#*:}
  EXTRA_ENV="$K" MIN_INTERVAL=6 bash ~/ple-harness/dev/make_dev_entry.sh ~/ple-dev-$N "" pipeline 10800 >> ~/plan.log 2>&1
  F=/home/ple/ple/runs/$N; rm -rf $F; log "$N start ($(git -C ~/ple-harness log --oneline -1 | cut -c1-40))"
  uv run python eval/run.py ~/ple-dev-$N --env-file ~/secrets/local.env --trials 6 --tasks $T --out $F > ~/$N.log 2>&1
  python3 ~/ple-harness/dev/report.py $F > ~/${N}_report.txt 2>&1; log "$N graded"
done
SH
chmod +x ~/chain_vision.sh
grep -q chain_vision ~/chain_ab.sh || echo 'bash ~/chain_vision.sh' >> ~/chain_ab.sh
tail -2 ~/chain_ab.sh
