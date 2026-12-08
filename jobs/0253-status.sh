# timeout: 200
df -h / | tail -1; uptime; echo "containers $(docker ps -q | wc -l)"; tmux ls | cut -c1-30; ls ~/queue; tail -6 ~/plan.log | cut -c1-150
cat /home/ple/ple/runs/sub10a/attempt1/jobs/*/pre-application*/verifier/reward.txt 2>/dev/null
ls /home/ple/ple/runs/heavy6a/attempt1/jobs/*/ 2>/dev/null | head
grep -h -o -E "EnvironmentStartTimeout|Healthcheck failed after" ~/heavy6a.log 2>/dev/null | sort | uniq -c
