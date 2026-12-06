# timeout: 120
echo "== false zip dry-run alarms (all29 + full2):"; grep -l "zip -r submission.zip <" /home/ple/ple/runs/{all29,full2}/attempt1/jobs/*/*/agent/verify-gated-engineer.txt 2>/dev/null | sed 's#.*/jobs/[^/]*/##; s#__.*##' | sort | uniq -c
L=$(ls /home/ple/ple/runs/full2/attempt1/jobs/*/frame*/agent/verify-gated-engineer.txt | head -1)
echo "== frame phase timeline"; grep -o -E "harness: \[pipeline\] [^'\"]{0,150}" $L | grep -v "exec\|regflood" | cut -c1-170 | head -60
