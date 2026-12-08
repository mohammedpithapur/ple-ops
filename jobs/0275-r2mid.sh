# timeout: 240
date -u; uptime; df -h / | tail -1; free -g | head -2; ls ~/queue; tail -4 ~/plan.log
for r in r2a r2b; do echo "== $r"; for t in $(ls -d /home/ple/ple/runs/$r/attempt*/jobs/*/*__* 2>/dev/null); do python3 - "$t" <<'PY'
import json,sys,os
t=sys.argv[1];n=os.path.basename(t)
try:
  r=json.load(open(t+'/result.json'));e=(r.get('exception_info') or {}).get('exception_type');v=(r.get('verifier_result') or {}).get('rewards',{}).get('reward')
  print(n, r.get('started_at','')[11:16], (r.get('finished_at') or '')[11:16], 'reward=%s'%v, e or '')
except Exception: print(n,'running')
PY
grep -h -o "requirements brief: [0-9]* lines\|milestone: [^,]*\|work: start, [0-9]* min\|watchdog: [a-z ]*\|thin gate [0-9]: [0-9]* defect\|work-gate+[0-9]: same conversation, [0-9]* min\|regflood scan: [a-z ]*" $t/agent/*.txt 2>/dev/null | sort | uniq -c | sed 's/^/    /'
done; done
