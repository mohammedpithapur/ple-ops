# timeout: 120
tmux ls; tail -8 ~/plan.log | cut -c1-160
grep -E "^#####|score=|recall_hard|precision" ~/probe_report.txt 2>/dev/null | cut -c1-220 | head -40
grep -aE "score=" ~/full2.log 2>/dev/null | tail -9 | cut -c1-160
