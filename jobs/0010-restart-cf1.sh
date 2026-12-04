# timeout: 600
# Restart cf1 on the fixed code; stop ONLY cf1's own containers (old runs keep going).
set -x
CF=$(grep -o '/home/ple/ple/runs/[^ /]*' ~/cf1.log | head -1); echo "old cf1 run: $CF"
IDS=$(ls -d $CF/attempt1/jobs/*/*__* 2>/dev/null | xargs -n1 basename | sed 's/.*__//')
echo "cf1 trial ids: $IDS"
tmux kill-session -t cf1 2>/dev/null; sleep 3
for c in $(docker ps --format '{{.Names}}' | grep env-main); do
  for id in $IDS; do case "$c" in *__${id}__*|*__${id}-*|*${id}*) echo "stop $c"; docker rm -f "$c" >/dev/null;; esac; done
done
docker network prune -f >/dev/null 2>&1
git -C ~/ple-harness pull -q && git -C ~/ple-harness log --oneline -1
MIN_INTERVAL=12 bash ~/ple-harness/dev/make_dev_entry.sh ~/ple-dev-cf "" pipeline 7200
tmux new-session -d -s cf1 "cd ~/ple && source ~/.local/bin/env && uv run python eval/run.py ~/ple-dev-cf --env-file ~/secrets/local.env --trials 3 --tasks wind-diaphragm-shear,mv-conveyance-study,frame-extension-method,lv-cable-sizing,fire-test-validation-memo > ~/cf1.log 2>&1"
sleep 150; tail -3 ~/cf1.log | cut -c1-200
docker ps --format '{{.Names}} {{.RunningFor}}' | grep env-main
for c in $(docker ps --format '{{.Names}}' | grep env-main); do echo "== $c"; docker exec $c sh -c 'grep -E "contract|skeleton" /tmp/ple_work/pipeline.log 2>/dev/null | cut -c1-300'; done
