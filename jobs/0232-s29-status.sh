# timeout: 200
date -u; df -h / | tail -1; uptime; echo "envs $(docker ps -q | wc -l) nets $(docker network ls -q | wc -l)"; tmux ls | cut -c1-30
L=~/s29a.log; echo "errors=$(grep -ciE 'error|traceback' $L) lines=$(wc -l < $L)"
python3 - <<'PY'
import json, glob, os
rows = []
for f in glob.glob("/home/ple/ple/runs/s29a/attempt*/jobs/*/*__*/verifier/reward.*") + glob.glob("/home/ple/ple/runs/s29a/attempt*/jobs/*/*__*/verifier/reward.txt"):
    pass
for d in glob.glob("/home/ple/ple/runs/s29a/attempt*/jobs/*/*__*/"):
    t = os.path.basename(d.rstrip("/")).split("__")[0]; r = None
    for name in ("reward.txt", "reward.json"):
        p = os.path.join(d, "verifier", name)
        if os.path.exists(p):
            s = open(p).read().strip()
            try: r = float(s) if name.endswith("txt") else float(json.loads(s).get("reward", json.loads(s).get("score")))
            except Exception: r = s[:30]
    rows.append((t, r))
g = [r for t, r in rows if isinstance(r, float)]
print(f"trials {len(rows)} graded {len(g)} mean {sum(g)/max(1,len(g)):.3f} nonzero {sum(1 for x in g if x>0)}")
for t, r in sorted(rows): print(f"{t:40s} {r}")
PY
tail -2 ~/s29a.log | cut -c1-160
docker ps --format "{{.Names}}" | grep -o -E "^[a-z0-9-]+__" | sort -u | head -20
