# timeout: 120
grep -E "score=|^== |mean=" ~/full1_report.txt | cut -c1-200
