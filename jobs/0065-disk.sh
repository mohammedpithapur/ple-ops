# timeout: 60
df -h / /var/lib/docker 2>/dev/null | sort -u; docker system df 2>/dev/null | head -6
