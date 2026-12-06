# timeout: 200
python3 - <<'PY' > ~/hard_inventory.txt
import json,glob,os,re,collections
runs=['/home/ple/ple/runs/flood4-graded/attempt1','/home/ple/ple/runs/all29/attempt1','/home/ple/ple/runs/full2/attempt1']
seen=set()
for r in runs:
    for v in sorted(glob.glob(r+'/jobs/*/*/verifier')):
        t=v.split('/')[-2].split('__')[0]
        if t in seen: continue
        seen.add(t)
        fails=collections.Counter(); detail={}; nitems=0
        for f in ('grade.json','metrics.json'):
            p=os.path.join(v,f)
            if not os.path.exists(p): continue
            d=json.load(open(p))
            def walk(x):
                global nitems
                if isinstance(x,dict):
                    for k,val in x.items():
                        if k in ('failed','failed_families','hard_failed','failed_hard') and isinstance(val,list):
                            nitems+=1
                            for fam in val:
                                if isinstance(fam,str): fails[fam]+=1
                        walk(val)
                    for k,val in x.items():
                        if isinstance(k,str) and re.match(r'^[A-Z]{1,2}\d{1,2}_',k) and k not in detail and isinstance(val,(str,dict)):
                            s=val if isinstance(val,str) else json.dumps(val)
                            if s not in ('ok','"ok"') and len(s)>3: detail[k]=s[:230]
                elif isinstance(x,list):
                    for i in x: walk(i)
            walk(d)
        if not fails: continue
        print(f"### {t}  ({r.split('/')[-2]}, {nitems} item lists)")
        for fam,n in fails.most_common(14):
            print(f"   {n:3d}  {fam:34s} {detail.get(fam,'')[:200]}")
PY
wc -l ~/hard_inventory.txt; cat ~/hard_inventory.txt | head -170
