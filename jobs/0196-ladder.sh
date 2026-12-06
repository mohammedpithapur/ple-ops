# timeout: 180
date -u; tail -6 ~/plan.log | cut -c1-110; tmux ls | cut -c1-25; uptime; df -h / | tail -1; echo "envs $(docker ps --format '{{.Names}}' | grep -c env-main)"
for r in lad-mistral lad-step5 lad-glm53 missing; do echo "$r: errors=$(cat /home/ple/ple/runs/$r/attempt*/harbor.log 2>/dev/null | grep -c -E 'EnvironmentStartTimeout|RuntimeError|fully subnetted') graded=$(ls /home/ple/ple/runs/$r/attempt*/jobs/*/*/verifier/reward.txt /home/ple/ple/runs/$r/attempt*/jobs/*/*/verifier/reward.json 2>/dev/null | wc -l)"; done
python3 - <<'PY'
import json,glob,os
T=("frame","foundation","wind","heat")
def rew(run,t):
    out=[]
    for f in sorted(glob.glob(f'/home/ple/ple/runs/{run}/attempt*/jobs/*/{t}*/verifier/reward.txt'))+sorted(glob.glob(f'/home/ple/ple/runs/{run}/attempt*/jobs/*/{t}*/verifier/reward.json')):
        s=open(f).read().strip()
        try: v=json.loads(s); out.append(round(v.get('reward',v) if isinstance(v,dict) else float(v),3))
        except Exception: pass
    return max(out) if out else None
def mp(run,t):
    for p in glob.glob(f'/home/ple/ple/runs/{run}/attempt*/jobs/*/{t}*/verifier/*.json'):
        if os.path.basename(p) not in ("grade.json","metrics.json"): continue
        s=json.dumps(json.load(open(p)))
        import re
        m=re.search(r'"mean_p": ([0-9.]+)',s)
        if m: return round(float(m.group(1)),2)
for run in ("full2","mainflood","kimi1","ultra","ultrasingle","lad-mistral","lad-step5","lad-glm53"):
    r={t:rew(run,t) for t in T}; vals=[v for v in r.values() if v is not None]
    print(f"{run:12s} {r}  mean={round(sum(vals)/len(vals),3) if vals else None} n={len(vals)} nonzero={sum(1 for v in vals if v>0)}  mean_p={ {t:mp(run,t) for t in T} }")
PY
