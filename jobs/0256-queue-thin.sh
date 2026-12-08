# timeout: 120
cat > ~/queue/0025-thin-smoke.sh <<'SH'
#!/usr/bin/env bash
# PLE_THIN smoke: 10 light tasks, 40 min each, to catch breakage (crashes, empty brief, no draft by 25%, false gate firings)
log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
cd ~/ple && source ~/.local/bin/env
rm -rf ~/ple-thin; git clone -q -b main https://github.com/mohammedpithapur/ple-harness ~/ple-thin
EXTRA_ENV="PLE_THIN=1 PLE_REQBRIEF=1" MIN_INTERVAL=6 bash ~/ple-thin/dev/make_dev_entry.sh ~/ple-dev-thin z-ai/glm-5.3-flash pipeline 2400 >> ~/plan.log 2>&1
T=heat-rejection-life-cycle-cost,data-hall-mep-routing,cooling-water-flush-plan,mv-conveyance-study,lv-cable-sizing,division-26-specifications,data-center-site-model,seismic-diaphragm-shear,landscape-sheet-revision,frame-extension-method
log "thin smoke start code $(git -C ~/ple-thin log --oneline -1 | cut -c1-12)"
F=/home/ple/ple/runs/thinsmoke; rm -rf $F
uv run python eval/run.py ~/ple-dev-thin --env-file ~/secrets/local.env --trials 10 --out $F --tasks $T > ~/thinsmoke.log 2>&1
log "thin smoke graded"
SH
# round 2 becomes the thin loop at full time (strong baselines exist from s29a/sub10a)
sed -i 's|-b strong https://github.com/mohammedpithapur/ple-harness ~/ple-r2|-b main https://github.com/mohammedpithapur/ple-harness ~/ple-r2|; s|EXTRA_ENV="PLE_LEAN=1 $MEAS"|EXTRA_ENV="PLE_THIN=1 PLE_REQBRIEF=1"|' ~/queue/0030-r2-strong.sh
mv ~/queue/0030-r2-strong.sh ~/queue/0030-r2-thin.sh
grep -n "clone\|EXTRA_ENV" ~/queue/0030-r2-thin.sh; bash -n ~/queue/0025-thin-smoke.sh && ls ~/queue
