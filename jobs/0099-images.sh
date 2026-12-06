# timeout: 120
df -h / | tail -1
docker images --format '{{.Repository}}:{{.Tag}} {{.Size}} {{.CreatedSince}}' | sort | head -45
