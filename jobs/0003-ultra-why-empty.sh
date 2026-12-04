# timeout: 300
# Why do Ultra's steps end with 0 characters? Look at the shape of its replies.
R=$(grep -o '/home/ple/ple/runs/[^ /]*' ~/ultra.log | head -1); T=$(ls -d $R/attempt1/jobs/dev/mv-conveyance*__*)
python3 - "$T/agent/trajectory.json" <<'PY'
import json, sys, collections
d = json.load(open(sys.argv[1]))
steps = d.get("steps") or d.get("trajectory") or []
print("top keys:", list(d)[:10], "steps:", len(steps))
src = collections.Counter(); shapes = collections.Counter(); ex = []
for s in steps:
    src[s.get("source")] += 1
    if s.get("source") == "agent":
        msg = s.get("message") or ""
        calls = s.get("tool_calls") or []
        rc = s.get("reasoning_content") or ""
        shapes[(bool(str(msg).strip()), bool(calls), bool(rc))] += 1
        if not str(msg).strip() and not calls and len(ex) < 4:
            ex.append({k: (str(v)[:300]) for k, v in s.items() if k not in ("observation",)})
print("sources:", dict(src))
print("agent steps (has_text, has_calls, has_reasoning):", dict(shapes))
for e in ex: print("EMPTY STEP:", json.dumps(e)[:900])
PY
echo "--- super still running?"; tmux ls; grep -v '^ ' ~/super.log | tail -3 | cut -c1-200
R=$(grep -o '/home/ple/ple/runs/[^ /]*' ~/super.log | head -1); tail -n 5 $R/attempt1/harbor.log | cut -c1-200
docker ps --format '{{.Names}} {{.RunningFor}}' | cut -c1-90
