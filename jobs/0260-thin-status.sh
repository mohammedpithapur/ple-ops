# timeout: 300
df -h / | tail -1; uptime; docker ps -q | wc -l; tmux ls | cut -c1-30; tail -4 ~/plan.log | cut -c1-140
python3 - <<'PY'
import json, glob, os
best = {}
for d in sorted(glob.glob("/home/ple/ple/runs/thinsmoke/attempt*/jobs/*/*__*/")):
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
systemctl is-active ple-batchq; free -g | head -2; ls ~/queue; tail -6 ~/plan.log | cut -c1-150
for d in /home/ple/ple/runs/thinsmoke/attempt*/jobs/*/*__*/; do t=$(basename $d | sed 's/__.*//'); l=$(ls $d/agent/*.txt 2>/dev/null | head -1)
 echo "== $t | $(grep -h -o -E 'thin: deliverables [^"]{0,80}' $l | head -1 | cut -c1-90) | $(grep -h -o -E 'requirements brief [0-9]+ lines' $l | head -1) | $(grep -h -o -E 'thin gate [0-9]: [0-9]+ defect' $l | tr '\n' ' ') | wd=$(grep -h -c -o 'watchdog' $l) ms=$(grep -h -c -o 'milestone' $l)"
 grep -h -o -E 'harness: \[[a-z]+\] [^"]{0,140}' $l | grep -i -E "error|traceback|fail|crash" | tail -2 | cut -c1-160
done
journalctl -u ple-ops --since "06:15" --until "06:23" --no-pager 2>/dev/null | tail -6 | cut -c1-200
