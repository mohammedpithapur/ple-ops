# timeout: 400
# Grader conventions (no truth/expected files) + data-center trajectory shape.
set +e
C=/home/ple/.cache/plebench/tasks
echo "### data-hall task dirs in cache"
find $C -maxdepth 4 -type d -iname "*data-hall-mep-routing*" | head -3
DH=$(find $C -maxdepth 4 -type d -iname "*data-hall-mep-routing*" | head -1)
find "$DH" -maxdepth 5 -type f | grep -vi -E 'truth|expected|answer|\.png$|\.pdf$' | head -60
echo "### data-hall grader files mentioning connectivity"
for f in $(grep -rl -i -E "unserved|joint_tolerance|gate_2_connectivity|not fed" "$DH" 2>/dev/null | grep -vi -E 'truth|expected|solution'); do echo "=== FILE $f ($(wc -l <$f) lines)"; grep -n -i -E "^def |^    def |unserved|reach|joint|service.?entr|coverage|min_cov|IfcCable|IfcPipe|IfcDuct|is_a\(|busway|tray|chw|consumer|crah|network|component|endpoint|axis|segment" "$f" | head -120; done
echo "### data-center ifc_extract 54-160"
F=$(find $C -path "*data-center-site-model/tests/evaluator/frontier_eval/ifc_extract.py" | head -1); sed -n 1,40p "$F"; sed -n 54,160p "$F"
echo "### data-center trajectory r7b: step shapes"
T=$(ls -d /home/ple/ple/runs/r7b/attempt1/jobs/*/data-center-site-model__*/agent/trajectory.json | head -1)
python3 - "$T" <<'PY'
import json,sys
d=json.load(open(sys.argv[1]))
steps=d.get('steps') or d.get('trajectory') or d
print(type(d).__name__, list(d.keys())[:20] if isinstance(d,dict) else len(d))
if isinstance(steps,list):
  for i,s in enumerate(steps[:60]):
    if not isinstance(s,dict): continue
    keys=list(s.keys())
    msg=s.get('message') or s.get('content') or ''
    rc=s.get('reasoning_content') or s.get('reasoning') or ''
    m=s.get('metrics') or {}
    tc=s.get('tool_calls') or []
    print(i, s.get('source') or s.get('role'), s.get('timestamp','')[:19], 'msglen',len(str(msg)), 'reasoninglen',len(str(rc)), 'tools',[t.get('function_name') or t.get('name') for t in tc][:3], {k:m.get(k) for k in ('prompt_tokens','completion_tokens')} if isinstance(m,dict) else '', keys[:8] if i<3 else '')
PY
