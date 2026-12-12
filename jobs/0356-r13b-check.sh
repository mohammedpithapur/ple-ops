# timeout: 180
tail -6 ~/plan.log | cut -c1-160
for c in $(docker ps --format '{{.Names}}' | grep main); do echo "== ${c:0:30} $(docker exec $c sh -c 'grep -h "spec:\|work: start" /tmp/ple_work/pipeline.log 2>/dev/null | tr "\n" "|"' | cut -c1-300)"; done
for d in /home/ple/ple/runs/r13*/attempt1/jobs/dev/*/; do f=$d/agent/verify-gated-engineer.txt; [ -f $f ] && echo "$(echo $d | grep -oE 'r13[a-z]+')/$(basename $d | cut -c1-14) 429=$(grep -ac '429' $f)"; done
for c in $(docker ps --format '{{.Names}}' | grep serve | head -12); do printf "%s 429=%s ok=%s\n" ${c:0:24} $(docker logs $c 2>&1 | grep -c " 429") $(docker logs $c 2>&1 | grep -c " 200"); done
