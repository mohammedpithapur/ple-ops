# timeout: 180
# Actual resource use during runs (for the right-sizing decision).
uptime; nproc; free -m | head -2; df -h / | tail -1
docker stats --no-stream --format '{{.Name}} cpu={{.CPUPerc}} mem={{.MemUsage}}' | grep -v '^$'
for i in 1 2 3 4 5 6; do sleep 10; cat /proc/loadavg; done
