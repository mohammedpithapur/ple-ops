# timeout: 180
tail -6 ~/plan.log
for c in $(docker ps --format '{{.Names}}' | grep main); do echo "== $c"; docker exec $c sh -c 'grep -h "spec:\|work: start" /tmp/ple_work/pipeline.log 2>/dev/null' | cut -c1-160; done
for d in /home/ple/ple/runs/r13*/attempt1/jobs/dev/*/; do f=$d/agent/verify-gated-engineer.txt; [ -f $f ] && echo "$(echo $d | grep -oE 'r13[a-z]+')/$(basename $d | cut -c1-18) 429s=$(grep -ac 'Error code: 429' $f)"; done
for d in /home/ple/ple/runs/r15ta/attempt1/jobs/dev/*/; do f=$d/agent/verify-gated-engineer.txt; [ -f $f ] && echo "r15ta/$(basename $d | cut -c1-18) 429s=$(grep -ac 'Error code: 429' $f)"; done
