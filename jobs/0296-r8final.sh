# timeout: 300
date -u; df -h / | tail -1; ls ~/queue; tail -4 ~/plan.log
for r in r8a r8b r9pa r9ta; do echo "== $r"; for t in $(ls -d /home/ple/ple/runs/$r/attempt*/jobs/*/*__* 2>/dev/null); do python3 - "$t" <<'PY'
import json,sys,os,glob,re
t=sys.argv[1];n=os.path.basename(t).split('__')[0]
try:
  r=json.load(open(t+'/result.json'));e=(r.get('exception_info') or {}).get('exception_type');v=(r.get('verifier_result') or {}).get('rewards',{}).get('reward')
  print(n, r.get('started_at','')[11:16], (r.get('finished_at') or '')[11:16], 'reward=%s'%(round(v,3) if v is not None else None), e or '')
except Exception: print(n,'running')
hp=[]
for g in glob.glob(t+'/verifier/*.json'):
  try: s=open(g).read()
  except Exception: continue
  hp+=re.findall(r'"hard_pass_rate":\s*([0-9.]+)',s)
if hp: print('    hard_pass_rate', hp[:3])
PY
f=$(ls $t/agent/*.txt 2>/dev/null | head -1)
grep -h -o "hardbind [0-9]*: [0-9]* HARD rows, [0-9]* bound, [0-9]* pass, [0-9]* defect\|hardbind: no HARD rows[a-z ]*\|stall: kept [0-9]* reasoning chars, effort [a-z]*\|empty turn [0-9]* (finish [a-z]*)\|[0-9]* s left" $f 2>/dev/null | sort | uniq -c | head -8 | sed 's/^/    /'
done; done
