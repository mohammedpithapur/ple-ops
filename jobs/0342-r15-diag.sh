# timeout: 120
d=$(ls -d /home/ple/ple/runs/r15pa/attempt1/jobs/dev/heat-rejection*/ | head -1); f=$d/agent/verify-gated-engineer.txt
grep -an "work: start\|work: done\|work-gate" $f | cut -c1-160
grep -aoE "[0-9:]{8} [^']{0,40}(work: done|work: start|thin gate 1)" $f | head
grep -aE "finish=|HTTP|status_code|Error|error\"|rate|429|context" $f | grep -v "CALLS\|exec {" | tail -15 | cut -c1-260
python3 - "$d" <<'PY'
import json,sys,glob
t=json.load(open(glob.glob(sys.argv[1]+'agent/trajectory.json')[0]))
st=t['steps'] if isinstance(t,dict) else t
print('steps',len(st))
for s in st[-4:]:
    print(json.dumps(s)[:400])
PY
