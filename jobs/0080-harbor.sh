# timeout: 120
H=/home/ple/ple/runs/all29/attempt1/harbor.log; tail -c 3000 $H | tr '\r' '\n' | grep -v '^\s*$' | tail -15 | cut -c1-200
grep -ciE "error|exception|traceback" $H; grep -iE "error|exception" $H | tail -5 | cut -c1-200
docker ps --format '{{.Names}} {{.Status}}' | head; uptime
