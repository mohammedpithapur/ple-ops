# timeout: 60
python3 - <<'PY'
import json,glob,os
def rew(run,t):
    for f in glob.glob(f'/home/ple/ple/runs/{run}/attempt*/jobs/*/{t}*/verifier/reward.*'):
        s=open(f).read().strip()
        try: v=json.loads(s); return round(v.get('reward',v) if isinstance(v,dict) else float(v),3)
        except Exception: pass
tasks=["frame-extension-method","foundation-strategy","wind-diaphragm-shear","heat-rejection-life-cycle-cost","mv-conveyance-study","lv-cable-sizing","data-hall-mep-routing","fire-test-validation-memo","emergency-spillway-check"]
k=n=0;sk=sn=0
for t in tasks:
    a,b=rew('full2',t),rew('kimi1',t); print(f"{t:34s} nemotron(full2)={a} kimi={b}")
    if a is not None and b is not None: sk+=b; sn+=a; k+=1
print("mean over", k, "tasks: nemotron", round(sn/k,3), "kimi", round(sk/k,3))
PY
