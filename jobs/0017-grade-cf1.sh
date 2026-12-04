# timeout: 600
# Grades so far: cf1 (new code) and the old-code runs that ended at 21:39. Never reads truth files.
for L in cf1 ultra; do
  R=$(grep -o '/home/ple/ple/runs/[^ /]*' ~/$L.log | head -1); echo "##### $L $R"
  grep -v '^ ' ~/$L.log | tail -4 | cut -c1-200
  python3 ~/ple-harness/dev/report.py $R 2>&1 | cut -c1-220 | head -40
  for T in $R/attempt1/jobs/*/*__*/; do
    [ -f $T/verifier/metrics.json ] || { echo "-- $(basename $T): no metrics yet"; continue; }
    echo "-- $(basename $T):"; python3 -c "
import json,sys; d=json.load(open(sys.argv[1]))
keep={k:v for k,v in d.items() if not isinstance(v,(dict,list))}
print(json.dumps(keep)[:600])" $T/verifier/metrics.json
  done
done
echo "##### old runs list"; ls -dt ~/ple/runs/*/ | head -8
tail -5 ~/plan.log
