# timeout: 120
grep -E "hygiene|ultrasingle|ultrastrong|ultra " ~/plan.log | tail -8 | cut -c1-120
for a in hygiene ultrasingle ultrastrong; do echo "== $a"; tail -c 700 ~/$a.log 2>/dev/null | tr '\r' '\n' | grep -v '^\s*$' | tail -4 | cut -c1-200; done
grep -l "fully subnetted" /home/ple/ple/runs/{hygiene,ultrasingle,ultrastrong}/attempt*/jobs/*/*/exception.txt 2>/dev/null | wc -l
docker ps --format '{{.Names}}' | grep env-main | sed 's/__.*//' | sort | uniq -c
python3 - <<'PY'
import json,glob
p=glob.glob('/home/ple/ple/runs/mainflood/attempt*/jobs/*/wind*/verifier/metrics.json')[0]; d=json.load(open(p))
r=d.get('register',{}); print("wind register keys:", list(r.keys())[:20]); 
for k,v in r.items():
    if isinstance(v,list) and v and 'wrong' in k.lower() or k in ('wrong_rows_detail','wrong'): print(k, json.dumps(v)[:900])
PY
