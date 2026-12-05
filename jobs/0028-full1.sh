# timeout: 600
# full1: all 9 dev tasks on the fixed code (all switches default), 3 builder keys, 6 at a time, 3 h cap.
echo "builder keys: $(grep '^MODEL_API_KEY=' ~/secrets/local.env | cut -d= -f2- | tr ',' '\n' | grep -c .)"
echo "judge model: $(grep '^JUDGE_MODEL=' ~/secrets/local.env | cut -d= -f2-)"
nproc; free -g | head -2
git -C ~/ple-harness pull -q; git -C ~/ple-harness log --oneline -1
systemctl is-active ple-watch ple-ops
docker network prune -f >/dev/null 2>&1
MIN_INTERVAL=6 bash ~/ple-harness/dev/make_dev_entry.sh ~/ple-dev-full "" pipeline 10800
tmux kill-session -t full1 2>/dev/null
tmux new-session -d -s full1 "cd ~/ple && source ~/.local/bin/env && uv run python eval/run.py ~/ple-dev-full --env-file ~/secrets/local.env --trials 6 --tasks data-hall-mep-routing,wind-diaphragm-shear,mv-conveyance-study,heat-rejection-life-cycle-cost,frame-extension-method,lv-cable-sizing,foundation-strategy,fire-test-validation-memo,emergency-spillway-check > ~/full1.log 2>&1"
sleep 150; grep -av '^ ' ~/full1.log | tail -3 | cut -c1-200
docker ps --format '{{.Names}} {{.RunningFor}}' | grep env-main
for c in $(docker ps --format '{{.Names}}' | grep env-main); do echo "== $c"; docker exec $c sh -c 'grep -E "contract|skeleton" /tmp/ple_work/pipeline.log 2>/dev/null | cut -c1-160'; done
