# timeout: 120
date -u; tail -6 ~/plan.log | cut -c1-110; tmux ls | cut -c1-25; df -h / | tail -1; uptime
docker ps --format '{{.Names}}' | grep -c env-main
tail -c 300 ~/six-hour.log | tr '\r' '\n' | grep -v '^\s*$' | tail -1 | cut -c1-140
python3 - <<'PY'
import json,glob
def rew(run,t):
    for f in glob.glob(f'/home/ple/ple/runs/{run}/attempt*/jobs/*/{t}*/verifier/reward.*'):
        s=open(f).read().strip()
        try: v=json.loads(s); return round(v.get('reward',v) if isinstance(v,dict) else float(v),3)
        except Exception: pass
for run in ("six-hour","mainflood","kimi1"):
    print(run, {t.split('-')[0]: rew(run,t) for t in ("frame-extension-method","foundation-strategy","wind-diaphragm-shear","emergency-spillway-check","fire-test-validation-memo","heat-rejection-life-cycle-cost","lv-cable-sizing")})
PY
grep -h "regflood" /home/ple/ple/runs/mainflood/attempt1/jobs/*/*/agent/verify-gated-engineer.txt 2>/dev/null | grep -o "regflood[^'\"]\{0,160\}" | sort -u | head -6
