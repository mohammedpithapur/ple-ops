# timeout: 120
date -u; tail -8 ~/plan.log | cut -c1-110; tmux ls | cut -c1-25; uptime; df -h / | tail -1
echo "envs: $(docker ps --format '{{.Names}}' | grep -c env-main) nets: $(docker network ls -q | wc -l)"
docker ps --format '{{.Names}} {{.Status}}' | grep env-main | sed 's/__[^ ]*//' | sort | uniq -c
for r in lad-mistral lad-step5 lad-glm53 missing; do echo "$r: errors=$(cat /home/ple/ple/runs/$r/attempt*/harbor.log 2>/dev/null | grep -c -E 'EnvironmentStartTimeout|RuntimeError|fully subnetted') graded=$(ls /home/ple/ple/runs/$r/attempt*/jobs/*/*/verifier/reward.* 2>/dev/null | wc -l)"; done
