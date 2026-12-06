# timeout: 60
P=$(pgrep -f "bash ~/chain_all29.sh|bash /home/ple/chain_all29.sh" | head -1); echo "chain pid $P"
ps -o pid,etime,args --ppid $P 2>/dev/null | cut -c1-160
for c in $(pgrep -P $P); do ps -o pid,etime,args --ppid $c | cut -c1-160; done
ls -la /home/ple/ple/runs/all29/ | tail -4; tail -c 400 ~/all29.log | tr '\r' '\n' | tail -3
