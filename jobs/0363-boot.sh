# timeout: 60
tail -5 ~/plan.log | cut -c1-160
ls ~/queue | grep sh
docker ps --format "{{.Names}}" | grep -c main
