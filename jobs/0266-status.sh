# timeout: 180
date -u; uptime; df -h / | tail -1
ls ~/queue/; systemctl is-active ple-batchq.service
for r in heavy4a r2a r2b; do echo "== $r"; d=/home/ple/ple/runs/$r; [ -d $d ] || { echo none; continue; }
 for t in $(ls -d $d/attempt*/jobs/*/*__* 2>/dev/null); do echo "$(basename $t) start=$(stat -c %y $t|cut -c12-16) reward=$(cat $t/verifier/reward.txt 2>/dev/null || echo -)"; done; done
docker ps --format '{{.Names}} {{.RunningFor}}' | grep __ | head -20
tail -5 ~/queue.log 2>/dev/null
