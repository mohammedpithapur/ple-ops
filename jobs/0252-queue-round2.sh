# timeout: 120
# heavy6: rebuild the dev entry from strong HEAD (scan fix) before running
cat > ~/queue/0020-heavy6.sh <<'SH'
#!/usr/bin/env bash
log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
cd ~/ple && source ~/.local/bin/env
MEAS="PLE_REQBRIEF=1 PLE_SOLVE=1 PLE_RESERVE=1 PLE_SUPNOTE=1 PLE_CONVENTIONS=1 PLE_RUBRIC=1"
rm -rf ~/ple-h6; git clone -q -b strong https://github.com/mohammedpithapur/ple-harness ~/ple-h6
EXTRA_ENV="PLE_LEAN=1 $MEAS" MIN_INTERVAL=6 bash ~/ple-h6/dev/make_dev_entry.sh ~/ple-dev-h6 z-ai/glm-5.3-flash pipeline 10800 >> ~/plan.log 2>&1
T=backfeed-energization-reply,engineers-estimate-check,fill-compaction-acceptance,permission-to-operate-memo,solar-supplemental-review,solar-witness-test-package
log "heavy6 start (2 at a time) code $(git -C ~/ple-h6 log --oneline -1 | cut -c1-12)"
F=/home/ple/ple/runs/heavy6a; rm -rf $F
uv run python eval/run.py ~/ple-dev-h6 --env-file ~/secrets/local.env --trials 2 --out $F --tasks $T > ~/heavy6a.log 2>&1
log "heavy6 graded"
SH
# round 2: 12 tasks in two staggered waves of 6 (8 fixed + 4 rotating), strong HEAD
cat > ~/queue/0030-r2-strong.sh <<'SH'
#!/usr/bin/env bash
log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
cd ~/ple && source ~/.local/bin/env
MEAS="PLE_REQBRIEF=1 PLE_SOLVE=1 PLE_RESERVE=1 PLE_SUPNOTE=1 PLE_CONVENTIONS=1 PLE_RUBRIC=1"
rm -rf ~/ple-r2; git clone -q -b strong https://github.com/mohammedpithapur/ple-harness ~/ple-r2
EXTRA_ENV="PLE_LEAN=1 $MEAS" MIN_INTERVAL=6 bash ~/ple-r2/dev/make_dev_entry.sh ~/ple-dev-r2 z-ai/glm-5.3-flash pipeline 10800 >> ~/plan.log 2>&1
W1=heat-rejection-life-cycle-cost,data-hall-mep-routing,mv-conveyance-study,lv-cable-sizing,les-mesh-resolution,foundation-strategy
W2=data-center-site-model,seismic-diaphragm-shear,division-26-specifications,pre-application-capacity-response,data-hall-device-takeoff,wind-diaphragm-shear
log "r2 start code $(git -C ~/ple-r2 log --oneline -1 | cut -c1-12)"
rm -rf /home/ple/ple/runs/r2a /home/ple/ple/runs/r2b
uv run python eval/run.py ~/ple-dev-r2 --env-file ~/secrets/local.env --trials 6 --out /home/ple/ple/runs/r2a --tasks $W1 > ~/r2a.log 2>&1 &
sleep 900
uv run python eval/run.py ~/ple-dev-r2 --env-file ~/secrets/local.env --trials 6 --out /home/ple/ple/runs/r2b --tasks $W2 > ~/r2b.log 2>&1 &
wait; log "r2 graded"
SH
# evidence packs for both waves: batchq packs the first runs/<x> it finds; add the second explicitly
sed -i 's|^wait; log "r2 graded"$|wait; log "r2 graded"; bash ~/evidence_pack.sh r2b >> ~/plan.log 2>\&1|' ~/queue/0030-r2-strong.sh
bash -n ~/queue/0020-heavy6.sh && bash -n ~/queue/0030-r2-strong.sh && ls ~/queue
