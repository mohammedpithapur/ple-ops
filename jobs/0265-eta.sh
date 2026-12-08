# timeout: 180
date -u; uptime
ls ~/queue/; systemctl is-active ple-batchq.service
for r in heavy4a r2a r2b; do d=/home/ple/ple/runs/$r; [ -d $d ] || { echo "$r: not started"; continue; }
 echo "== $r"; for t in $d/attempt*/jobs/*/*__*/; do n=$(basename $t); rw=$(cat $t/verifier/reward.txt 2>/dev/null); st=$(stat -c %y $t | cut -c1-16); echo "$n started $st reward=${rw:-pending}"; done; done
docker ps --format '{{.Names}} {{.RunningFor}}' | grep __ | head -20
