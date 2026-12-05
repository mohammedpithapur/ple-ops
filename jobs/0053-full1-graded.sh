# timeout: 200
tmux ls; tail -6 ~/plan.log
R=/home/ple/ple/runs/verify-gated-engineer-20261205-041408
for T in $R/attempt1/jobs/*/*__*/; do n=$(basename $T); s=$(cat $T/verifier/reward.txt 2>/dev/null || echo running)
  m=$(grep -o '"recall_hard": [0-9.]*\|"precision": [0-9.]*\|"voided": [a-z]*\|"hard_pass_rate": [0-9.]*\|"mean_p": [0-9.]*\|"valid": [0-9.]*' $T/verifier/metrics.json 2>/dev/null | tr '\n' ' ')
  echo "$n $s | $m"; done
head -30 ~/full1_report.txt 2>/dev/null
