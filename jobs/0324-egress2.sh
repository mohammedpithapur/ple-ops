# timeout: 600
# Request timing from egress.log JSON lines (t epoch; counts and byte totals only).
OUT=~/ple-ops/results/0324-egress2; mkdir -p $OUT
python3 - > $OUT/timing.txt 2>&1 <<'PY'
import glob, os, json
for run in ["3plain","r2a","r2b","r3a","r3b","r4a","r4b","r5a","r5b"]:
  for d in sorted(glob.glob(f"/home/ple/ple/runs/{run}/attempt*/jobs/*/*__*/")):
    p = d + "agent/egress.log"
    if not os.path.exists(p): continue
    ev = []
    for line in open(p, errors="replace"):
        try: e = json.loads(line)
        except Exception: continue
        ev.append(e)
    if not ev: continue
    t0 = ev[0]["t"]
    conn = [(e["t"] - t0) / 60 for e in ev if e.get("kind") == "allowed"]
    closed = [((e["t"] - t0) / 60, e.get("bytes_down", 0)) for e in ev if e.get("kind") == "closed"]
    down = sum(b for _, b in closed) or 1
    f = lambda T: sum(b for m, b in closed if m <= T) / down
    last = max([m for m, _ in closed] + conn + [0])
    print(f"{run} {os.path.basename(d.rstrip('/')).split('__')[0]}: conns={len(conn)} by90={sum(m<=90 for m in conn)} by180={sum(m<=180 for m in conn)} bytes_down_frac_by90={f(90):.2f} by180={f(180):.2f} last={last:.0f}min")
PY
cd ~/ple-ops && git add results/0324-egress2 && git commit -qm "0324 egress timing" && git push -q && echo pushed
