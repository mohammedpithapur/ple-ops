# timeout: 180
# Never prints keys: counts only. Then tonight's run status and memory.
echo "pool keys: $(grep '^MODEL_API_KEY=' ~/secrets/local.env | cut -d= -f2- | tr ',' '\n' | grep -c .)"
echo "stored nvidia keys: $(grep -c '^NVIDIA_API_KEY' ~/secrets/local.env)"
echo "judge key set: $(grep -c '^JUDGE_API_KEY=.\+' ~/secrets/local.env)"
tmux ls; tail -5 ~/plan.log | cut -c1-140
grep -E "score=|mean=" ~/full2_report.txt 2>/dev/null | cut -c1-150
echo "containers: $(docker ps --format '{{.Names}}' | grep -c env-main)"; free -g | head -2; uptime
docker stats --no-stream --format '{{.Name}} {{.MemUsage}} {{.CPUPerc}}' 2>/dev/null | grep env-main | head -12
