# timeout: 120
python3 - <<'PY'
import json,glob
m=json.load(open(glob.glob('/home/ple/ple/runs/flood4-graded/attempt*/jobs/*/wind*/verifier/metrics.json')[0]))
w=m['scenarios']['W02']; print("W02 keys:", list(w.keys()))
for k,v in w.items():
    if k not in ('failed','unregistered'): print("  ",k, json.dumps(v)[:700])
m=json.load(open(glob.glob('/home/ple/ple/runs/flood4-graded/attempt*/jobs/*/mv-conv*/verifier/metrics.json')[0]))
it=next(iter(m['per_item'].values())); print("mv item keys:", list(it.keys()))
for k,v in it.items():
    if k!='failed': print("  ",k, json.dumps(v)[:900])
PY
