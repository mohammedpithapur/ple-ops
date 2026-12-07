# timeout: 300
for t in lv-cable-sizing mv-conveyance-study; do for a in 3pipe 3strong 3plain; do d=$(ls -d /home/ple/ple/runs/$a/attempt*/jobs/*/${t}__*/ 2>/dev/null | head -1); [ -z "$d" ] && continue; echo "== $t $a"
  python3 - $d <<'PY'
import json,sys,os,glob
d=sys.argv[1]
for f in glob.glob(d+"verifier/*.json"):
    try: m=json.load(open(f))
    except Exception: continue
    flat={k:v for k,v in m.items() if not isinstance(v,(dict,list))}
    print(os.path.basename(f), json.dumps(flat)[:700])
    for k,v in m.items():
        if isinstance(v,(dict,list)) and any(w in k.lower() for w in ("hard","fail","unreg","register","famil")):
            print("  ",k, json.dumps(v)[:500])
PY
  ls $d/agent 2>/dev/null | head; grep -h -o "phase [a-z-]*\|tokens[^,]*" $d/agent/*.log 2>/dev/null | sort | uniq -c | head -12
done; done
