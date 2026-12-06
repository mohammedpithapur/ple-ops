# timeout: 120
L=$(ls /home/ple/ple/runs/full2/attempt1/jobs/*/frame*/agent/verify-gated-engineer.txt | head -1)
echo "== summaries"; grep -o -E "[0-9]+ PASS, [0-9]+ FAIL, [0-9]+ HARD without a check[^'\"]{0,80}" $L | tail -5
echo "== checks mentioning scaffold/platform/shor/leg/capacity/width"; grep -o -E "(PASS|FAIL) [A-Za-z0-9_.-]+: [^'\"]{0,140}" $L | grep -i -E "scaff|platf|shor|leg|capac|width|plank" | sort | uniq | tail -15
echo "== verification lines"; grep -E "verification:|gate:" $L | cut -c1-300 | tail -5
