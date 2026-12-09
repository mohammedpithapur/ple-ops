# timeout: 900
# Plain-loop timeline: when did 3plain first/last write submission.zip and the register; how many requests by 180 min. No truth files.
OUT=~/ple-ops/results/0322-plaintimeline; mkdir -p $OUT
d=$(ls -d /home/ple/ple/runs/3plain/attempt*/jobs/*/seismic-diaphragm-shear__*/ | tail -1)
python3 - "$d/agent/trajectory.json" > $OUT/traj_format.txt 2>&1 <<'PY'
import json, sys
t = json.load(open(sys.argv[1]))
def show(o, depth=0, key=""):
    pad = "  " * depth
    if isinstance(o, dict):
        print(pad + key + " {" + ", ".join(list(o.keys())[:25]) + "}")
        if depth < 3:
            for k, v in list(o.items())[:12]: show(v, depth + 1, k)
    elif isinstance(o, list):
        print(pad + key + f" [list {len(o)}]")
        if o and depth < 3: show(o[0], depth + 1, "[0]"); show(o[-1], depth + 1, "[-1]")
    else: print(pad + key + " = " + repr(o)[:120])
show(t)
PY
python3 - > $OUT/timeline.txt 2>&1 <<'PY'
import json, glob, os, re, datetime as dt
def ts(s):
    try: return dt.datetime.fromisoformat(str(s).replace("Z", "+00:00"))
    except Exception: return None
for run in ["3plain", "r3a", "r3b"]:
  for d in sorted(glob.glob(f"/home/ple/ple/runs/{run}/attempt*/jobs/*/*__*/")):
    task = os.path.basename(d.rstrip("/")).split("__")[0]
    p = d + "agent/trajectory.json"
    if not os.path.exists(p): continue
    try: t = json.load(open(p))
    except Exception as e: print(run, task, "ERR", e); continue
    steps = t.get("steps") if isinstance(t, dict) else t
    if not isinstance(steps, list): print(run, task, "no steps list", type(t)); continue
    t0 = None; zip_t = []; reg_t = []; n = 0; n180 = 0
    for s in steps:
        when = ts(s.get("timestamp") or s.get("time") or s.get("created_at")) if isinstance(s, dict) else None
        if when and t0 is None: t0 = when
        n += 1
        m = (when - t0).total_seconds() / 60 if (when and t0) else None
        if m is not None and m <= 180: n180 += 1
        txt = json.dumps(s)[:200000]
        if m is not None and re.search(r"submission\.zip", txt) and re.search(r"zipfile|zip -|ZipFile|write", txt): zip_t.append(round(m))
        if m is not None and re.search(r"constraint_register", txt) and re.search(r"to_csv|to_excel|openpyxl|write|csv\.writer", txt): reg_t.append(round(m))
    last = round((when - t0).total_seconds() / 60) if (when and t0) else None
    print(f"{run} {task}: steps={n} steps_by_180m={n180} last_step_min={last} zip_writes_min(first,last,count)={(zip_t[:1], zip_t[-1:], len(zip_t))} register_writes_min={(reg_t[:1], reg_t[-1:], len(reg_t))}")
PY
cd ~/ple-ops && git add results/0322-plaintimeline && git commit -qm "0322 plain timeline" && git push -q && echo pushed
