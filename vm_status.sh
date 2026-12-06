#!/usr/bin/env bash
# VM usage and an Azure cost estimate. The real credit balance is only in the Azure portal; this estimates burn.
# PRICE_PER_HOUR: E4ds_v4 pay-as-you-go list price, USD (adjust if your region differs).
PRICE_PER_HOUR=${PRICE_PER_HOUR:-0.29}
echo "== $(date -u +%FT%TZ)  host $(hostname)  $(nproc) vCPU"
echo "load (1/5/15 min): $(cut -d' ' -f1-3 /proc/loadavg)   = $(awk -v n=$(nproc) '{printf "%.0f%% of CPU", 100*$1/n}' /proc/loadavg)"
free -g | awk 'NR==2{printf "memory: %s GB used of %s GB, %s GB available\n",$3,$2,$7}'
df -h / | awk 'NR==2{printf "disk: %s used of %s (%s), %s free\n",$3,$2,$5,$4}'
echo "task containers: $(docker ps --format '{{.Names}}' | grep -c env-main)   all containers: $(docker ps -q | wc -l)"
docker stats --no-stream --format '{{.Name}} {{.CPUPerc}} {{.MemUsage}}' 2>/dev/null | grep env-main | sed 's/__.*env-main-1/ /' | head -14
echo "runs: $(tmux ls 2>/dev/null | cut -d: -f1 | tr '\n' ' ')"
up=$(awk '{print $1/3600}' /proc/uptime)
awk -v h=$up -v p=$PRICE_PER_HOUR 'BEGIN{printf "uptime this boot: %.1f h  ~ $%.2f at $%.2f/h; running 24 h a day costs ~ $%.2f/day\n",h,h*p,p,24*p}'
if [ -f ~/KEEP_AWAKE_UNTIL ] || [ -f ~/ple-ops/KEEP_AWAKE_UNTIL ]; then
  t=$(cat ~/ple-ops/KEEP_AWAKE_UNTIL 2>/dev/null || cat ~/KEEP_AWAKE_UNTIL)
  awk -v t=$t -v n=$(date +%s) -v p=$PRICE_PER_HOUR 'BEGIN{h=(t-n)/3600; if(h<0)h=0; printf "kept awake for %.1f more h  ~ $%.2f more\n",h,h*p}'
fi
echo "Azure credit balance: Azure portal > Subscriptions > Azure for Students > Cost analysis (or microsoftazuresponsorships.com)"
