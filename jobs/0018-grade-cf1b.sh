# timeout: 600
for R in /home/ple/ple/runs/verify-gated-engineer-20261204-200452 /home/ple/ple/runs/verify-gated-engineer-20261204-174210; do
  echo "##### $R"
  python3 ~/ple-harness/dev/report.py $R 2>&1 | grep -E "^###|score=|mean=" | cut -c1-200
  for T in $R/attempt1/jobs/*/*__*/; do
    [ -f $T/verifier/metrics.json ] || { echo "-- $(basename $T): no metrics yet"; continue; }
    echo "-- $(basename $T):"; python3 -c "
import json,sys; d=json.load(open(sys.argv[1]))
keep={k:v for k,v in d.items() if not isinstance(v,(dict,list))}
print(json.dumps(keep)[:900])" $T/verifier/metrics.json
    ls $T/verifier/ | head; tail -c 1500 $T/verifier/*.txt 2>/dev/null | tail -20
  done
done
