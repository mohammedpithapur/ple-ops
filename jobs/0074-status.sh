# timeout: 120
tail -c 2000 ~/all29.log | tr '\r' '\n' | grep -v '^\s*$' | tail -5 | cut -c1-160
echo "build lines: $(grep -c 'building .*image' ~/all29.log)"; ps -eo etime,args | grep -m1 '[b]uildx build' | cut -c1-120
echo "task containers: $(docker ps --format '{{.Names}}' | grep -c env-main)"; df -h / | tail -1
