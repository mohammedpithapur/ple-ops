# timeout: 300
# Scalar grader metrics only (no expected values, no truth files).
R=/home/ple/ple/runs/verify-gated-engineer-20261204-200452
for T in $R/attempt1/jobs/*/*__*/; do
  for f in metrics.json client_metrics.json paper_score.json; do
    [ -f $T/verifier/$f ] || continue
    echo "-- $(basename $T) $f"; python3 -c "
import json,sys; d=json.load(open(sys.argv[1]))
def flat(x,p=''):
  out={}
  if isinstance(x,dict):
    for k,v in x.items(): out.update(flat(v,p+k+'.'))
  elif isinstance(x,(int,float,bool)) or x is None: out[p[:-1]]=x
  return out
print(json.dumps(flat(d))[:1500])" $T/verifier/$f
  done
done
