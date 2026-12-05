# timeout: 300
R=/home/ple/ple/runs/verify-gated-engineer-20261204-235032
python3 ~/ple-harness/dev/report.py $R 2>&1 | grep -E "^###|score=" | cut -c1-200
for c in $(docker ps --format '{{.Names}}' | grep env-main); do echo "== $c"; docker exec $c sh -c 'for d in /filesystem/[a-zA-Z0-9_]*/output /app/files/*/output; do [ -d $d ] && ls -la $d; done 2>/dev/null; tail -6 /tmp/ple_work/pipeline.log | cut -c1-200'; done
