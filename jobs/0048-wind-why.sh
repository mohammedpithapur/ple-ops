# timeout: 120
T=$(ls -d /home/ple/ple/runs/verify-gated-engineer-20261205-041408/attempt1/jobs/*/wind-diaphragm-shear__*/ | head -1)
ls $T $T/verifier 2>&1 | head -20
grep -o '"[a-z_]*": [0-9.a-z]*' $T/verifier/metrics.json 2>/dev/null | head -25 | tr '\n' ' '; echo
tail -c 1500 $T/verifier/test-stdout.txt 2>/dev/null
grep -aE "gate|final|deliverables:|MISSING|HARD" $T/agent/*.log 2>/dev/null | tail -12 | cut -c1-200
