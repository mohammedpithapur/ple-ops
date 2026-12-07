# timeout: 1200
df -h / | tail -1; docker system df 2>&1 | head -6
timeout 900 docker builder prune -f --filter until=2h 2>&1 | tail -1
docker image prune -f 2>&1 | tail -1
df -h / | tail -1
du -sh /home/ple/ple/runs/* 2>/dev/null | sort -h | tail -6; du -sh /var/lib/docker 2>/dev/null; du -sh ~/.cache 2>/dev/null
