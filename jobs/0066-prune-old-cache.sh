# timeout: 900
# Disk 79% (54G free) while all29 builds ~20 new task images. Free old, unused build cache only (older than 12 h);
# running builds keep theirs. Images are kept.
docker builder prune -f --filter until=12h 2>&1 | tail -2
df -h / | tail -1; docker system df | head -6
