# timeout: 600
# full1 restarted as 9 at once (user: 3 per key). Stops only full1's own containers.
R=$(grep -ao '/home/ple/ple/runs/[^ /]*' ~/full1.log | head -1); echo "old: $R"
tmux kill-session -t full1 2>/dev/null; sleep 3
for c in $(docker ps --format '{{.Names}}' | grep env-main); do docker rm -f "$c" >/dev/null && echo "stopped $c"; done
docker network prune -f >/dev/null 2>&1
tmux new-session -d -s full1 "cd ~/ple && source ~/.local/bin/env && uv run python eval/run.py ~/ple-dev-full --env-file ~/secrets/local.env --trials 9 --tasks data-hall-mep-routing,wind-diaphragm-shear,mv-conveyance-study,heat-rejection-life-cycle-cost,frame-extension-method,lv-cable-sizing,foundation-strategy,fire-test-validation-memo,emergency-spillway-check > ~/full1.log 2>&1"
sleep 180; grep -av '^ ' ~/full1.log | tail -2 | cut -c1-200
docker ps --format '{{.Names}}' | grep -c env-main
for c in $(docker ps --format '{{.Names}}' | grep env-main); do echo "== $c $(docker exec $c sh -c 'grep -cE "contract|skeleton" /tmp/ple_work/pipeline.log 2>/dev/null')"; done
uptime; free -g | head -2
