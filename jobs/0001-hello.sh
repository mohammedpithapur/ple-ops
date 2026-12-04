# timeout: 120
# first contact: what is running and which code each copy has
date -u; uptime
echo "--- tmux"; tmux ls 2>&1
echo "--- task containers"; docker ps --format '{{.Names}}  {{.RunningFor}}' | grep env-main
echo "--- harness repo"; git -C ~/ple-harness log --oneline -1
for d in ~/ple-dev ~/ple-dev-strong; do echo "$d: $(grep -E '^(model_api|  PLE_BUDGET_SEC|  MODEL_MIN)' $d/submission.yaml | tr '\n' ' ')"; done
echo "--- judge"; grep '^JUDGE_MODEL' ~/secrets/local.env
echo "--- docker networks: $(docker network ls -q | wc -l)"
