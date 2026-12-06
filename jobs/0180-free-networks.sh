# timeout: 300
pkill -f "eval/run.py /home/ple/ple-dev-regrep"; pkill -f "ple-dev-regrep"; sleep 30
for t in $(ls /home/ple/ple/runs/regrep*/attempt*/jobs/*/ 2>/dev/null | grep __ | tr 'A-Z' 'a-z'); do docker ps -a --format '{{.Names}}' | grep "^${t}__" | xargs -r docker rm -f >/dev/null; done
docker network prune -f >/dev/null 2>&1; echo "networks now: $(docker network ls -q | wc -l)"; docker ps --format '{{.Names}}' | grep env-main | sed 's/__.*//' | sort | uniq -c
echo "$(date -u +%FT%TZ) regrep stopped (obsolete after REGFLOOD; Docker networks exhausted: ultra + ultrastrong failed at network create)" >> ~/plan.log
sed -i 's#until \[ $(docker ps --format .{{.Names}}. | grep -c env-main) -le 6 \]; do sleep 120; done#sleep 5#' ~/chain_ultra2.sh; sed -n 3p ~/chain_ultra2.sh
cat > ~/chain_ultrastrong2.sh <<'SH'
#!/usr/bin/env bash
set -u; log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
while tmux has-session -t hygiene 2>/dev/null; do sleep 120; done
cd ~/ple && source ~/.local/bin/env; docker network prune -f >/dev/null 2>&1
F=/home/ple/ple/runs/ultrastrong; rm -rf $F; log "ultrastrong (rerun) start, code $(git -C ~/ple-str log --oneline -1 | cut -c1-40)"
uv run python eval/run.py ~/ple-dev-ultrastrong --env-file ~/secrets/local.env --trials 3 --out $F \
  --tasks frame-extension-method,foundation-strategy,wind-diaphragm-shear > ~/ultrastrong.log 2>&1
log "ultrastrong graded (rerun)"
SH
chmod +x ~/chain_ultrastrong2.sh; tmux new-session -d -s ultrastrong2 "bash ~/chain_ultrastrong2.sh"
sed -i 's#|| tmux has-session -t ultrastrong 2>/dev/null; do#|| tmux has-session -t ultrastrong 2>/dev/null || tmux has-session -t ultra2 2>/dev/null || tmux has-session -t ultrastrong2 2>/dev/null; do#' ~/chain_day2.sh
sleep 120; tail -3 ~/plan.log | cut -c1-120; tmux ls | cut -c1-25; docker ps --format '{{.Names}}' | grep -c env-main; uptime
