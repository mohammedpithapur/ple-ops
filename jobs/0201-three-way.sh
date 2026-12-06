# timeout: 300
cat > ~/chain_three.sh <<'SH'
#!/usr/bin/env bash
# Three-way comparison, GLM 5.3 Flash, 13 tasks (5 mech, 4 elec, 2 civil, 1 struct + 1 struct-free civil), 5 at a time per arm.
set -u; log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
cd ~/ple && source ~/.local/bin/env
M=z-ai/glm-5.3-flash
T=heat-rejection-life-cycle-cost,cooling-water-flush-plan,data-hall-mep-routing,fire-test-validation-memo,fire-solve-convergence,mv-conveyance-study,lv-cable-sizing,division-26-specifications,permission-to-operate-memo,frame-extension-method,foundation-strategy,wind-diaphragm-shear,seismic-diaphragm-shear
MEAS="PLE_REQBRIEF=1 PLE_SOLVE=1 PLE_RESERVE=1 PLE_SUPNOTE=1 PLE_CONVENTIONS=1 PLE_RUBRIC=1"
rm -rf ~/ple-3m ~/ple-3s; git clone -q https://github.com/mohammedpithapur/ple-harness ~/ple-3m; git clone -q -b strong https://github.com/mohammedpithapur/ple-harness ~/ple-3s
log "three-way code main $(git -C ~/ple-3m log --oneline -1 | cut -c1-12) strong $(git -C ~/ple-3s log --oneline -1 | cut -c1-12)"
arm() { N=$1; REPO=$2; MODE=$3; ENVS=$4
  EXTRA_ENV="$ENVS" MIN_INTERVAL=6 bash $REPO/dev/make_dev_entry.sh ~/ple-dev-3$N $M $MODE 10800 >> ~/plan.log 2>&1
  F=/home/ple/ple/runs/3$N; rm -rf $F; log "three-way $N start"
  uv run python eval/run.py ~/ple-dev-3$N --env-file ~/secrets/local.env --trials 5 --out $F --tasks $T > ~/3$N.log 2>&1
  log "three-way $N graded"; }
arm pipe ~/ple-3m pipeline "$MEAS" &
sleep 600; arm strong ~/ple-3s pipeline "PLE_LEAN=1 $MEAS" &
sleep 600; arm plain ~/ple-3m single "" &
wait; log "three-way done"
SH
chmod +x ~/chain_three.sh; bash -n ~/chain_three.sh && tmux new-session -d -s three "bash ~/chain_three.sh"; sleep 20; tmux ls | cut -c1-25; tail -2 ~/plan.log | cut -c1-120; df -h / | tail -1
