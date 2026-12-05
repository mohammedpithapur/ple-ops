# timeout: 120
tail -c 2500 ~/all29.log | tr '\r' '\n' | grep -v '^\s*$' | tail -25 | cut -c1-200
ls /home/ple/ple/runs/all29/attempt1/jobs/*/ 2>/dev/null | head -40 | tr '\n' ' '; echo
docker ps --format '{{.Names}} {{.Status}}' | head -15; uptime; ps aux --sort=-%cpu | head -6 | cut -c1-160
