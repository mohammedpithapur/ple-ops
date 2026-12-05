# timeout: 900
# Disk 86% and falling ~2-3 GB per new task image. Trim unused build cache down to 30 GB (active build layers kept;
# task images kept, the run needs them).
docker builder prune -f --keep-storage 30gb 2>&1 | tail -1
df -h / | tail -1
grep -c "building .*image" ~/all29.log; grep -o "building [a-z0-9-]*'s image" ~/all29.log | tail -3
