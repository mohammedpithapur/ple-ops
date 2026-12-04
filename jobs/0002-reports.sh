# timeout: 300
for L in super ultra ultra2; do
  R=$(grep -o '/home/ple/ple/runs/[^ /]*' ~/$L.log | head -1)
  echo "##### $L  $R"; grep -v '^ ' ~/$L.log | tail -n 4 | cut -c1-200
  python3 ~/ple-harness/dev/report.py $R 2>&1 | cut -c1-200 | head -60
  for T in $R/attempt1/jobs/dev/*__*/; do
    [ -f $T/verifier/metrics.json ] || continue
    echo "-- $(basename $T | cut -d_ -f1) metrics:"; python3 -c "
import json,sys; d=json.load(open(sys.argv[1]))
keep={k:v for k,v in d.items() if not isinstance(v,(dict,list))}
print(json.dumps(keep)[:700])" $T/verifier/metrics.json 2>&1
  done
done
