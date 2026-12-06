# timeout: 240
python3 - <<'PY'
import json,glob
def walk(x,path=""):
    if isinstance(x,dict):
        for k,v in x.items():
            p=f"{path}.{k}"
            if any(s in k.lower() for s in ("recall","forfeit","floor_met","n_expected","n_matched","unregistered","gated","o_prime","mean_p")) and not isinstance(v,(dict,list)):
                yield p,v
            if isinstance(v,(dict,list)) and any(s in k.lower() for s in ("recall","unregistered","forfeit")) : yield p, f"len{len(v)}"
            yield from walk(v,p)
    elif isinstance(x,list):
        for i in x[:1]: yield from walk(i,path+"[0]")
for g in sorted(glob.glob('/home/ple/ple/runs/all29/attempt1/jobs/*/*/verifier/grade.json')):
    d=json.load(open(g)); name=g.split('/')[-3].split('__')[0]
    hits={}
    for p,v in walk(d.get('metrics',{})):
        if '.items[0]' in p: continue
        hits[p.split('.')[-1]]=v
    print(f"{name:34s} R={d.get('reward'):.3f} judge={d.get('judge_model')} calls={d.get('judge_calls')}", {k:(round(v,3) if isinstance(v,float) else v) for k,v in list(hits.items())[:10]})
PY
