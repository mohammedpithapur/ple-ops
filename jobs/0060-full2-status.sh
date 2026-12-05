# timeout: 120
tail -4 ~/plan.log | cut -c1-140
R=/home/ple/ple/runs/full2
for T in $R/attempt1/jobs/*/*__*/; do n=$(basename $T); r=$(cat $T/verifier/reward.txt 2>/dev/null || echo running)
  m=$(grep -o '"recall_hard": [0-9.]*\|"precision": [0-9.]*\|"voided": [a-z]*\|"hard_pass_rate": [0-9.]*\|"mean_p": [0-9.]*\|"valid": [0-9.]*' $T/verifier/metrics.json 2>/dev/null | tr '\n' ' ')
  echo "$n $r | $m"; done
cat ~/probe_report.txt 2>/dev/null | cut -c1-240
