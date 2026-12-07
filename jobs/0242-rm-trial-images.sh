# timeout: 900
# Remove per-trial env images (<task>__<id>__env-main) and old plebench-serve images that no running container uses.
inuse=$(docker ps --format '{{.Image}}' | sort -u)
for img in $(docker images --format '{{.Repository}}:{{.Tag}}' | grep -E '__[a-z0-9]+__env-main:|^plebench-serve:'); do
  base=${img%:latest}; echo "$inuse" | grep -qx -e "$img" -e "$base" && { echo "keep (in use) $img"; continue; }
  docker rmi "$img" >/dev/null 2>&1 && echo "removed $img"
done | sort | uniq -c | sort -rn | head -40
docker image prune -f >/dev/null 2>&1; timeout 600 docker builder prune -f --filter until=1h 2>&1 | tail -1
df -h / | tail -1
# make the queue cleanup do this too after every item
grep -q "env-main" ~/batchq.sh || sed -i 's|^  docker image prune -f >/dev/null 2>&1$|  inuse=$(docker ps --format "{{.Image}}"); for img in $(docker images --format "{{.Repository}}:{{.Tag}}" \| grep -E "__[a-z0-9]+__env-main:\|^plebench-serve:"); do echo "$inuse" \| grep -qx -e "$img" -e "${img%:latest}" \|\| docker rmi "$img" >/dev/null 2>\&1; done\n  docker image prune -f >/dev/null 2>\&1|' ~/batchq.sh
bash -n ~/batchq.sh && grep -c "env-main" ~/batchq.sh && tmux kill-session -t batchq && tmux new-session -d -s batchq "bash ~/batchq.sh" && echo "batchq restarted"
