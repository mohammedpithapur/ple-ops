# timeout: 60
grep -h "reqscan:" /home/ple/ple/runs/all29/attempt1/jobs/*/*/agent/verify-gated-engineer.txt 2>/dev/null | cut -c1-200 | head -12
grep -h -A1 "REQSCAN\|reqscan" /home/ple/ple/runs/full2/attempt1/jobs/*/mv-conv*/agent/*.txt 2>/dev/null | head -4 | cut -c1-200
