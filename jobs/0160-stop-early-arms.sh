# timeout: 300
# hygiene + ultra started at once (a stale "kimi1 graded" line from the 05:15 disk-full failure). 18 envs, load 11. Stop both; restart when Kimi's eval really exits.
for s in hygiene ultra; do tmux kill-session -t $s 2>/dev/null; done
sleep 5; pkill -f "ple-dev-hygiene" ; pkill -f "ple-dev-ultra"; sleep 20
for c in $(docker ps --format '{{.Names}}' | grep -E "__" ); do :; done
# remove the environments those two runs created (their trial names live in their run folders)
for R in hygiene ultra; do for t in $(ls /home/ple/ple/runs/$R/attempt1/jobs/*/ 2>/dev/null | grep __); do n=$(echo $t | tr 'A-Z' 'a-z'); docker ps -a --format '{{.Names}}' | grep "^${n}__" | xargs -r docker rm -f >/dev/null; done; done
echo "$(date -u +%FT%TZ) stopped hygiene + ultra (started early on a stale kimi1 line); requeued after Kimi's eval exits" >> ~/plan.log
for f in ~/chain_hygiene.sh ~/chain_ultra.sh; do sed -i 's#^until grep -q "kimi1 graded" ~/plan.log; do sleep 120; done#sleep 60; while pgrep -f "eval/run.py /home/ple/ple-dev-kimi" >/dev/null || pgrep -f "eval/run.py ~/ple-dev-kimi" >/dev/null || tmux has-session -t day2 2>/dev/null \&\& grep -q "^bash ~/chain_kimi.sh" /dev/null; do sleep 120; done#' $f; done
grep -n "pgrep\|until" ~/chain_hygiene.sh ~/chain_ultra.sh | cut -c1-160
pgrep -af "eval/run.py" | cut -c1-150
