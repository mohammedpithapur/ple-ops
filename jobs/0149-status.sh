# timeout: 60
date -u; tail -4 ~/plan.log | cut -c1-110; tmux ls; df -h / | tail -1; uptime
tail -c 400 ~/kimi1.log | tr '\r' '\n' | grep -v '^\s*$' | tail -2 | cut -c1-160
tail -c 300 ~/six-hour.log | tr '\r' '\n' | grep -v '^\s*$' | tail -1 | cut -c1-160
ls /home/ple/ple/runs/kimi1/attempt1/jobs/*/ | grep __ | while read t; do f=/home/ple/ple/runs/kimi1/attempt1/jobs/dev/$t/verifier/reward.txt; g=/home/ple/ple/runs/kimi1/attempt1/jobs/dev/$t/verifier/reward.json; echo "$t $(cat $f $g 2>/dev/null | head -c 40)"; done
