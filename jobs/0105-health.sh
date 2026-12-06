# timeout: 120
echo "env-main containers: $(docker ps --format '{{.Names}}' | grep -c env-main)"; docker ps --format '{{.Names}}' | grep env-main | sed 's/__.*//' | sort | uniq -c
free -g | sed -n 2p; uptime; df -h / | tail -1
for f in six-hour all29b kimi1; do echo "== $f"; tail -c 600 ~/$f.log 2>/dev/null | tr '\r' '\n' | grep -v '^\s*$' | tail -3 | cut -c1-160; done
grep -ahc "EnvironmentStartTimeout\|RuntimeError\|OOM\|Killed" /home/ple/ple/runs/{six-hour,all29b,kimi1}/attempt1/harbor.log 2>/dev/null
