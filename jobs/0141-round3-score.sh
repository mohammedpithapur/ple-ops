# timeout: 300
tmux kill-session -t flood 2>/dev/null
sed -i 's#printf " %s=%s" ${t%%-\*} "$(head -c 6 $f 2>/dev/null)"#printf " %s=%s" ${t%%-*} "$([ -n "$f" ] \&\& head -c 6 $f)"#' ~/flood_round.sh
sed -i 's#reward.txt 2>/dev/null | head -1)#reward.txt /home/ple/ple/runs/$run/attempt*/jobs/*/$t*/verifier/reward.json 2>/dev/null | head -1)#' ~/flood_round.sh
python3 - <<'PY'
import json,glob,os
def rew(run,t):
    for f in glob.glob(f'/home/ple/ple/runs/{run}/attempt*/jobs/*/{t}*/verifier/reward.*'):
        s=open(f).read().strip()
        try: v=json.loads(s); return round(v.get('reward',v) if isinstance(v,dict) else float(v),4)
        except Exception: pass
    return None
def reg(run,t):
    out={}
    for p in glob.glob(f'/home/ple/ple/runs/{run}/attempt*/jobs/*/{t}*/verifier/*.json'):
        if os.path.basename(p) not in ("grade.json","metrics.json"): continue
        def walk(x):
            if isinstance(x,dict):
                for k,v in x.items():
                    kl=k.lower()
                    if isinstance(v,(int,float)) and not isinstance(v,bool) and any(s in kl for s in ("recall_hard","precision","wrong_rows","n_matched","mean_gated","mean_objective")) and "floor" not in kl: out.setdefault(k,round(v,3))
                    if kl=="unregistered_hard" and isinstance(v,list): out.setdefault("unreg_hard",len(v))
                    if isinstance(v,(dict,list)): walk(v)
            elif isinstance(x,list):
                for i in x[:1]: walk(i)
        walk(json.load(open(p)))
    return out
for t in ("frame","foundation","lv-cable","heat-rejection","mv-conveyance","wind-diaphragm"):
    print(f"{t:15s} full2={rew('full2',t)} r2={rew('flood2-graded',t)} r3={rew('flood3-graded',t)}")
    print("      full2", reg('full2',t)); print("      r3   ", reg('flood3-graded',t))
PY
