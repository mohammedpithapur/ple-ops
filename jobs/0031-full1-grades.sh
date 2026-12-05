# timeout: 300
R=$(grep -ao '/home/ple/ple/runs/[^ /]*' ~/full1.log | head -1); echo "$R"
python3 ~/ple-harness/dev/report.py $R 2>&1 | grep -E "^###|score=" | cut -c1-200
