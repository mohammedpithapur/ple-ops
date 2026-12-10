# timeout: 3300
for i in $(seq 1 50); do n=$(ps aux | grep -c "[r]uns/r11[pt]b"); [ "$n" = 0 ] && break; sleep 60; done
echo "orphans left: $(ps aux | grep -c '[r]uns/r11[pt]b')"
for r in r11pb r11tb; do [ -d /home/ple/ple/runs/$r ] && cp -a /home/ple/ple/runs/$r /home/ple/ple/runs/${r}1 && bash ~/evidence_pack.sh ${r}1; done
for r in r11pb1 r11tb1; do for t in $(ls -d /home/ple/ple/runs/$r/attempt*/jobs/*/*__* 2>/dev/null); do python3 -c "
import json,sys,os;t=sys.argv[1]
try:
  r=json.load(open(t+'/result.json'));v=(r.get('verifier_result') or {}).get('rewards',{}).get('reward');e=(r.get('exception_info') or {}).get('exception_type')
  print('$r',os.path.basename(t).split('__')[0],v,e or '')
except Exception as x: print('$r',t,'no result')" "$t"; done; done
