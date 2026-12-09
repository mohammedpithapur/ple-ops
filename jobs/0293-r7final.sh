# timeout: 240
date -u; df -h / | tail -1; free -g | sed -n 2p; ls ~/queue; tail -2 ~/plan.log
for r in r7a r7b r8a r8b; do echo "== $r"; for t in $(ls -d /home/ple/ple/runs/$r/attempt*/jobs/*/*__* 2>/dev/null); do python3 - "$t" <<'PY'
import json,sys,os
t=sys.argv[1];n=os.path.basename(t).split('__')[0]
try:
  r=json.load(open(t+'/result.json'));e=(r.get('exception_info') or {}).get('exception_type');v=(r.get('verifier_result') or {}).get('rewards',{}).get('reward')
  print(n, r.get('started_at','')[11:16], (r.get('finished_at') or '')[11:16], 'reward=%s'%(round(v,3) if v is not None else None), e or '')
except Exception: print(n,'running')
PY
f=$(ls $t/agent/*.txt 2>/dev/null | head -1); [ -n "$f" ] || f=$(ls $t/agent/* 2>/dev/null | head -1)
grep -h -o "floodnote: [0-9]* new lines sent\|earlygap: [0-9]* unregistered requirement(s), [0-9]* min left\|earlygap gate: [0-9]* defect\|earlygap: skipped ([^)]*)\|earlygap: [0-9]* unregistered requirement(s), [0-9]* min left, register(s) .\{0,80\}\|early gate: [0-9]* defect\|no change since\|REGFLOOD added [0-9]* rows\|empty turn [0-9]*\|context compacted\|hardbind [0-9]*: [0-9]* HARD rows, [0-9]* bound, [0-9]* pass, [0-9]* defect\|hardbind gate: [0-9]* defect\|hardbind: no HARD rows found in a register\|requirements brief: [0-9]* lines\|regflood scan: [a-z ]*[0-9]* *[a-z]*\|milestone: [a-z -]*\|thin gate [0-9]: [0-9]* defect\|watchdog: [a-z ]*" $f 2>/dev/null | sort | uniq -c | sed 's/^/    /'
done; done
