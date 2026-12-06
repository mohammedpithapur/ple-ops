# timeout: 120
R=/home/ple/ple/runs/all29/attempt1/jobs
for T in $R/*/*__*/; do n=$(basename $T | sed 's/__.*//'); r=$(cat $T/verifier/reward.txt 2>/dev/null || echo -)
  e=$(python3 -c "import json,sys;d=json.load(open(sys.argv[1]));x=d.get('exception_info') or {};print((x.get('exception_type') or '')+' '+(str(x.get('exception_message') or '')[:80]))" $T/result.json 2>/dev/null)
  st=$(stat -c %y $T 2>/dev/null | cut -c12-16); echo "$n | $r | $st | $e"; done | sort -t'|' -k3
