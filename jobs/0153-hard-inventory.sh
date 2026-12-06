# timeout: 200
python3 - <<'PY'
import json,glob,os,re,collections
runs=['/home/ple/ple/runs/all29/attempt1','/home/ple/ple/runs/full2/attempt1']
seen=set()
for r in runs:
    for v in sorted(glob.glob(r+'/jobs/*/*/verifier')):
        t=v.split('/')[-2].split('__')[0]
        if t in seen: continue
        seen.add(t)
        for f in ('grade.json','metrics.json'):
            p=os.path.join(v,f)
            if not os.path.exists(p): continue
            d=json.load(open(p))
            # collect keys mentioning hard/fail/violation with short values
            hits=collections.OrderedDict()
            def walk(x,path):
                if isinstance(x,dict):
                    for k,val in x.items():
                        kl=k.lower(); np=path+'.'+k
                        if any(s in kl for s in ('hard','fail','violat','gate','forfeit')) and not isinstance(val,(dict,)) :
                            key=re.sub(r'\.(\w+?-[\w-]+|[A-Z]\d+\w*)\.','.*.',np)
                            if key not in hits: hits[key]=str(val)[:160]
                        walk(val,np)
                elif isinstance(x,list):
                    for i in x[:2]: walk(i,path+'[]')
            walk(d,'')
            print(f"### {t} ({f}) reward={open(os.path.join(v,'reward.txt')).read().strip()[:6] if os.path.exists(os.path.join(v,'reward.txt')) else json.load(open(os.path.join(v,'reward.json'))).get('reward') if os.path.exists(os.path.join(v,'reward.json')) else '?'}")
            for k,val in list(hits.items())[:10]: print("   ",k[-70:],"=",val)
PY
