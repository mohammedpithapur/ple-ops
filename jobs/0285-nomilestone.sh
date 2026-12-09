# timeout: 240
for task in cooling-water-flush-plan data-center-site-model; do
t=$(ls -d /home/ple/ple/runs/r5b/attempt1/jobs/*/${task}__* | head -1); echo "=== $task $t"; ls -la $t/agent | head -20
f=$(ls -S $t/agent/* | head -1)
grep -n "harness:" $t/agent/*.txt 2>/dev/null | cut -c1-200 | head -40
python3 - "$t" <<'PY'
import sys,glob,json,os,re
t=sys.argv[1]
for p in glob.glob(t+'/agent/*'):
    if os.path.getsize(p)>2e6: continue
    s=open(p,errors='replace').read()
    ts=re.findall(r'\[(\d+) minutes left\]',s)
    print(os.path.basename(p), 'minutes-left marks:', len(ts), ts[:3], ts[-5:])
PY
done
