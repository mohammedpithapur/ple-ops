# timeout: 120
d=$(ls -d /home/ple/ple/runs/hygiene/attempt1/jobs/*/foundation-strategy__*/ | head -1)
python3 - $d <<'PY'
import json,sys,glob,os
d=sys.argv[1]
for f in ("metrics.json","grade.json"):
    p=os.path.join(d,"verifier",f)
    if os.path.exists(p):
        m=json.load(open(p)); print(f, json.dumps({k:m[k] for k in list(m)[:12] if not isinstance(m[k],(dict,list))})[:600])
        for k in ("errors","notes","error","deliverable_errors","missing"):
            if k in m: print(k, json.dumps(m[k])[:600])
PY
tail -c 1500 $d/verifier/test-stdout.txt 2>/dev/null | tail -15 | cut -c1-220
L=$(ls $d/agent/*.txt | head -1); grep -o -E "Error: Couldn[^'\"]{0,200}|regflood[^'\"]{0,150}|requirements brief[^'\"]{0,60}|CHOSEN[^'\"]{0,80}|NoFeasible[^'\"]{0,150}|rubric[^'\"]{0,80}" $L | head -12
grep -o -E "harness: \[pipeline\] [a-z0-9:_.+-]+: (start|done)[^'\"]{0,40}" $L | tail -14
