# timeout: 300
flat() { python3 -c "
import json,sys; d=json.load(open(sys.argv[1]))
def f(x,p=''):
  o={}
  if isinstance(x,dict):
    for k,v in x.items(): o.update(f(v,p+k+'.'))
  elif isinstance(x,(int,float,bool)) or x is None: o[p[:-1]]=x
  return o
print(json.dumps(f(d))[:1500])" "$1"; }
for R in verify-gated-engineer-20261205-041408 verify-gated-engineer-20261204-235032 verify-gated-engineer-20261204-200452; do
  for t in emergency-spillway-check fire-test-validation-memo; do
    for T in /home/ple/ple/runs/$R/attempt1/jobs/*/${t}__*/; do
      [ -d "$T" ] || continue; echo "== $R $t"
      for f in metrics.json paper_score.json; do [ -f $T/verifier/$f ] && flat $T/verifier/$f; done
      grep -E "optimise|verification|gate:|deliverables" $T/agent/*.txt $T/agent/*.log 2>/dev/null | cut -c1-200 | head -8
    done
  done
done
