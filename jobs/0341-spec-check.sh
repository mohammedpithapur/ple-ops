# timeout: 120
for d in /home/ple/ple/runs/r15ta/attempt1/jobs/dev/*/; do
  f=$(ls $d/agent/verify-gated-engineer.txt 2>/dev/null)
  echo "== $(basename $d)"; [ -n "$f" ] && grep -ah "harness: \[pipeline\] spec\|harness: \[pipeline\] closure" $f | cut -c1-250 | head -4
done
for c in $(docker ps --format '{{.Names}}' | grep -v sidecar); do docker exec $c sh -c 'grep -h "spec:" /tmp/ple_work/pipeline.log 2>/dev/null' | sed "s/^/$c: /" | cut -c1-200; done
