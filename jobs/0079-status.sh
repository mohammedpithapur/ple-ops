# timeout: 120
tail -6 ~/plan.log | cut -c1-140; tmux ls
tail -c 1500 ~/all29.log | tr '\r' '\n' | grep -v '^\s*$' | tail -6 | cut -c1-170
echo "build lines: $(grep -c 'building .*image' ~/all29.log)  containers: $(docker ps --format '{{.Names}}' | grep -c env-main)"
R=/home/ple/ple/runs/all29; n=0; for T in $R/attempt1/jobs/*/*__*/; do [ -d $T ] && n=$((n+1)); done; echo "trial dirs: $n"
for T in $R/attempt1/jobs/*/*__*/; do r=$(cat $T/verifier/reward.txt 2>/dev/null); [ -n "$r" ] && echo "$(basename $T | cut -d_ -f1-1) $r"; done 2>/dev/null | head -30
grep -E "^### |phase" ~/ple-ops/status/live.md 2>/dev/null | head -24 | cut -c1-120
df -h / | tail -1; free -g | sed -n 2p
