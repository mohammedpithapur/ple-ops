# timeout: 60
R=/home/ple/ple/runs/all29/attempt1/jobs; T=$(ls -d $R/*/data-hall-mep-routing-offset__*/ | head -1)
tail -c 1500 $T/verifier/eval.stderr.txt; echo; tail -c 600 $T/verifier/eval.stdout.txt
grep -ah "dry" $T/agent/*.log 2>/dev/null | tail -4 | cut -c1-220
