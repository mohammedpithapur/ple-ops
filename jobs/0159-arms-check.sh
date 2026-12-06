# timeout: 60
grep -E "kimi1|hygiene|ultra|mainflood|regrep" ~/plan.log | tail -10 | cut -c1-120; tmux ls; grep -E "PLE_" ~/ple-dev-hygiene/submission.yaml 2>/dev/null; df -h / | tail -1; uptime
cat ~/kimi1_report.txt 2>/dev/null | head -20 | cut -c1-160
