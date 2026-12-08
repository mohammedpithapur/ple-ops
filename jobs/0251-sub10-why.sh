# timeout: 300
for d in /home/ple/ple/runs/sub10a/attempt1/jobs/*/*__*/; do t=$(basename $d | sed 's/__.*//'); l=$(ls $d/agent/*.txt 2>/dev/null | head -1)
  echo "== $t | brief: $(grep -h -o 'requirements brief: [0-9]* lines' $l | tr '\n' ' ') | flood: $(grep -h -o -E 'regflood[^\"]{0,90}' $l | tail -2 | tr '\n' ' ' | cut -c1-200)"
  python3 - $d <<'PY'
import json,sys,glob
for f in glob.glob(sys.argv[1]+"verifier/*.json"):
    if "truth" in f: continue
    try: m=json.load(open(f))
    except Exception: continue
    if isinstance(m.get("container_log"),str):
        try: m={**m,**json.loads(m.pop("container_log"))}
        except Exception: pass
    keep={k:v for k,v in m.items() if k in ("reward","exec_status","valid","reason","register_precision","recall_hard","mean_p","hard_pass_rate","unregistered_hard","register_rows_filed","clash_count","error","combined_score")}
    if keep: print("  ",json.dumps(keep)[:500])
PY
  grep -h -o -E 'harness: \[[a-z]+\] [^"]{0,150}' $l | grep -E "phase|gate|IFCSCALE|IFCCLASH|wrong scale|crash|left" | tail -6 | cut -c1-180
done
