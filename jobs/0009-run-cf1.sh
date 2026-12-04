# timeout: 600
# Run cf1: contract-first code (a3e1626) on Super, the same 5 tasks, 2 h cap, 3 at a time, 12 s spacing.
set -x
git -C ~/ple-harness pull -q && git -C ~/ple-harness log --oneline -1
cd ~/ple-harness && ~/ple-harness/.venv/bin/python -m pytest -q tests 2>&1 | tail -2 || true
MIN_INTERVAL=12 bash ~/ple-harness/dev/make_dev_entry.sh ~/ple-dev-cf "" pipeline 7200
grep -E "PLE_BUDGET|MIN_INTERVAL|model_api" ~/ple-dev-cf/submission.yaml
tmux ls
docker network prune -f >/dev/null 2>&1; echo "networks: $(docker network ls -q | wc -l)"
tmux kill-session -t cf1 2>/dev/null
tmux new-session -d -s cf1 "cd ~/ple && source ~/.local/bin/env && uv run python eval/run.py ~/ple-dev-cf --env-file ~/secrets/local.env --trials 3 --tasks wind-diaphragm-shear,mv-conveyance-study,frame-extension-method,lv-cable-sizing,fire-test-validation-memo > ~/cf1.log 2>&1"
sleep 120; tail -5 ~/cf1.log | cut -c1-200
docker ps --format '{{.Names}} {{.RunningFor}}' | grep env-main
