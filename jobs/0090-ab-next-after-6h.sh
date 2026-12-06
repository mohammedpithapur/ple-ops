# timeout: 180
# A/B on branch 'next' (user: do not touch main): full pipeline (with register completion + IFC/script checks)
# vs lean (PLE_LEAN=1), same 9 known tasks, one wave each, queued after the six-hour test.
[ -d ~/ple-harness-next ] || git clone -q ~/ple-harness ~/ple-harness-next
git -C ~/ple-harness-next fetch -q origin next && git -C ~/ple-harness-next checkout -q -B next origin/next && git -C ~/ple-harness-next log --oneline -1
cat > ~/chain_ab.sh <<'SH'
#!/usr/bin/env bash
set -u
log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
cd ~/ple && source ~/.local/bin/env
git -C ~/ple-harness-next fetch -q origin next && git -C ~/ple-harness-next checkout -q -B next origin/next
T=data-hall-mep-routing,wind-diaphragm-shear,mv-conveyance-study,heat-rejection-life-cycle-cost,frame-extension-method,lv-cable-sizing,foundation-strategy,fire-test-validation-memo,emergency-spillway-check
for ARM in "nextfull:PLE_LEAN=0" "nextlean:PLE_LEAN=1"; do N=${ARM%%:*}; K=${ARM#*:}
  EXTRA_ENV="$K" MIN_INTERVAL=6 bash ~/ple-harness-next/dev/make_dev_entry.sh ~/ple-dev-$N "" pipeline 10800 >> ~/plan.log 2>&1
  F=/home/ple/ple/runs/$N; rm -rf $F; log "$N start ($(git -C ~/ple-harness-next log --oneline -1 | cut -c1-40))"
  uv run python eval/run.py ~/ple-dev-$N --env-file ~/secrets/local.env --trials 9 --tasks $T --out $F > ~/$N.log 2>&1
  python3 ~/ple-harness/dev/report.py $F > ~/${N}_report.txt 2>&1; log "$N graded"
done
SH
chmod +x ~/chain_ab.sh
grep -q chain_ab ~/chain_6h.sh || echo 'bash ~/chain_ab.sh' >> ~/chain_6h.sh
tail -2 ~/chain_6h.sh
