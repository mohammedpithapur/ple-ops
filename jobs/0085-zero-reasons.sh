# timeout: 240
# Why data-center-site-model, data-hall-mep-routing(-offset) scored 0: grader outputs on our own submissions only.
R=/home/ple/ple/runs/all29/attempt1/jobs
for t in data-center-site-model data-hall-mep-routing-offset data-hall-mep-routing; do T=$(ls -d $R/*/${t}__*/ | head -1)
 echo "=================== $t"; ls $T/verifier | tr '\n' ' '; echo
 python3 - "$T" <<'PY'
import json,sys,glob
T=sys.argv[1]
for f in ('metrics.json','grade.json'):
    try: d=json.load(open(T+'verifier/'+f))
    except Exception: continue
    def walk(x,p=''):
        if isinstance(x,dict):
            for k,v in x.items(): walk(v,p+'.'+k)
        elif isinstance(x,list):
            if x and not isinstance(x[0],(dict,list)): print(p,'=',json.dumps(x[:8])[:220])
            else: print(p,'list',len(x),json.dumps(x[:2])[:300])
        else: print(p,'=',str(x)[:160])
    walk(d)
PY
 tail -c 900 $T/verifier/test-stdout.txt 2>/dev/null | tr '\r' '\n' | tail -8 | cut -c1-200
 grep -ah "gate:\|\[HARD\]\|\[MISSING\]" $T/agent/*.log 2>/dev/null | tail -4 | cut -c1-220
done 2>&1 | grep -v "^\s*$" | head -120
