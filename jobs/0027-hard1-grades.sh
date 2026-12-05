# timeout: 600
R=/home/ple/ple/runs/verify-gated-engineer-20261204-235032
python3 ~/ple-harness/dev/report.py $R 2>&1 | grep -E "^###|score=" | cut -c1-200
for T in $R/attempt1/jobs/*/*__*/; do
  [ -f $T/verifier/metrics.json ] || { echo "-- $(basename $T): no metrics"; continue; }
  echo "-- $(basename $T)"; python3 -c "
import json,sys; d=json.load(open(sys.argv[1]))
def flat(x,p=''):
  out={}
  if isinstance(x,dict):
    for k,v in x.items(): out.update(flat(v,p+k+'.'))
  elif isinstance(x,(int,float,bool)) or x is None: out[p[:-1]]=x
  return out
print(json.dumps(flat(d))[:1300])" $T/verifier/metrics.json
  tail -c 600 $T/verifier/test-stdout.txt 2>/dev/null; echo
done
for c in $(docker ps --format '{{.Names}}' | grep env-main); do echo "== $c"; docker exec $c sh -c 'grep -E "contract|deliverables|skeleton|register:" /tmp/ple_work/pipeline.log | cut -c1-300; tail -3 /tmp/ple_work/pipeline.log | cut -c1-200'; done
date -u -d @$(cat ~/ple-ops/KEEP_AWAKE_UNTIL)
