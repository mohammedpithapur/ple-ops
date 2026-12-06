# timeout: 120
sed -i 's#^sleep 60; while .*; do sleep 120; done#sleep 60; while pgrep -f "eval/run.py /home/ple/ple-dev-kimi" >/dev/null; do sleep 120; done#' ~/chain_hygiene.sh ~/chain_ultra.sh
sed -n 3p ~/chain_hygiene.sh; sed -n 3p ~/chain_ultra.sh
for s in hygiene ultra; do tmux new-session -d -s $s "bash ~/chain_$s.sh"; done; sleep 70; tmux ls; tail -2 ~/plan.log | cut -c1-120
docker ps --format '{{.Names}}' | grep -c env-main; uptime
