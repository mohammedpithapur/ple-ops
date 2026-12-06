# timeout: 200
for t in heat-rejection mv-conveyance wind-diaphragm; do
 for run in full2 flood2-graded; do d=$(ls -d /home/ple/ple/runs/$run/attempt*/jobs/*/$t*/verifier 2>/dev/null | head -1)
  python3 - "$d/metrics.json" "$t $run" <<'PY'
import json,sys
d=json.load(open(sys.argv[1])); out={}
def walk(x,p=""):
    if isinstance(x,dict):
        for k,v in x.items():
            if isinstance(v,(int,float,str,bool)) and any(s in k.lower() for s in ("regist","precision","recall","wrong","void","gate","score","mean_p","objective","forfeit","floor")): out[p+k]=v
            elif isinstance(v,list) and any(s in k.lower() for s in ("wrong","unregistered")): out[p+k]=[str(i)[:140] for i in v[:3]]+[f"(n={len(v)})"]
            elif isinstance(v,dict): walk(v,p+k+".")
walk(d); print("##",sys.argv[2]); [print("  ",k,"=",str(v)[:300]) for k,v in list(out.items())[:24]]
PY
 done; done
