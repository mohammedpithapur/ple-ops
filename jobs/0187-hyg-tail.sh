# timeout: 60
d=$(ls -d /home/ple/ple/runs/hygiene/attempt1/jobs/*/foundation-strategy__*/ | head -1); L=$(ls $d/agent/*.txt | head -1)
grep -o -E "harness: [^'\"]{0,220}" $L | tail -12 | cut -c1-230
grep -o -E "parseable[^'\"]{0,200}" $d/verifier/grade.json | head -3
grep -o "Error: Couldn[^\\\\]\{0,200\}" $L | head -2
