# timeout: 180
date -u; ls ~/READY_FOR_RESIZE 2>/dev/null; tail -6 ~/plan.log | cut -c1-110; tmux ls | cut -c1-25; echo "envs $(docker ps --format '{{.Names}}' | grep -c env-main) nets $(docker network ls -q | wc -l)"; df -h / | tail -1; uptime
for a in hygiene ultrasingle ultra ultrastrong; do echo "$a: $(ls -d /home/ple/ple/runs/$a/attempt* 2>/dev/null | xargs -rn1 basename | tr '\n' ' ')"; done
python3 - <<'PY'
import json,glob,os
def rew(run,t):
    out=[]
    for f in sorted(glob.glob(f'/home/ple/ple/runs/{run}/attempt*/jobs/*/{t}*/verifier/reward.*')):
        s=open(f).read().strip()
        try: v=json.loads(s); out.append(round(v.get('reward',v) if isinstance(v,dict) else float(v),3))
        except Exception: pass
    return out or None
def reg(run,t):
    out={}
    for p in glob.glob(f'/home/ple/ple/runs/{run}/attempt*/jobs/*/{t}*/verifier/*.json'):
        if os.path.basename(p) not in ("grade.json","metrics.json"): continue
        def walk(x):
            if isinstance(x,dict):
                for k,v in x.items():
                    kl=k.lower()
                    if isinstance(v,(int,float)) and not isinstance(v,bool) and kl in ("recall_hard","precision","mean_p","hard_pass_rate","n_matched"): out.setdefault(k,round(v,3))
                    if kl=="unregistered_hard" and isinstance(v,list): out.setdefault("unreg",len(v))
                    if isinstance(v,(dict,list)): walk(v)
            elif isinstance(x,list):
                for i in x[:1]: walk(i)
        walk(json.load(open(p)))
    return out
for run in ("mainflood","hygiene","ultrasingle","ultra","ultrastrong"):
    print(f"{run:12s}", {t: rew(run,t) for t in ("frame","foundation","wind")})
    for t in ("frame","foundation","wind"):
        r=reg(run,t)
        if r: print(f"     {t:10s}", r)
PY
ls -la /home/ple/ple/runs/ultra/attempt1/jobs/*/wind*/verifier/reward.* /home/ple/ple/runs/mainflood/attempt1/jobs/*/wind*/verifier/reward.* 2>/dev/null | cut -c30-200
