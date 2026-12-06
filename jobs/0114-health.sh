# timeout: 120
docker ps --format '{{.Names}}' | grep -c env-main; df -h / | tail -1; uptime
tail -c 300 ~/six-hour.log | tr '\r' '\n' | grep -v '^\s*$' | tail -2 | cut -c1-150
for r in all29 six-hour; do printf "%s timeouts=%s runtime=%s\n" $r "$(cat /home/ple/ple/runs/$r/attempt*/harbor.log 2>/dev/null | grep -c EnvironmentStartTimeout)" "$(cat /home/ple/ple/runs/$r/attempt*/harbor.log 2>/dev/null | grep -c RuntimeError)"; done
