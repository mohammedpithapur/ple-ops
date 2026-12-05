# timeout: 120
tail -c 3000 ~/all29.log | tr '\r' '\n' | grep -v '^\s*$' | tail -14 | cut -c1-200
echo "--- built so far: $(grep -c "building .*image" ~/all29.log) build lines"
echo "--- docker build running: $(pgrep -fc 'buildx build')"; ps -eo etime,args | grep -m2 '[b]uildx build' | cut -c1-140
df -h / | tail -1; tail -3 ~/plan.log | cut -c1-120
