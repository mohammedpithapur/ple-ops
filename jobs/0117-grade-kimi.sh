# timeout: 240
G=$(ls /home/ple/ple/runs/all29/attempt1/jobs/dev/frame-extension-method__*/verifier/grade.json | head -1)
python3 - "$G" <<'PY'
import json,sys; d=json.load(open(sys.argv[1]))
def show(x,p="",depth=0):
    if depth>2: return
    if isinstance(x,dict):
        for k,v in list(x.items())[:25]:
            print(p+k, type(v).__name__, (str(v)[:90] if not isinstance(v,(dict,list)) else f"len={len(v)}")); show(v,p+"  ",depth+1)
    elif isinstance(x,list) and x: show(x[0],p+"[0].",depth+1)
show(d)
PY
echo "== kimi"; docker ps --format '{{.Names}} {{.Status}}' | head -12
grep -E "429|503|overload|Error" ~/kimi1.log | tail -3 | cut -c1-160
ls /home/ple/ple/runs/kimi1/attempt1/jobs/*/*/agent/ 2>/dev/null | head -3
for f in /home/ple/ple/runs/kimi1/attempt1/jobs/*/*/agent/verify-gated-engineer.txt; do echo "$(basename $(dirname $(dirname $f))) $(wc -l <$f) lines; last: $(tail -1 $f | cut -c1-100)"; done 2>/dev/null
bash ~/vm_status.sh 2>&1 | tail -6
