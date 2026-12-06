# timeout: 2400
for i in $(seq 1 110); do tmux has-session -t flood 2>/dev/null || break; sleep 20; done
date -u; tail -2 ~/plan.log | cut -c1-120
python3 - <<'PY'
import json,glob
def walk(x,path=""):
    if isinstance(x,dict):
        for k,v in x.items():
            if any(s in k.lower() for s in ("recall","n_wrong","precision","n_rows","n_matched","n_expected","mean_gated","unregistered","floor_met","o_prime","mean_p")) and not isinstance(v,(dict,list)): yield k,v
            if k.lower()=="unregistered_hard" and isinstance(v,list): yield k, len(v)
            if isinstance(v,(dict,list)): yield from walk(v,path+"."+k)
    elif isinstance(x,list):
        for i in x[:1]: yield from walk(i,path)
for run in ("full2","flood-graded"):
    print("=====", run)
    for g in sorted(glob.glob(f'/home/ple/ple/runs/{run}/attempt*/jobs/*/*/verifier/grade.json')):
        d=json.load(open(g)); name=g.split('/')[-3].split('__')[0]
        h={}
        for k,v in walk(d.get('metrics',{})): h.setdefault(k,v)
        print(f"{name:32s} R={d.get('reward') or 0:.3f}", {k:(round(v,3) if isinstance(v,float) else v) for k,v in h.items()})
PY
