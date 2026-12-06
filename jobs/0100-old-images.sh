# timeout: 600
# Remove only images from FINISHED trials older than 24 h (per-trial env-main images, old harness serve images).
# Task base images (plebench-task-*) stay: the missing-10 run and the Dec 13 freeze runs need them.
docker images --filter "reference=*__env-main" --filter "until=24h" -q | sort -u | xargs -r docker rmi -f 2>&1 | grep -c Deleted
docker images --filter "reference=plebench-serve" --filter "until=24h" -q | sort -u | xargs -r docker rmi 2>&1 | grep -c Deleted
docker container prune -f 2>&1 | tail -1
df -h / | tail -1
