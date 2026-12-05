# timeout: 120
R=/home/ple/ple/runs/verify-gated-engineer-20261205-041408
for T in $R/attempt1/jobs/*/*__*/; do n=$(basename $T); s=$(cat $T/verifier/reward.txt 2>/dev/null || echo running); echo "$n $s"; done
tail -c 600 ~/full1.log | tr '\r' '\n' | tail -4 | cut -c1-200
