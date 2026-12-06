# timeout: 120
python3 - <<'PY'
import json,glob
g=json.load(open(glob.glob('/home/ple/ple/runs/flood4-graded/attempt*/jobs/*/frame*/verifier/grade.json')[0]))
fe=g['metrics']['field_eng']; items=fe['items']
print("item keys:", list(items[0].keys())[:20])
for fam in ("F03_shoring_capacity","F06_scaffold_capacity","F07_platform_width"):
    print("=====",fam)
    n=0
    for it in items:
        s=json.dumps(it)
        if fam in s:
            # find the family entry
            def find(x):
                if isinstance(x,dict):
                    for k,v in x.items():
                        if k==fam or (isinstance(v,dict) and v.get('family')==fam): return v
                        r=find(v)
                        if r is not None: return r
                elif isinstance(x,list):
                    for i in x:
                        r=find(i)
                        if r is not None: return r
            f=find(it); print(it.get('item_id') or it.get('id'), json.dumps(f)[:400]); n+=1
            if n>=2: break
PY
