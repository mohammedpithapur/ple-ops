# timeout: 300
grep -h -o -E "(EnvironmentStartTimeout|RuntimeError)[^\"]{0,100}" /home/ple/ple/runs/missing/attempt*/harbor.log | sort | uniq -c | head -4
tmux kill-session -t missing 2>/dev/null; pkill -f "ple-dev-missing"; sleep 20
for t in $(ls /home/ple/ple/runs/missing/attempt*/jobs/*/ 2>/dev/null | grep __ | tr 'A-Z' 'a-z'); do docker ps -a --format '{{.Names}}' | grep "^${t}__" | xargs -r docker rm -f >/dev/null; done
docker network prune -f >/dev/null 2>&1
echo "$(date -u +%FT%TZ) missing run stopped (load 26, 7 start errors, pre-rollback-fix code df83b9d; rerun later with GLM + df4969e)" >> ~/plan.log
sleep 60; uptime; df -h / | tail -1; echo "envs $(docker ps --format '{{.Names}}' | grep -c env-main)"
ls /home/ple/ple/runs/missing/attempt*/jobs/*/*/verifier/reward.txt 2>/dev/null | sed 's#.*/jobs/[^/]*/##; s#__.*##' | while read t; do echo "graded: $t $(cat /home/ple/ple/runs/missing/attempt*/jobs/*/$t*/verifier/reward.txt | head -1)"; done
