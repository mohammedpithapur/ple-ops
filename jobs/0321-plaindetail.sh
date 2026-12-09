# timeout: 900
# Forensics 2: budgets/config, how plain loop ended, per-family detail for heat/fire-test/cooling/foundation. Never truth.json; secrets filtered.
OUT=~/ple-ops/results/0321-plaindetail; mkdir -p $OUT
python3 - > $OUT/config.txt 2>&1 <<'PY'
import json, glob, re
def walk(o, p=""):
    if isinstance(o, dict):
        for k, v in o.items(): yield from walk(v, p + "." + k)
    elif isinstance(o, list):
        for i, v in enumerate(o): yield from walk(v, p + f"[{i}]")
    else: yield p, o
for run in ["3plain","3strong","r3a","r5a"]:
    d = sorted(glob.glob(f"/home/ple/ple/runs/{run}/attempt1/jobs/*/foundation-strategy__*/"))[:1]
    if not d: continue
    c = json.load(open(d[0] + "config.json"))
    print("=====", run)
    for p, v in walk(c):
        if re.search(r"key|token|secret|pass|auth", p, re.I) and not re.search(r"max_tokens|tokens_", p, re.I): v = "<redacted>"
        if re.search(r"timeout|time|budget|agent|model|env|PLE_|minutes|import|kwargs", p, re.I): print(p, "=", str(v)[:150])
PY
for t in seismic-diaphragm-shear foundation-strategy heat-rejection-life-cycle-cost frame-extension-method fire-test-validation-memo mv-conveyance-study; do
 d=$(ls -d /home/ple/ple/runs/3plain/attempt*/jobs/*/${t}__*/ | tail -1); L=$(ls $d/agent/*.txt | head -1)
 { echo "##### $t $(basename $L)"; head -c 3000 $L | tr -d '\000' | grep -v -i -E "api[_-]?key|bearer|token=" ; echo; echo "... TAIL"; tail -c 4000 $L | grep -v -i -E "api[_-]?key|bearer|token="; echo; echo "turn-ish counts:"; grep -c -E '"role": ?"assistant"' $L; grep -o -i -E "(timeout|time budget|time left|remaining|stopp?ing|max.?turns|finish_reason[^,]{0,20})" $L | sort | uniq -c | sort -rn | head -15; cat $d/trial.log; } > $OUT/plainlog_$t.txt 2>&1
done
python3 - > $OUT/families.txt 2>&1 <<'PY'
import json, glob, os
for t in ["heat-rejection-life-cycle-cost","cooling-water-flush-plan","fire-test-validation-memo","foundation-strategy","seismic-diaphragm-shear","wind-diaphragm-shear","division-26-specifications"]:
  for run in ["3plain","3strong","r2a","r2b","r3a","r3b","r4a","r4b","r5a","r5b"]:
    for d in glob.glob(f"/home/ple/ple/runs/{run}/attempt*/jobs/*/{t}__*/"):
      for f in sorted(glob.glob(d + "verifier/*.json")):
        b = os.path.basename(f)
        if "truth" in b.lower() or b in ("artifacts.json","paper_score.json","canary_metrics.json","client_metrics.json"): continue
        try: m = json.load(open(f))
        except Exception: continue
        if isinstance(m.get("container_log"), str):
            try: m = {**m, **json.loads(m.pop("container_log"))}
            except Exception: pass
        if isinstance(m.get("metrics"), dict): m = {**m, **m["metrics"]}
        out = {}
        for k, v in m.items():
            if any(w in k.lower() for w in ("truth","reference","expected","answer_key")): continue
            if isinstance(v, (dict, list)):
                s = json.dumps(v)
                if any(w in k.lower() for w in ("famil","hard","regist","unreg","item","rubric","verif","fail","check","criteria","sheet","error")): out[k] = s[:900]
        print("##", t, run, b, json.dumps(out)[:3500])
PY
# our harness phase lines for selected trials
for spec in r3a:foundation-strategy r3a:heat-rejection-life-cycle-cost r3b:seismic-diaphragm-shear r3b:fire-test-validation-memo r4b:fire-test-validation-memo r2b:wind-diaphragm-shear r5a:mv-conveyance-study; do run=${spec%%:*}; t=${spec#*:}
 d=$(ls -d /home/ple/ple/runs/$run/attempt*/jobs/*/${t}__*/ | tail -1); L=$(ls -S $d/agent/*.txt | head -1)
 { echo "##### $run $t"; grep -h -o -E 'harness: \[[a-z]+\] [^"]{0,200}' $L | cut -c1-210 | head -90; } > $OUT/phases_${run}_$t.txt
done
ls -la $OUT
cd ~/ple-ops && git add results/0321-plaindetail && git commit -qm "0321 plain detail" && git push -q && echo pushed
