# timeout: 120
T=$(ls -d /home/ple/ple/runs/verify-gated-engineer-20261205-041408/attempt1/jobs/*/emergency-spillway-check__*/ | head -1)
L=$(ls $T/agent/*.log $T/agent/*/*.log 2>/dev/null | head -3); echo "$L"
grep -ahE "^\s*\[pipeline\]|pipeline\]" ~/full1_report.txt | sed -n '/emergency-spillway/,/score=/p' | head -2
sed -n '/^emergency-spillway-check/,/^[a-z-]* *score=/p' ~/full1_report.txt | cut -c1-220 | head -40
