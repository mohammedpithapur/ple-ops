# timeout: 300
date -u; df -h / | tail -1; ls ~/queue | grep sh; tail -3 ~/plan.log
for r in r11pa r11ta r11pb r11tb r12pa r12ta; do echo "== $r"; for t in $(ls -d /home/ple/ple/runs/$r/attempt*/jobs/*/*__* 2>/dev/null); do python3 - "$t" <<'PY'
import json,sys,os
t=sys.argv[1];n=os.path.basename(t).split('__')[0]
try:
  r=json.load(open(t+'/result.json'));e=(r.get('exception_info') or {}).get('exception_type');v=(r.get('verifier_result') or {}).get('rewards',{}).get('reward')
  ai=r.get('agent_result') or {}
  print(n, r.get('started_at','')[11:16], (r.get('finished_at') or '')[11:16], 'reward=%s'%(round(v,3) if v is not None else None), e or '', 'in=%.1fM out=%.2fM'%((ai.get('n_input_tokens') or 0)/1e6,(ai.get('n_output_tokens') or 0)/1e6))
except Exception: print(n,'running')
PY
f=$(ls $t/agent/*.txt 2>/dev/null | head -1)
grep -h -o "checker [a-z]*: [0-9]* finding(s) in [0-9]* min\|checker [a-z]*: skipped[^\"]*\|checker gate: [0-9]* defect\|checker: no builder[a-z ]*\|thin gate [0-9]: [0-9]* defect" $f 2>/dev/null | sed 's/^/    /'
done; done
