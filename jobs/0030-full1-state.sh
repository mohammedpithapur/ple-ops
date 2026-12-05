# timeout: 300
uptime; free -g | head -2
for c in $(docker ps --format '{{.Names}}' | grep env-main); do
  echo "== $c"
  docker exec $c sh -c 'L=/tmp/ple_work/pipeline.log; echo "429s: $(grep -c 429 $L)"; grep -E "register: \[|deliverables:" $L | cut -c1-260; tail -2 $L | cut -c1-180;
    for d in /filesystem/[a-zA-Z0-9_]*/output /app/files/*/output; do [ -d $d ] && ls -la $d | awk "{print \$5, \$9}" | tail -n +4; done 2>/dev/null;
    ls -d /filesystem/*/ 2>/dev/null | tr "\n" " "'
done
