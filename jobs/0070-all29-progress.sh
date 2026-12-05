# timeout: 120
tail -c 1500 ~/all29.log | tr '\r' '\n' | grep -v '^\s*$' | tail -8 | cut -c1-180
echo "containers: $(docker ps --format '{{.Names}}' | grep -c env-main)"
R=/home/ple/ple/runs/all29; ls $R/attempt1/jobs/*/ 2>/dev/null | grep -c __
for T in $R/attempt1/jobs/*/*__*/; do [ -f $T/verifier/reward.txt ] && echo "$(basename $T) $(cat $T/verifier/reward.txt)"; done 2>/dev/null | head -30
grep -h "phase\|FLAG" ~/ple-ops/status/live.md 2>/dev/null | head -20 | cut -c1-140
free -g | head -2; df -h / | tail -1; uptime
