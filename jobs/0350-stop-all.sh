# timeout: 120
docker ps --format "{{.Names}}" | head -20
docker ps -q | xargs -r docker stop -t 10 >/dev/null; docker ps | wc -l; systemctl is-active ple-batchq
