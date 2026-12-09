# timeout: 600
# Request timing from egress.log (no payloads, no headers printed): requests by 90/180 min and total, 3plain vs r3.
OUT=~/ple-ops/results/0323-egress; mkdir -p $OUT
d=$(ls -d /home/ple/ple/runs/3plain/attempt*/jobs/*/seismic-diaphragm-shear__*/ | tail -1)
head -3 $d/agent/egress.log | cut -c1-160 | sed -E 's/(key|token|auth|bearer)[^ ]*/<x>/Ig' > $OUT/format.txt
python3 - > $OUT/timing.txt 2>&1 <<'PY'
import glob, os, re, datetime as dt
pat = re.compile(r"(\d{4}-\d{2}-\d{2}[T ]\d{2}:\d{2}:\d{2})")
for run in ["3plain","r2a","r2b","r3a","r3b","r4a","r4b","r5a","r5b"]:
  for d in sorted(glob.glob(f"/home/ple/ple/runs/{run}/attempt*/jobs/*/*__*/")):
    p = d + "agent/egress.log"
    if not os.path.exists(p): continue
    ts = []
    for line in open(p, errors="replace"):
        if "nvidia" not in line and "chat/completions" not in line: continue
        m = pat.search(line)
        if m: ts.append(dt.datetime.fromisoformat(m.group(1).replace(" ", "T")))
    if not ts: print(run, os.path.basename(d.rstrip('/')).split('__')[0], "no timestamps"); continue
    t0 = ts[0]; mins = [(t - t0).total_seconds() / 60 for t in ts]
    print(f"{run} {os.path.basename(d.rstrip('/')).split('__')[0]}: requests={len(ts)} by90={sum(m<=90 for m in mins)} by180={sum(m<=180 for m in mins)} last={mins[-1]:.0f}min")
PY
cd ~/ple-ops && git add results/0323-egress && git commit -qm "0323 egress timing" && git push -q && echo pushed
