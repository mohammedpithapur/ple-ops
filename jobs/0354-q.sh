# timeout: 60
tail -5 ~/plan.log; docker ps --format "{{.Names}}" | grep -c main
