# timeout: 600
# Evidence pack for weak tasks (score < 0.2 or 0) from s29a, with the same tasks in 3strong/3plain for contrast.
# Grader output on our own submissions only (dev feedback); never truth.json or reference answers.
OUT=~/ple-ops/results/0235-autopsy; mkdir -p $OUT
TASKS="data-center-site-model data-hall-mep-routing-offset roof-deck-design seismic-diaphragm-shear wind-diaphragm-shear mv-conveyance-study division-26-specifications data-hall-device-takeoff heat-rejection-life-cycle-cost eor-review-corrections lv-cable-sizing"
for t in $TASKS; do F=$OUT/$t.txt; : > $F
 for run in s29a 3strong 3plain; do d=$(ls -d /home/ple/ple/runs/$run/attempt*/jobs/*/${t}__*/ 2>/dev/null | head -1); [ -z "$d" ] && continue
  echo "################ $run $t" >> $F
  python3 - "$d" >> $F 2>&1 <<'PY'
import json, sys, glob, os
d = sys.argv[1]
for f in sorted(glob.glob(d + "verifier/*.json")):
    if "truth" in f.lower(): continue
    try: m = json.load(open(f))
    except Exception: continue
    if isinstance(m.get("container_log"), str):
        try: m = {**m, **json.loads(m.pop("container_log"))}
        except Exception: pass
    flat = {k: v for k, v in m.items() if not isinstance(v, (dict, list))}
    print("##", os.path.basename(f), json.dumps(flat)[:1500])
    for k, v in m.items():
        if isinstance(v, (dict, list)) and k not in ("truth", "reference", "expected"):
            s = json.dumps(v)
            if any(w in k.lower() for w in ("hard", "fail", "unreg", "regist", "famil", "constraint", "item", "violation", "error", "rubric", "criteria", "check")):
                print("  ", k, s[:2500])
for x in ("test-stdout.txt",):
    p = d + "verifier/" + x
    if os.path.exists(p):
        t = open(p, errors="replace").read()
        print("## tail", x); print(t[-2500:])
PY
  l=$(ls $d/agent/*.txt 2>/dev/null | head -1)
  if [ -n "$l" ]; then echo "## harness phases" >> $F; grep -h -o -E 'harness: \[[a-z]+\] [^"]{0,220}' $l | cut -c1-240 | tail -60 >> $F
   echo "## final message (tail)" >> $F; grep -h -o '"result": "[^"]*' $l | tail -1 | cut -c1-2500 >> $F; fi
 done
 echo "$t $(wc -c < $F) bytes"
done
cd ~/ple-ops && git add results/0235-autopsy && git commit -qm "autopsy pack for weak all29 tasks" && git push -q && echo pushed
