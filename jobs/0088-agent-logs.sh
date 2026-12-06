# timeout: 120
R=/home/ple/ple/runs/all29/attempt1/jobs; T=$(ls -d $R/*/data-hall-mep-routing__*/ | head -1)
ls $T/agent | head; find $T/agent -maxdepth 2 -name "*.log" -o -maxdepth 2 -name "*.txt" | head -5
F=$(find $T -name "pipeline*.log" -o -name "harness*.log" -o -name "ple*.log" 2>/dev/null | head -1); echo "log: $F"
grep -aE "gate|FORMAT|schema|contract:|deliverables:|dry" $(find $T/agent -type f | head -20) 2>/dev/null | cut -c1-260 | tail -15
