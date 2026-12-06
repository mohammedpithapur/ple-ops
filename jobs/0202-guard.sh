# timeout: 300
date -u; df -h / | tail -1; uptime; echo "envs $(docker ps --format '{{.Names}}' | grep -c env-main) nets $(docker network ls -q | wc -l)"; tmux ls | cut -c1-20
for r in 3pipe 3strong 3plain missing; do echo "$r: errors=$(cat /home/ple/ple/runs/$r/attempt*/harbor.log 2>/dev/null | grep -c -E 'EnvironmentStartTimeout|RuntimeError|fully subnetted|No space') graded=$(ls /home/ple/ple/runs/$r/attempt*/jobs/*/*/verifier/reward.txt /home/ple/ple/runs/$r/attempt*/jobs/*/*/verifier/reward.json 2>/dev/null | wc -l)"; done
U=$(df --output=pcent / | tail -1 | tr -dc 0-9)
if [ "$U" -gt 88 ]; then docker builder prune --filter until=2h -f 2>&1 | tail -1; docker image prune -f 2>&1 | tail -1; df -h / | tail -1; fi
