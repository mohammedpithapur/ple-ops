# timeout: 300
date -u; df -h / | tail -1; uptime; echo "envs $(docker ps --format '{{.Names}}' | grep -c env-main) nets $(docker network ls -q | wc -l)"; tmux ls | cut -c1-20
for r in 3pipe 3strong 3plain; do echo "$r: errors=$(cat /home/ple/ple/runs/$r/attempt*/harbor.log 2>/dev/null | grep -c -E 'EnvironmentStartTimeout|RuntimeError|fully subnetted|No space') graded=$(ls /home/ple/ple/runs/$r/attempt*/jobs/*/*/verifier/reward.txt /home/ple/ple/runs/$r/attempt*/jobs/*/*/verifier/reward.json 2>/dev/null | wc -l)"; done
U=$(df --output=pcent / | tail -1 | tr -dc 0-9)
if [ "$U" -gt 88 ]; then docker builder prune --filter until=2h -f 2>&1 | tail -1; docker image prune -f 2>&1 | tail -1; df -h / | tail -1; fi
python3 - <<'PY'
import json,glob
T="heat-rejection-life-cycle-cost,cooling-water-flush-plan,data-hall-mep-routing,fire-test-validation-memo,fire-solve-convergence,mv-conveyance-study,lv-cable-sizing,division-26-specifications,permission-to-operate-memo,frame-extension-method,foundation-strategy,wind-diaphragm-shear,seismic-diaphragm-shear".split(",")
def rew(run,t):
    for f in glob.glob(f'/home/ple/ple/runs/{run}/attempt*/jobs/*/{t}__*/verifier/reward.txt')+glob.glob(f'/home/ple/ple/runs/{run}/attempt*/jobs/*/{t}__*/verifier/reward.json'):
        s=open(f).read().strip()
        try: v=json.loads(s); return round(v.get('reward',v) if isinstance(v,dict) else float(v),3)
        except Exception: pass
R={a:{t:rew(a,t) for t in T} for a in ("3pipe","3strong","3plain")}
print(f"{'task':32s} {'pipe':>6s} {'strong':>6s} {'plain':>6s}")
for t in T: print(f"{t:32s} " + " ".join(f"{R[a][t] if R[a][t] is not None else '-':>6}" for a in R))
both=[t for t in T if all(R[a][t] is not None for a in R)]
for a in R:
    v=[R[a][t] for t in T if R[a][t] is not None]; print(a, "graded", len(v), "mean", round(sum(v)/len(v),3) if v else None, "nonzero", sum(1 for x in v if x>0))
print("paired on", len(both), {a: round(sum(R[a][t] for t in both)/len(both),3) if both else None for a in R})
PY
tmux ls | cut -c1-30; tail -3 ~/plan.log | cut -c1-120
ls /home/ple/ple/runs/s29a 2>/dev/null | head; grep -c "" ~/s29a.log 2>/dev/null; tail -2 ~/s29a.log 2>/dev/null | cut -c1-150
