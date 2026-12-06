# timeout: 120
tail -c 1500 ~/ultra.log | tr '\r' '\n' | grep -v '^\s*$' | tail -12 | cut -c1-220
ls /home/ple/ple/runs/ultra/attempt1/jobs/*/ 2>/dev/null | head; 
for d in /home/ple/ple/runs/ultra/attempt1/jobs/*/*__*/; do echo "== $d"; tail -5 $d/agent/verify-gated-engineer.txt 2>/dev/null | cut -c1-250; cat $d/exception.txt 2>/dev/null | tail -3 | cut -c1-250; done | head -30
python3 - <<'PY'
import json,glob,os
for t in ("frame","foundation","wind"):
    for run in ("full2","flood4-graded","mainflood"):
        for p in glob.glob(f'/home/ple/ple/runs/{run}/attempt*/jobs/*/{t}*/verifier/*.json'):
            if os.path.basename(p) not in ("grade.json","metrics.json"): continue
            d=json.load(open(p)); out={}
            def walk(x):
                if isinstance(x,dict):
                    for k,v in x.items():
                        kl=k.lower()
                        if isinstance(v,(int,float)) and not isinstance(v,bool) and any(s in kl for s in ("recall_hard","precision","n_matched","hard_pass","mean_p","frac_gated")) and "floor" not in kl: out.setdefault(k,round(v,3))
                        if kl=="unregistered_hard" and isinstance(v,list): out.setdefault("unreg_hard",len(v))
                        if isinstance(v,(dict,list)): walk(v)
                elif isinstance(x,list):
                    for i in x[:1]: walk(i)
            walk(d); print(f"{t:10s} {run:14s}", out)
PY
