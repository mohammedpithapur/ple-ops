# timeout: 240
date -u; df -h / | tail -1; ls ~/queue; tail -5 ~/plan.log
for r in r2a r2b r3a r3b s29a sub10a; do echo "== $r"; for t in $(ls -d /home/ple/ple/runs/$r/attempt*/jobs/*/*__* 2>/dev/null); do python3 - "$t" <<'PY'
import json,sys,os
t=sys.argv[1];n=os.path.basename(t).split('__')[0];a=t.split('/attempt')[1].split('/')[0]
try:
  r=json.load(open(t+'/result.json'));e=(r.get('exception_info') or {}).get('exception_type');v=(r.get('verifier_result') or {}).get('rewards',{}).get('reward')
  s,f=r.get('started_at',''),(r.get('finished_at') or '')
  print(n,'a'+a, s[11:16], f[11:16], 'reward=%s'%(round(v,3) if v is not None else None), e or '')
except Exception: print(n,'a'+a,'running')
PY
done; done
