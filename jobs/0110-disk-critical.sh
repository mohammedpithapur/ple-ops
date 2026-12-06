# timeout: 600
# Disk 99% (3.6 GB): the all29 attempt-3 retry is building 8 huge environment images that cannot fit.
# Stop that retry only (six-hour keeps running), then free what its partial builds left.
pkill -f "eval/run.py /home/ple/ple-dev-all29" ; sleep 20
pkill -f "buildx bake" -P 1 2>/dev/null; sleep 5
echo "six-hour still running: $(pgrep -fc 'ple-dev-6h')"
docker builder prune -f 2>&1 | tail -1
docker image prune -f 2>&1 | tail -1
df -h / | tail -1
docker ps --format '{{.Names}}' | grep env-main | sed 's/__.*//'
