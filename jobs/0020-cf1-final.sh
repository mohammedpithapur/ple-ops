# timeout: 600
R=/home/ple/ple/runs/verify-gated-engineer-20261204-200452
python3 ~/ple-harness/dev/report.py $R 2>&1 | grep -E "^###|score=" | cut -c1-200
for T in $R/attempt1/jobs/*/fire-test*__*/ $R/attempt1/jobs/*/lv-cable*__*/ $R/attempt1/jobs/*/frame-ext*__*/; do
  [ -f $T/verifier/metrics.json ] || { echo "-- $(basename $T): no metrics"; continue; }
  echo "-- $(basename $T)"; python3 -c "
import json,sys; d=json.load(open(sys.argv[1]))
def flat(x,p=''):
  out={}
  if isinstance(x,dict):
    for k,v in x.items(): out.update(flat(v,p+k+'.'))
  elif isinstance(x,(int,float,bool)) or x is None: out[p[:-1]]=x
  return out
print(json.dumps(flat(d))[:1400])" $T/verifier/metrics.json
done
echo "--- plan"; cat ~/plan.log 2>/dev/null | tail -5; tmux ls
H=$(grep -ao '/home/ple/ple/runs/[^ /]*' ~/hard1.log 2>/dev/null | head -1); echo "hard1 run: $H"; grep -av '^ ' ~/hard1.log 2>/dev/null | tail -3 | cut -c1-200
for c in $(docker ps --format '{{.Names}}' | grep env-main); do echo "== $c"; docker exec $c sh -c 'grep -E "contract|skeleton|register:|package:.*start|deliverables" /tmp/ple_work/pipeline.log 2>/dev/null | cut -c1-260 | head -14'; done
