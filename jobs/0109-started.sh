# timeout: 60
echo "env-main containers:"; docker ps --format '{{.Names}} {{.Status}}' | grep env-main | sed 's/__[a-zA-Z0-9]*__env-main-1/ /'
echo "image builds running: $(pgrep -fc 'buildx bake')"
tail -c 500 ~/all29.log | tr '\r' '\n' | grep -v '^\s*$' | tail -2 | cut -c1-200
df -h / | tail -1; uptime
