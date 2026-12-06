# timeout: 900
# Disk 96% (11 GB free) with 3 runs starting environments. Free space without touching task images or run outputs:
# unused build cache and dangling images only; then show the biggest users.
docker system df | head -6
docker builder prune -af 2>&1 | tail -1
docker image prune -f 2>&1 | tail -1
df -h / | tail -1
du -sh /home/ple/ple/runs/* 2>/dev/null | sort -h | tail -6
du -sh ~/.cache/* 2>/dev/null | sort -h | tail -4
