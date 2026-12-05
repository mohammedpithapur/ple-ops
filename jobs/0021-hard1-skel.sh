# timeout: 180
for c in $(docker ps --format '{{.Names}}' | grep env-main); do echo "== $c"; docker exec $c sh -c 'grep -E "skeleton|register:|deliverables" /tmp/ple_work/pipeline.log | sed -E "s#/filesystem/[^/]*/##g" | cut -c1-900; find / -maxdepth 4 -iname "*template*" -not -path "/proc/*" -not -path "/usr/*" 2>/dev/null | head -12'; done
