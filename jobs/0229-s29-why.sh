# timeout: 200
H=/home/ple/ple/runs/s29a/attempt1/harbor.log; echo "harbor lines $(wc -l < $H)"; tail -8 $H | cut -c1-200
for d in /home/ple/ple/runs/s29a/attempt1/jobs/*/*__*/; do t=$(basename $d | sed 's/__.*//'); [ -e $d/verifier/reward.json -o -e $d/verifier/reward.txt ] && continue
  l=$(ls $d/agent/*.txt 2>/dev/null | head -1); echo "$t | agent $(stat -c %y $l 2>/dev/null | cut -c12-16) | $(ls $d/verifier 2>/dev/null | tr '\n' ' ' | cut -c1-60) | $(tail -c 300 $l 2>/dev/null | tr '\n' ' ' | grep -o -E '429|rate|judge|timeout|Timeout|phase [a-z-]+' | tail -1)"; done
grep -h -c " 429" ~/ple-dev-s29/*.log 2>/dev/null | head -2
