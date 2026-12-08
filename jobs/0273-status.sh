# timeout: 180
date -u; uptime; df -h / | tail -1; ls ~/queue; tail -4 ~/plan.log
for r in heavy4a r2a r2b; do echo "== $r"; for t in $(ls -d /home/ple/ple/runs/$r/attempt*/jobs/*/*__* 2>/dev/null); do python3 - "$t" <<'PY'
import json,sys,os
t=sys.argv[1];n=os.path.basename(t)
try:
  r=json.load(open(t+'/result.json'));e=(r.get('exception_info') or {}).get('exception_type');v=(r.get('verifier_result') or {}).get('rewards',{}).get('reward')
  print(n, r.get('started_at','')[11:16], r.get('finished_at','')[11:16] if r.get('finished_at') else '', 'reward=%s'%v, e or '')
except Exception: print(n,'running')
PY
done; done
docker ps --format '{{.Names}} {{.RunningFor}}' | grep env-main | head
