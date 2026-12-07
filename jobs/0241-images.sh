# timeout: 200
docker images --format '{{.Repository}}:{{.Tag}} {{.Size}} {{.CreatedSince}}' | sort | cut -c1-110
echo "-- in use:"; docker ps --format '{{.Image}}' | sort -u
