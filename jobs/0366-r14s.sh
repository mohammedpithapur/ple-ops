# timeout: 90
tail -6 ~/plan.log | cut -c1-160
for c in $(docker ps --format "{{.Names}}" | grep main); do echo "${c:0:28} $(docker exec $c sh -c "grep -h \"spec:\|binder\|work: start\" /tmp/ple_work/pipeline.log 2>/dev/null | tr \"\\n\" \"|\"" | cut -c1-220)"; done
