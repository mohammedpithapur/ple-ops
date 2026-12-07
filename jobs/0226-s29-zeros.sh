# timeout: 200
for t in data-center-site-model data-hall-mep-routing-offset; do d=$(ls -d /home/ple/ple/runs/s29a/attempt*/jobs/*/${t}__*/ | head -1); echo "== $t"
python3 - $d <<'PY'
import json, sys, glob, os
d = sys.argv[1]
for f in glob.glob(d + "verifier/*.json"):
    try: m = json.load(open(f))
    except Exception: continue
    flat = {k: v for k, v in m.items() if not isinstance(v, (dict, list))}
    print(os.path.basename(f), json.dumps(flat)[:600])
PY
tail -c 600 $d/verifier/test-stdout.txt 2>/dev/null; echo
l=$(ls $d/agent/*.txt 2>/dev/null | head -1); grep -h -o -E "IFCSCALE[^\"]{0,200}|IFCCLASH[^\"]{0,200}|wrong scale[^\"]{0,160}|hard clashes[^\"]{0,80}" $l | tail -4
grep -h -o -E "phase [a-z-]+|left [0-9]+" $l | tail -3
done
