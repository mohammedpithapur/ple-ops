# timeout: 180
date -u; tail -8 ~/plan.log | cut -c1-110; tmux ls | cut -c1-25; echo "envs $(docker ps --format '{{.Names}}' | grep -c env-main) nets $(docker network ls -q | wc -l)"; df -h / | tail -1; uptime
grep -l "fully subnetted" /home/ple/ple/runs/{hygiene,ultrasingle,ultra,ultrastrong}/attempt*/jobs/*/*/exception.txt 2>/dev/null | wc -l
echo "== round5"; grep -A30 "### flood round 5" ~/flood_report5.txt 2>/dev/null | grep -v "^   *$" | head -24 | cut -c1-200
python3 - <<'PY'
import json,glob,os
def rew(run,t):
    for f in glob.glob(f'/home/ple/ple/runs/{run}/attempt*/jobs/*/{t}*/verifier/reward.*'):
        s=open(f).read().strip()
        try: v=json.loads(s); return round(v.get('reward',v) if isinstance(v,dict) else float(v),3)
        except Exception: pass
def reg(run,t):
    out={}
    for p in glob.glob(f'/home/ple/ple/runs/{run}/attempt*/jobs/*/{t}*/verifier/*.json'):
        if os.path.basename(p) not in ("grade.json","metrics.json"): continue
        def walk(x):
            if isinstance(x,dict):
                for k,v in x.items():
                    kl=k.lower()
                    if isinstance(v,(int,float)) and not isinstance(v,bool) and kl in ("recall_hard","precision","mean_p","hard_pass_rate","n_matched","frac_gated"): out.setdefault(k,round(v,3))
                    if kl=="unregistered_hard" and isinstance(v,list): out.setdefault("unreg",len(v))
                    if isinstance(v,(dict,list)): walk(v)
            elif isinstance(x,list):
                for i in x[:1]: walk(i)
        walk(json.load(open(p)))
    return out
for run in ("full2","mainflood","hygiene","ultrasingle","ultra","ultrastrong","flood5-graded"):
    print(f"{run:13s}", {t: rew(run,t) for t in ("frame","foundation","wind","heat")})
    for t in ("frame","foundation","wind"):
        r=reg(run,t)
        if r: print(f"     {t:10s}", r)
PY
