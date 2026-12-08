# timeout: 300
df -h / | tail -1; uptime; docker ps -q | wc -l; tmux ls | cut -c1-30; tail -4 ~/plan.log | cut -c1-140
python3 - <<'PY'
import json, glob, os
best = {}
for d in sorted(glob.glob("/home/ple/ple/runs/heavy6a/attempt*/jobs/*/*__*/")):
    t = os.path.basename(d.rstrip("/")).split("__")[0]; a = d.split("/attempt")[1][0]; r = None
    for name in ("reward.txt", "reward.json"):
        p = os.path.join(d, "verifier", name)
        if os.path.exists(p):
            s = open(p).read().strip()
            try: r = float(s) if name.endswith("txt") else float(json.loads(s)["reward"])
            except Exception: pass
    if r is not None: best[t] = (r, a)
    else: best.setdefault(t, (None, a))
g = [v[0] for v in best.values() if v[0] is not None]
print(f"tasks {len(best)} graded {len(g)} mean_graded {sum(g)/len(g):.3f} nonzero {sum(x>0 for x in g)}")
for t, (r, a) in sorted(best.items()): print(f"{t:38s} a{a} {r if r is None else round(r,3)}")
PY
ls ~/queue; tail -5 ~/plan.log | cut -c1-150
grep -h -o -E "EnvironmentStartTimeout|Healthcheck failed[^\"]{0,60}" ~/heavy6a.log | sort | uniq -c
grep -h -o "requirements brief: [0-9]* lines" /home/ple/ple/runs/heavy6a/attempt*/jobs/*/*/agent/*.txt 2>/dev/null | sort | uniq -c
cat /home/ple/ple/runs/sub10a/attempt*/jobs/*/pre-application*/verifier/reward.txt 2>/dev/null
