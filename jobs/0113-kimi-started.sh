# timeout: 60
tail -3 ~/plan.log | cut -c1-110; tail -c 400 ~/kimi1.log 2>/dev/null | tr '\r' '\n' | grep -v '^\s*$' | tail -3 | cut -c1-160; df -h / | tail -1
