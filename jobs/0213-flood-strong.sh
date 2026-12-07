# timeout: 300
for a in 3strong 3pipe; do for d in $(ls -d /home/ple/ple/runs/$a/attempt*/jobs/*/*__*/ 2>/dev/null); do t=$(basename $d | sed 's/__.*//')
  l=$(ls $d/agent/*.txt 2>/dev/null | head -1); [ -z "$l" ] && continue
  echo "$a $t: $(grep -h -o 'REGFLOOD added [0-9]* rows[^(]*([^)]*)' $l | tail -1 | cut -c1-120) | last: $(grep -h -E 'phase|flood|left' $l | tail -2 | tr '\n' ' ' | cut -c1-200)"
done; done
d=$(ls -d /home/ple/ple/runs/3pipe/attempt*/jobs/*/lv-cable-sizing__*/ | head -1)
python3 - $d <<'PY'
import json,sys
g=json.load(open(sys.argv[1]+"verifier/grade.json")); c=json.loads(g["container_log"]) if isinstance(g.get("container_log"),str) else {}
for k,v in c.items():
    if isinstance(v,(dict,list)) or any(w in k for w in ("hard","fail","reg")): print(k, json.dumps(v)[:600])
PY
